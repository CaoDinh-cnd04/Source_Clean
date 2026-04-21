using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;
using MainProject.BLC;

namespace MainProject
{
    /// <summary>
    /// Handler JSON POST — tránh Page_Load của Login.aspx. Trả { "d": "..." } cho jQuery.
    /// </summary>
    public class GeminiSeo : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            HttpResponse response = context.Response;
            response.ContentType = "application/json; charset=utf-8";
            response.TrySkipIisCustomErrors = true;

            try
            {
                if (!string.Equals(context.Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
                {
                    WriteJsonD(response, "Chỉ hỗ trợ POST.");
                    return;
                }

                string body = ReadRequestBody(context.Request);
                if (string.IsNullOrWhiteSpace(body))
                {
                    WriteJsonD(response, "Thiếu dữ liệu JSON.");
                    return;
                }

                int seoId;
                string keywordIds;
                if (!TryParseGeminiJson(body, out seoId, out keywordIds))
                {
                    WriteJsonD(response, "JSON không hợp lệ (cần seoId, keywordIds).");
                    return;
                }

                int staffId = SessionUserHelper.GetCurrentStaffId(context);
                if (staffId <= 0)
                {
                    WriteJsonD(response, "Chưa đăng nhập hoặc không xác định nhân viên. Vui lòng đăng nhập lại.");
                    return;
                }

                var blc = new MainProject_BLC_SEO();
                string msg = blc.Gemini_GenerateArticles_ForKeywords(seoId, keywordIds ?? "", staffId);
                WriteJsonD(response, msg ?? "");
            }
            catch (Exception ex)
            {
                try
                {
                    WriteJsonD(response, "Lỗi: " + ex.Message);
                }
                catch
                {
                    response.Clear();
                    response.StatusCode = 200;
                    response.ContentType = "application/json; charset=utf-8";
                    response.Write("{\"d\":\"Lỗi máy chủ.\"}");
                }
            }
        }

        private static string ReadRequestBody(HttpRequest request)
        {
            if (request == null || request.InputStream == null)
                return "";
            try
            {
                if (request.InputStream.CanSeek)
                    request.InputStream.Position = 0;
            }
            catch
            {
                // bỏ qua
            }

            using (var sr = new StreamReader(request.InputStream, request.ContentEncoding ?? Encoding.UTF8, true, 4096, true))
                return sr.ReadToEnd();
        }

        private static bool TryParseGeminiJson(string body, out int seoId, out string keywordIds)
        {
            seoId = 0;
            keywordIds = "";
            try
            {
                var ser = new JavaScriptSerializer();
                var raw = ser.DeserializeObject(body) as Dictionary<string, object>;
                if (raw == null)
                    return false;

                object oSeo;
                if (raw.TryGetValue("seoId", out oSeo))
                    seoId = Convert.ToInt32(oSeo);

                object oKw;
                if (raw.TryGetValue("keywordIds", out oKw) && oKw != null)
                    keywordIds = oKw.ToString();

                return true;
            }
            catch
            {
                return false;
            }
        }

        private static void WriteJsonD(HttpResponse response, string d)
        {
            if (d == null)
                d = "";
            var sb = new StringBuilder(64 + d.Length);
            sb.Append("{\"d\":");
            sb.Append(JsonQuote(d));
            sb.Append("}");
            response.Write(sb.ToString());
        }

        private static string JsonQuote(string s)
        {
            if (s == null)
                return "\"\"";
            var sb = new StringBuilder(s.Length + 16);
            sb.Append('"');
            foreach (char c in s)
            {
                switch (c)
                {
                    case '\\': sb.Append("\\\\"); break;
                    case '"': sb.Append("\\\""); break;
                    case '\b': sb.Append("\\b"); break;
                    case '\f': sb.Append("\\f"); break;
                    case '\n': sb.Append("\\n"); break;
                    case '\r': sb.Append("\\r"); break;
                    case '\t': sb.Append("\\t"); break;
                    default:
                        if (c < 32)
                            sb.AppendFormat("\\u{0:X4}", (int)c);
                        else
                            sb.Append(c);
                        break;
                }
            }
            sb.Append('"');
            return sb.ToString();
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}
