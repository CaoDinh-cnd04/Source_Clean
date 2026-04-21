using System;
using System.Reflection;
using System.Web;

namespace MainProject
{
    /// <summary>
    /// Lấy mã nhân viên từ Session — tương thích nhiều kiểu SiteIdentity (DLL) và key phụ.
    /// </summary>
    public static class SessionUserHelper
    {
        public static int GetCurrentStaffId(HttpContext context)
        {
            if (context == null || context.Session == null)
                return 0;

            var session = context.Session;

            // Một số luồng login chỉ set usermemberlogin (xem Login.aspx.cs)
            object um = session["usermemberlogin"];
            if (um != null)
            {
                try
                {
                    int id = Convert.ToInt32(um);
                    if (id > 0) return id;
                }
                catch { /* ignore */ }
            }

            object li = session["LoginInfo"];
            if (li == null)
                return 0;

            return ResolveUserIdFromIdentity(li);
        }

        private static int ResolveUserIdFromIdentity(object o)
        {
            if (o == null) return 0;
            Type t = o.GetType();
            const BindingFlags flags = BindingFlags.Instance | BindingFlags.Public;

            string[] names = { "ID", "UserId", "UserID", "User_Id", "StaffId", "StaffID", "Reg_ID", "NguoiDungID", "MaNguoiDung", "IdentityUserId" };
            foreach (string name in names)
            {
                PropertyInfo p = t.GetProperty(name, flags);
                if (p == null)
                    p = t.GetProperty(name, flags | BindingFlags.IgnoreCase);
                if (p == null || p.GetIndexParameters().Length > 0)
                    continue;
                try
                {
                    object v = p.GetValue(o, null);
                    if (v == null) continue;
                    int id = Convert.ToInt32(v);
                    if (id > 0) return id;
                }
                catch { /* next */ }
            }

            foreach (PropertyInfo p in t.GetProperties(flags))
            {
                if (p.GetIndexParameters().Length > 0) continue;
                Type pt = p.PropertyType;
                if (pt != typeof(int) && pt != typeof(long) && pt != typeof(short) && pt != typeof(uint))
                    continue;
                try
                {
                    object v = p.GetValue(o, null);
                    if (v == null) continue;
                    int id = Convert.ToInt32(v);
                    if (id <= 0) continue;
                    string n = p.Name.ToLowerInvariant();
                    if (n == "id" || (n.Contains("user") && n.Contains("id")) || (n.Contains("staff") && n.Contains("id")))
                        return id;
                }
                catch { /* next */ }
            }

            // Một số build chỉ lưu user id trong field private
            BindingFlags fldFlags = BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic;
            foreach (FieldInfo f in t.GetFields(fldFlags))
            {
                if (f.FieldType != typeof(int) && f.FieldType != typeof(long)) continue;
                try
                {
                    object v = f.GetValue(o);
                    if (v == null) continue;
                    int id = Convert.ToInt32(v);
                    if (id <= 0) continue;
                    string n = f.Name.ToLowerInvariant();
                    if (n.Contains("user") && n.Contains("id") || n == "_id" || n == "m_id" || n.EndsWith("userid"))
                        return id;
                }
                catch { /* next */ }
            }

            return 0;
        }
    }
}
