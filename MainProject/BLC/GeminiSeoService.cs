using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Web.Configuration;
using System.Web.Script.Serialization;

namespace MainProject.BLC
{
    /// <summary>
    /// Goi OpenAI GPT (Web.config: GeminiApiKey = OpenAI key, GeminiModel = ten model) de sinh noi dung SEO (JSON).
    /// </summary>
    public static class GeminiSeoService
    {
        public class ArticlePayload
        {
            public string title { get; set; }
            public string description { get; set; }
            public string metaTitle { get; set; }
            public string metaDescription { get; set; }
        }

        public static string GetApiKey()
        {
            return WebConfigurationManager.AppSettings["GeminiApiKey"] ?? "";
        }

        public static string GetModel()
        {
            return WebConfigurationManager.AppSettings["GeminiModel"] ?? "gpt-4o-mini";
        }

        public static ArticlePayload GenerateForKeyword(string keyword)
        {
            string apiKey = GetApiKey();
            if (string.IsNullOrWhiteSpace(apiKey))
                throw new InvalidOperationException("Chua cau hinh GeminiApiKey (OpenAI key) trong Web.config.");

            string model = GetModel();
            const string url = "https://api.openai.com/v1/chat/completions";

            string prompt =
                "Ban la chuyen gia SEO tieng Viet. Tu khoa chinh: \"" + keyword + "\".\n" +
                "Tra ve DUNG mot JSON (khong markdown, khong giai thich them) voi cac khoa sau:\n" +
                "{\n" +
                "  \"title\": \"tieu de bai viet hap dan, chua tu khoa\",\n" +
                "  \"description\": \"noi dung chinh khoang 750-850 ky tu (Unicode), doan van thuan, co gia tri cho nguoi doc\",\n" +
                "  \"metaTitle\": \"the title SEO, toi da 60 ky tu, co tu khoa\",\n" +
                "  \"metaDescription\": \"meta description SEO, khoang 150-160 ky tu, co CTA nhe\"\n" +
                "}\n" +
                "Rang buoc: description phai du dai (750-850 ky tu). Viet bang tieng Viet co dau.";

            var bodyObj = new
            {
                model = model,
                messages = new object[]
                {
                    new { role = "user", content = prompt }
                },
                temperature = 0.65,
                max_tokens = 4096,
                response_format = new { type = "json_object" }
            };

            var ser = new JavaScriptSerializer();
            string jsonBody = ser.Serialize(bodyObj);
            string responseText = HttpPostJson(url, apiKey, jsonBody);

            var root = ser.DeserializeObject(responseText) as Dictionary<string, object>;
            if (root == null)
                throw new InvalidOperationException("Phan hoi OpenAI khong hop le.");

            string textJson = ExtractTextFromOpenAIResponse(root);
            if (string.IsNullOrWhiteSpace(textJson))
                throw new InvalidOperationException("Khong doc duoc noi dung tu OpenAI.");

            var payload = ser.Deserialize<ArticlePayload>(textJson);
            if (payload == null || string.IsNullOrWhiteSpace(payload.description))
                throw new InvalidOperationException("JSON tu OpenAI thieu truong bat buoc.");

            return payload;
        }

        private static string ExtractTextFromOpenAIResponse(Dictionary<string, object> root)
        {
            object choicesObj;
            if (!root.TryGetValue("choices", out choicesObj)) return null;
            var first = GetSequenceFirst(choicesObj);
            if (first == null) return null;

            var choice = first as Dictionary<string, object>;
            if (choice == null) return null;

            object messageObj;
            if (!choice.TryGetValue("message", out messageObj)) return null;
            var message = messageObj as Dictionary<string, object>;
            if (message == null) return null;

            object contentObj;
            if (!message.TryGetValue("content", out contentObj)) return null;
            return contentObj != null ? contentObj.ToString().Trim() : null;
        }

        private static object GetSequenceFirst(object seq)
        {
            if (seq == null) return null;
            if (seq is ArrayList al && al.Count > 0) return al[0];
            if (seq is object[] oa && oa.Length > 0) return oa[0];
            if (seq is IList il && il.Count > 0) return il[0];
            return null;
        }

        private static string HttpPostJsonOnce(string url, string apiKey, string jsonBody)
        {
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
            var req = (HttpWebRequest)WebRequest.Create(url);
            req.Method = "POST";
            req.ContentType = "application/json; charset=utf-8";
            req.Headers.Add("Authorization", "Bearer " + apiKey);
            req.Timeout = 120000;
            req.ReadWriteTimeout = 120000;
            byte[] bytes = Encoding.UTF8.GetBytes(jsonBody);
            req.ContentLength = bytes.Length;
            try
            {
                using (var rs = req.GetRequestStream())
                    rs.Write(bytes, 0, bytes.Length);
                using (var resp = (HttpWebResponse)req.GetResponse())
                using (var sr = new StreamReader(resp.GetResponseStream(), Encoding.UTF8))
                    return sr.ReadToEnd();
            }
            catch (WebException wx)
            {
                string detail = ReadWebExceptionBody(wx);
                throw new InvalidOperationException(detail, wx);
            }
        }

        private static string ReadWebExceptionBody(WebException wx)
        {
            string detail = wx.Message;
            if (wx.Response != null)
            {
                try
                {
                    using (var sr = new StreamReader(wx.Response.GetResponseStream(), Encoding.UTF8))
                        detail = sr.ReadToEnd();
                }
                catch { }
            }
            return detail;
        }

        private static string HttpPostJson(string url, string apiKey, string jsonBody)
        {
            const int maxAttempts = 3;
            InvalidOperationException lastEx = null;
            for (int attempt = 1; attempt <= maxAttempts; attempt++)
            {
                try
                {
                    return HttpPostJsonOnce(url, apiKey, jsonBody);
                }
                catch (InvalidOperationException ex)
                {
                    lastEx = ex;
                    if (attempt >= maxAttempts || !IsQuotaOrRateLimit(ex.Message))
                        break;
                    int waitMs = ParseRetryDelayMs(ex.Message);
                    if (waitMs <= 0) waitMs = 16000;
                    waitMs = Math.Min(waitMs, 60000);
                    Thread.Sleep(waitMs);
                }
            }
            if (lastEx != null)
                throw new InvalidOperationException(FormatFriendlyError(lastEx.Message), lastEx);
            throw new InvalidOperationException("OpenAI API: khong xac dinh loi.");
        }

        private static bool IsQuotaOrRateLimit(string msg)
        {
            if (string.IsNullOrEmpty(msg)) return false;
            string u = msg.ToUpperInvariant();
            return u.Contains("429") || u.Contains("RATE_LIMIT_EXCEEDED") || u.Contains("QUOTA")
                || u.Contains("INSUFFICIENT_QUOTA") || (u.Contains("RATE") && u.Contains("LIMIT"));
        }

        private static int ParseRetryDelayMs(string msg)
        {
            if (string.IsNullOrEmpty(msg)) return 0;
            Match m = Regex.Match(msg, @"retry after\s+([\d.]+)\s*s", RegexOptions.IgnoreCase);
            if (!m.Success)
                m = Regex.Match(msg, @"try again in\s+([\d.]+)\s*s", RegexOptions.IgnoreCase);
            if (m.Success && double.TryParse(m.Groups[1].Value, System.Globalization.NumberStyles.Any,
                System.Globalization.CultureInfo.InvariantCulture, out double sec))
                return (int)(sec * 1000);
            return 0;
        }

        private static string FormatFriendlyError(string detail)
        {
            if (string.IsNullOrEmpty(detail)) return "OpenAI API loi khong xac dinh.";
            string u = detail.ToUpperInvariant();
            if (u.Contains("401") || u.Contains("INVALID_API_KEY") || u.Contains("INCORRECT API KEY"))
            {
                string s = detail.Length > 400 ? detail.Substring(0, 400) + "..." : detail;
                return "OpenAI API key khong hop le (401). Kiem tra lai GeminiApiKey trong Web.config. Chi tiet: " + s;
            }
            if (IsQuotaOrRateLimit(detail))
            {
                string s = detail.Length > 350 ? detail.Substring(0, 350) + "..." : detail;
                return "OpenAI bao het quota hoac goi qua nhanh (429). Doi 1-2 phut roi thu lai. Chi tiet: " + s;
            }
            string t = detail.Length > 500 ? detail.Substring(0, 500) + "..." : detail;
            return "OpenAI API: " + t;
        }
    }
}
