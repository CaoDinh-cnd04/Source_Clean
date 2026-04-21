using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using Telerik.WebControls;
using PQT.API;
using System.Reflection;
using System.IO;
using PQT.Common;
using Microsoft.Web.Administration;
using PQT.API.File;
using System.Data.SqlClient;
using MainProject.BLC;
using MainProject.DAC;
using System.Xml;
using System.Text;
using System.Security.Cryptography.X509Certificates;
using HtmlAgilityPack;
using System.Net;
using System.Web.UI.WebControls;

namespace MainProject
{
    public class SEO
    {
        public static HtmlAgilityPack.HtmlNode Get_DATA(string link)
        {
            HtmlWeb hw = new HtmlWeb();
            //ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls | SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Ssl3;
            ServicePointManager.Expect100Continue = true;
            //ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            //ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls | SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Ssl3;
            HtmlDocument doc = hw.Load(link);
            return doc.DocumentNode != null ? doc.DocumentNode : null;
        }

        public static string Get_Data_Of_Note(HtmlNode p_parent_note, string XMLName, DataType type)
        {
            if (!string.IsNullOrEmpty(XMLName))
            {
                //string XMLName = string.Format("//*[@class='{0}']", class_tag);
                HtmlNodeCollection arrNote = p_parent_note.SelectNodes(XMLName);
                if (arrNote == null) return "";
                return type == DataType.HTML ? arrNote[0].InnerHtml : arrNote[0].InnerText;
            }
            return "";


        }

        public static string Get_MetaTag(HtmlNode p_parent_note, string name)
        {
            string XMLName = string.Format("//meta[@name='{0}']", name);
            if (!string.IsNullOrEmpty(XMLName))
            {
                //string XMLName = string.Format("//*[@class='{0}']", class_tag);
                HtmlNodeCollection arrNote = p_parent_note.SelectNodes(XMLName);
                if (arrNote == null) return "";
                return arrNote[0].GetAttributeValue("content", String.Empty);
            }
            return "";
        }


        public static string Get_MetaTag_By_Property(HtmlNode p_parent_note, string property)
        {
            string XMLName = string.Format("//meta[@property='{0}']", property);
            if (!string.IsNullOrEmpty(XMLName))
            {
                //string XMLName = string.Format("//*[@class='{0}']", class_tag);
                HtmlNodeCollection arrNote = p_parent_note.SelectNodes(XMLName);
                if (arrNote == null) return "";
                return arrNote[0].GetAttributeValue("content", String.Empty);
            }
            return "";
        }


        public static string GetAttributeValue_Note(HtmlNode p_parent_note, string XMLName, string attributeName, DataType type)
        {
            if (!string.IsNullOrEmpty(XMLName))
            {
                //string XMLName = string.Format("//*[@class='{0}']", class_tag);
                HtmlNodeCollection arrNote = p_parent_note.SelectNodes(XMLName);
                if (arrNote == null) return "";
                return arrNote[0].GetAttributeValue(attributeName, String.Empty);
            }
            return "";
        }

        public static IList<TProject> Project_Rows()
        {
            MainProject_BLC_SEO blc = new MainProject_BLC_SEO();
            int type = Helper.ValidateParam("type", 1);
            IList<TProject> list = blc.Project_Rows(type, 1);
            return list;

        }

        public static void Bind_Drop_Project(DropDownList dl)
        {
            MainProject_BLC_SEO blc = new MainProject_BLC_SEO();
            int type = Helper.ValidateParam("type", 1);
            IList<TProject> list = blc.Project_Rows(type, 1);

            dl.DataSource = list;
            dl.DataTextField = "Name";
            dl.DataValueField = "ProjectID";
            dl.DataBind();
        }

        public static void Bind_Drop_Project_Backup(DropDownList dl, IList<TProject> list)
        {
            dl.DataSource = list;
            dl.DataTextField = "Name";
            dl.DataValueField = "ProjectID";
            dl.DataBind();
        }

        public static void Bind_Drop_Project(DropDownList dl, IList<TProject> list)
        {
            dl.Items.Clear();
            ListItem item = null;
            var arr = list.Where(z => z.Status == 1).ToList();
            Selection_Add_Items(dl, arr, "ON");

            arr = list.Where(z => z.Status == 2).ToList();
            Selection_Add_Items(dl, arr, "Bảo Trì");

            arr = list.Where(z => z.Status == 0).ToList();
            Selection_Add_Items(dl, arr, "OFF");

        }

        private static void Selection_Add_Items(DropDownList dl, IList<TProject> arr, string groupName)
        {
            if (arr.Count > 0)
            {
                string format_name = "{0} - {1} (id:{2})";
                ListItem item = null;
                int i = 1;
                foreach (TProject ent in arr)
                {
                    item = new ListItem(string.Format(format_name, ent.Name, i, ent.ProjectID), ent.ProjectID.ToString());
                    item.Attributes["group"] = groupName;
                    dl.Items.Add(item);
                    i++;
                }
            }
        }
        public static void Bind_Drop_Project(DropDownList dl, IList<TProject> list, int selected_ID)
        {
            Bind_Drop_Project(dl, list);
            try
            {
                dl.SelectedValue = selected_ID.ToString();
            }
            catch (Exception ex)
            {

            }
        }

        private static readonly string EncryptionKey = "XMS_SEO_Bv_Key_2026!";

        public static string EncryptData(string clearText)
        {
            try
            {
                byte[] clearBytes = System.Text.Encoding.Unicode.GetBytes(clearText);
                using (System.Security.Cryptography.Aes encryptor = System.Security.Cryptography.Aes.Create())
                {
                    System.Security.Cryptography.Rfc2898DeriveBytes pdb = new System.Security.Cryptography.Rfc2898DeriveBytes(EncryptionKey, new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
                    encryptor.Key = pdb.GetBytes(32);
                    encryptor.IV = pdb.GetBytes(16);
                    using (System.IO.MemoryStream ms = new System.IO.MemoryStream())
                    {
                        using (System.Security.Cryptography.CryptoStream cs = new System.Security.Cryptography.CryptoStream(ms, encryptor.CreateEncryptor(), System.Security.Cryptography.CryptoStreamMode.Write))
                        {
                            cs.Write(clearBytes, 0, clearBytes.Length);
                            cs.Close();
                        }
                        return Convert.ToBase64String(ms.ToArray()).Replace("+", "-").Replace("/", "_").Replace("=", "");
                    }
                }
            }
            catch { return string.Empty; }
        }

        public static string DecryptData(string cipherText)
        {
            try
            {
                cipherText = cipherText.Replace("-", "+").Replace("_", "/");
                int padding = cipherText.Length % 4;
                if (padding > 0)
                {
                    cipherText += new string('=', 4 - padding);
                }
                byte[] cipherBytes = Convert.FromBase64String(cipherText);
                using (System.Security.Cryptography.Aes encryptor = System.Security.Cryptography.Aes.Create())
                {
                    System.Security.Cryptography.Rfc2898DeriveBytes pdb = new System.Security.Cryptography.Rfc2898DeriveBytes(EncryptionKey, new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
                    encryptor.Key = pdb.GetBytes(32);
                    encryptor.IV = pdb.GetBytes(16);
                    using (System.IO.MemoryStream ms = new System.IO.MemoryStream())
                    {
                        using (System.Security.Cryptography.CryptoStream cs = new System.Security.Cryptography.CryptoStream(ms, encryptor.CreateDecryptor(), System.Security.Cryptography.CryptoStreamMode.Write))
                        {
                            cs.Write(cipherBytes, 0, cipherBytes.Length);
                            cs.Close();
                        }
                        return System.Text.Encoding.Unicode.GetString(ms.ToArray());
                    }
                }
            }
            catch { return string.Empty; }
        }

    }
}