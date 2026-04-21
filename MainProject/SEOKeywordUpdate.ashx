<%@ WebHandler Language="C#" Class="SEOKeywordUpdate" %>

using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Web;
using MainProject.BLC;

public class SEOKeywordUpdate : IHttpHandler, System.Web.SessionState.IRequiresSessionState
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json; charset=utf-8";
        context.Response.TrySkipIisCustomErrors = true;

        try
        {
            if (!string.Equals(context.Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                context.Response.Write("{\"ok\":false,\"msg\":\"Only POST allowed.\"}");
                return;
            }

            int staffId = MainProject.SessionUserHelper.GetCurrentStaffId(context);
            if (staffId <= 0)
            {
                context.Response.Write("{\"ok\":false,\"msg\":\"Chua dang nhap.\"}");
                return;
            }

            string body = "";
            if (context.Request.InputStream != null)
            {
                context.Request.InputStream.Position = 0;
                using (var sr = new StreamReader(context.Request.InputStream, Encoding.UTF8, true, 4096, true))
                    body = sr.ReadToEnd();
            }

            int id = 0;
            string field = "";
            string value = "";
            if (!TryParse(body, out id, out field, out value) || id <= 0 || string.IsNullOrEmpty(field))
            {
                context.Response.Write("{\"ok\":false,\"msg\":\"Du lieu khong hop le.\"}");
                return;
            }

            // Whitelist columns that can be updated via this endpoint
            var allowed = new System.Collections.Generic.HashSet<string>(StringComparer.Ordinal)
            {
                "Phan_Nhom", "Nguoi_Viet", "Str1", "Str2", "Link",
                "Loai_Nhom", "CamKet", "Chi_Phi", "Trang_Thai_Viet_Bai",
                "Ngay_Xong_Bai_Du_Kien", "Nguoi_Duyet"
            };
            if (!allowed.Contains(field))
            {
                context.Response.Write("{\"ok\":false,\"msg\":\"Truong khong duoc phep cap nhat.\"}");
                return;
            }

            var blc = new MainProject_BLC_SEO();
            blc.Update(id, value, field);

            context.Response.Write("{\"ok\":true}");
        }
        catch (Exception ex)
        {
            string msg = ex.Message.Replace("\"", "'");
            if (msg.Length > 300) msg = msg.Substring(0, 300);
            context.Response.Write("{\"ok\":false,\"msg\":\"" + msg + "\"}");
        }
    }

    private static bool TryParse(string body, out int id, out string field, out string value)
    {
        id = 0; field = ""; value = "";
        try
        {
            var ser = new System.Web.Script.Serialization.JavaScriptSerializer();
            var raw = ser.DeserializeObject(body) as Dictionary<string, object>;
            if (raw == null) return false;

            object oId;
            if (raw.TryGetValue("id", out oId)) id = Convert.ToInt32(oId);

            object oField;
            if (raw.TryGetValue("field", out oField) && oField != null)
                field = oField.ToString();

            object oValue;
            if (raw.TryGetValue("value", out oValue) && oValue != null)
                value = oValue.ToString();

            return true;
        }
        catch { return false; }
    }

    public bool IsReusable { get { return false; } }
}
