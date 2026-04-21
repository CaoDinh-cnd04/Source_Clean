using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using PQT.API;
using System.Data;
using PQT.API.File;
using System.Data.SqlClient;

namespace MainProject.BLC
{
    public class MainProject_BLC_SEO
    {
        private MainProjectEntities da = null;
        FileManager fileMng = new FileManager();

        public MainProject_BLC_SEO()
        {
            da = new MainProjectEntities();
        }

        public TSEO_Keyword Get_Keyword_By_ID(int ID)
        {
            return da.TSEO_Keyword.FirstOrDefault(p => p.ID_Keyword == ID);
        }

        public DataSet Get_Keyword_BaiViet_Detail(int ID)
        {
            string sql = string.Format(@"[p_TSEO_Keyword_BaiViet_Detail] @id={0}", ID);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Keyword_Rows(int page, int pagesize, int seo_id, int type, int status, int staff_id, int search_type, string search_text, string nhom, int top_from, int top_to)
        {
            string sql = string.Format(@"[p_TSEO_Keyword_Rows] @intPage={0}, @intPageSize={1}, @type={2}, @status={3}, @staff_id={4}, @search_type={5}, @strSearchText=N'{6}', @seo_id={7}, @nhom=N'{8}',@top_from={9}, @top_to={10}"
                , page, pagesize, type, status, staff_id, search_type, search_text, seo_id, nhom, top_from, top_to);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet BaiViet_Rows(int page, int pagesize, int seo_id, int type, int status, int staff_id, int search_type, string search_text, string nhom, string keyword)
        {
            string sql = string.Format(@"[p_TSEO_BaiViet_Rows] @intPage={0}, @intPageSize={1}, @type={2}, @status={3}, @staff_id={4}, @search_type={5}, @strSearchText=N'{6}', @seo_id={7}, @id_keyword=0, @from_date=N'2000-01-01', @to_date=N'2099-12-31'"
                , page, pagesize, type, status, staff_id, search_type, search_text, seo_id);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet BaiViet_Rows_DELL(int page, int pagesize, DateTime from_date, DateTime to_date, int seo_id, int type, int status, int staff_id, int search_type, string search_text, int id_keyword)
        {
            string sql = string.Format(@"[p_TSEO_BaiViet_Rows] @intPage={0}, @intPageSize={1}, @type={2}, @status={3}, @staff_id={4}, @search_type={5}
                                    , @strSearchText=N'{6}', @id_keyword={7}, @seo_id={8}
                                    , @from_date = N'{9:yyyy-MM-dd 00:00}', @to_date = N'{10:yyyy-MM-dd 23:59}'"
                , page, pagesize, type, status, staff_id, search_type, search_text, id_keyword, seo_id, from_date, to_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet ProjectTask_Keyword_Rows(int page, int pagesize, int seo_id, int type, int status, int staff_id, int search_type, string projectName, string search_text, string nhom, int top_from, int top_to, int typeTask)
        {
            string sql = string.Format(@"[p_TSEO_Keyword_ProjectTask_Rows] @intPage={0}, @intPageSize={1}, @type={2}, @status={3}, @staff_id={4}, @search_type={5}, @strSearchText=N'{6}', @seo_id={7}, @nhom=N'{8}',@top_from={9}, @top_to={10}, @Int2={11}, @projectName=N'{12}'"
                , page, pagesize, type, status, staff_id, search_type, search_text, seo_id, nhom, top_from, top_to, typeTask, projectName);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Keyword_Report(string report_type, int page, int pagesize, int seo_id, int type, int status, int staff_id, int search_type, string search_text, string nhom, int top_from, int top_to)
        {
            string sql = string.Format(@"[p_TSEO_Keyword_Report_{11}] @intPage={0}, @intPageSize={1}, @type={2}, @status={3}, @staff_id={4}, @search_type={5}, @strSearchText=N'{6}', @seo_id={7}, @nhom=N'{8}',@top_from={9}, @top_to={10}"
                , page, pagesize, type, status, staff_id, search_type, search_text, seo_id, nhom, top_from, top_to, report_type);
            return (new ConnectSQL()).connect(sql);
        }



        public DataSet TinDang_Rows(int page, int pagesize, DateTime from_date, DateTime to_date, int seo_id, int type, int status, int staff_id, int search_type, string search_text, int id_keyword)
        {
            string sql = string.Format(@"[p_TSEO_TinDang_Rows] @intPage={0}, @intPageSize={1}, @type={2}, @status={3}, @staff_id={4}, @search_type={5}
                                    , @strSearchText=N'{6}', @id_keyword={7}, @seo_id={8}
                                    , @from_date = N'{9:yyyy-MM-dd 00:00}', @to_date = N'{10:yyyy-MM-dd 23:59}'"
                , page, pagesize, type, status, staff_id, search_type, search_text, id_keyword, seo_id, from_date, to_date);
            return (new ConnectSQL()).connect(sql);
        }

        public bool Update(long id, object value, string type)
        {
            TSEO_Keyword ent = da.TSEO_Keyword.FirstOrDefault(p => p.ID_Keyword == id);
            if (ent != null)
            {
                if (type == "Link_Google_Doc") ent.Link_Google_Doc = value.ToString();
                if (type == "Link") ent.Link = value.ToString();
                if (type == "Keyword") ent.Keyword = value.ToString();
                if (type == "Nguoi_Duyet") ent.Nguoi_Duyet = value.ToString();
                if (type == "Nguoi_Viet") ent.Nguoi_Viet = value.ToString();
                if (type == "Phan_Nhom") ent.Phan_Nhom = value.ToString();

                if (type == "Loai_Nhom") ent.Loai_Nhom = Utilis.TryParseInt(value);
                if (type == "CamKet") ent.CamKet = Utilis.TryParseInt(value);
                if (type == "Chi_Phi") ent.Chi_Phi = Utilis.TryParseDecimal(value);
                if (type == "Current_Index") ent.Current_Index = Utilis.TryParseInt(value);
                if (type == "Ngay_Xong_Bai") ent.Ngay_Xong_Bai = Utilis.TryParseDate(value);
                if (type == "Ngay_Xong_Bai_Du_Kien") ent.Ngay_Xong_Bai_Du_Kien = Utilis.TryParseDate(value);
                if (type == "Trang_Thai_Viet_Bai")
                {
                    ent.Trang_Thai_Viet_Bai = Utilis.TryParseInt(value);
                    ent.Ngay_Xong_Bai = DateTime.Now;
                }
                if (type == "Status") ent.Status = Utilis.TryParseInt(value);

                if (type == "Int1") ent.Int1 = Utilis.TryParseInt(value);
                if (type == "Int2") ent.Int2 = Utilis.TryParseInt(value);
                if (type == "Str1") ent.Str1 = value.ToString();
                if (type == "Str2") ent.Str2 = value.ToString();

                if (type == "SEO_ID") ent.SEO_ID = Utilis.TryParseInt(value);

                da.SaveChanges();
            }
            return true;

        }

        public bool Update_Meta(long id, string MetaTitle, string MetaDes)
        {
            TSEO_Keyword ent = da.TSEO_Keyword.FirstOrDefault(p => p.ID_Keyword == id);
            if (ent != null)
            {
                ent.MetaTitle = MetaTitle;
                ent.MetaDes = MetaDes;

                da.SaveChanges();
            }
            return true;

        }

        public bool Update_By_Keyword(int seo_id, string keyword, object value, string type)
        {
            TSEO_Keyword ent = da.TSEO_Keyword.FirstOrDefault(p => p.SEO_ID == seo_id && p.Keyword.ToLower() == keyword.Trim().ToLower());
            if (ent != null)
            {
                //Utilis.Log("Update_By_Keyword", keyword);

                if (type == "Link_Google_Doc") ent.Link_Google_Doc = value.ToString();
                if (type == "Link") ent.Link = value.ToString();
                if (type == "Keyword") ent.Keyword = value.ToString();
                if (type == "Nguoi_Duyet") ent.Nguoi_Duyet = value.ToString();
                if (type == "Nguoi_Viet") ent.Nguoi_Viet = value.ToString();
                if (type == "Phan_Nhom") ent.Phan_Nhom = value.ToString();

                if (type == "Loai_Nhom") ent.Loai_Nhom = Utilis.TryParseInt(value);
                if (type == "CamKet") ent.CamKet = Utilis.TryParseInt(value);
                if (type == "Chi_Phi") ent.Chi_Phi = Utilis.TryParseDecimal(value);
                if (type == "Current_Index") ent.Current_Index = Utilis.TryParseInt(value);
                if (type == "Ngay_Xong_Bai") ent.Ngay_Xong_Bai = Utilis.TryParseDate(value);
                if (type == "Ngay_Xong_Bai_Du_Kien") ent.Ngay_Xong_Bai_Du_Kien = Utilis.TryParseDate(value);
                if (type == "Trang_Thai_Viet_Bai")
                {
                    ent.Trang_Thai_Viet_Bai = Utilis.TryParseInt(value);
                    ent.Ngay_Xong_Bai_Du_Kien = DateTime.Now;
                }
                if (type == "Status") ent.Status = Utilis.TryParseInt(value);

                if (type == "Int1") ent.Int1 = Utilis.TryParseInt(value);
                if (type == "Int2") ent.Int2 = Utilis.TryParseInt(value);
                if (type == "Str1") ent.Str1 = value.ToString();
                if (type == "Str2") ent.Str2 = value.ToString();

                da.SaveChanges();
            }
            return true;

        }

        public bool Update_Multi(string ids, object value, string type)
        {
            foreach (string item in ids.Split(','))
            {
                int id = Utilis.TryParseInt(item.Trim());
                Update(id, value, type);
            }

            return true;
        }

        public bool Update_Multi_By_List_Keyword(int seo_id, string list_keyword, object value, string type)
        {
            //string result = $"list_keyword:{list_keyword} | value:{value} | type:{type}";
            //Utilis.Log("Update_Multi_By_List_Keyword", result);

            string[] arr_keyword = list_keyword.Trim().Split(new[] { Environment.NewLine }, StringSplitOptions.None);
            foreach (string item in arr_keyword)
            {
                Update_By_Keyword(seo_id, item, value, type);
            }

            return true;
        }


        public bool Delete(int id)
        {
            TSEO_Keyword existing = da.TSEO_Keyword.FirstOrDefault(p => p.ID_Keyword == id);
            if (existing != null)
            {
                da.TSEO_Keyword.Remove(existing);
                da.SaveChanges();
            }
            return true;

        }

        public bool Delete_BaiViet(int id)
        {
            TSEO_BaiViet existing = da.TSEO_BaiViet.FirstOrDefault(p => p.ID_BaiViet == id);
            if (existing != null)
            {
                da.TSEO_BaiViet.Remove(existing);
                da.SaveChanges();
            }
            return true;

        }

        public bool Create(int seo_id, string list_keyword)
        {
            string[] arr_keyword = list_keyword.Trim().Split(new[] { Environment.NewLine }, StringSplitOptions.None);
            foreach (string item in arr_keyword)
            {
                string keyword = item.Trim();
                if (!string.IsNullOrEmpty(keyword))
                {
                    var entCheck = da.TSEO_Keyword.FirstOrDefault(p => p.Keyword.ToLower() == keyword.ToLower());
                    if (entCheck == null)
                    {
                        TSEO_Keyword ent = new TSEO_Keyword();
                        ent.SEO_ID = seo_id;
                        ent.Keyword = keyword;
                        ent.Phan_Nhom = "";
                        ent.Loai_Nhom = 2;
                        ent.Create_Date = DateTime.Now;
                        da.TSEO_Keyword.Add(ent);
                    }
                }
                da.SaveChanges();
            }

            return true;

        }

        public bool Task_Create(int project_id, int loai_nhom, string nhom, int camket, string list_keyword, int typeTask)
        {
            string[] arr_keyword = list_keyword.Trim().Split(new[] { Environment.NewLine }, StringSplitOptions.None);
            foreach (string item in arr_keyword)
            {
                string _tmp = item.Replace("\t", "|");
                string[] arr = _tmp.Split('|');

                string keyword = arr[0].Trim();
                string chiphi_str = arr.Length > 1 ? arr[1].Trim() : "";
                if (!string.IsNullOrEmpty(keyword))
                {
                    decimal chiphi = Utilis.TryParseDecimal(chiphi_str);

                    TSEO_Keyword entCheck = da.TSEO_Keyword.FirstOrDefault(p => p.Keyword.ToLower() == keyword.ToLower() && p.SEO_ID == project_id);

                    if (entCheck == null)
                    {
                        TSEO_Keyword ent = new TSEO_Keyword();
                        ent.SEO_ID = project_id;
                        ent.Keyword = keyword;
                        ent.Phan_Nhom = nhom;
                        ent.Loai_Nhom = loai_nhom;
                        ent.Create_Date = DateTime.Now;
                        ent.Chi_Phi = chiphi;
                        ent.CamKet = camket;
                        ent.Int2 = typeTask; //1000-1001 is the task main & daily
                        //ent.Last_Index
                        da.TSEO_Keyword.Add(ent);
                    }
                    else if (chiphi > 0 || camket > 0)
                    {
                        //entCheck.SEO_ID = seo_id;
                        entCheck.Chi_Phi = chiphi;
                        entCheck.CamKet = camket;
                        //entCheck.Current_Index = thuhang;
                    }
                    da.SaveChanges();
                }
            }

            return true;

        }

        public bool Task_Copy(int from_id, int to_id, string ids)
        {
            string sql = string.Format("p_TSEO_Keyword_TaskCopy @from_id={0}, @to_id={1}, @ids='{2}'", from_id, to_id, ids);
            (new ConnectSQL()).ConnectAndExcule(sql);
            return true;
        }

        public bool Create_or_update(int seo_id, string list_keyword)
        {
            string[] arr_keyword = list_keyword.Trim().Split(new[] { Environment.NewLine }, StringSplitOptions.None);
            foreach (string item in arr_keyword)
            {
                int loai_nhom = 2;
                string _tmp = item.Replace("\t", "|");
                string[] arr = _tmp.Split('|');

                string keyword = arr[0].Trim();
                if (keyword.StartsWith("M_"))
                {
                    keyword = keyword.Replace("M_", "");
                    loai_nhom = 1;
                }
                string chiphi_str = arr.Length > 1 ? arr[1].Trim() : "";
                string camket_str = arr.Length > 2 ? arr[2].Trim() : "";
                string thuhang_str = arr.Length > 3 ? arr[3].Trim() : "";
                if (!string.IsNullOrEmpty(keyword))
                {
                    decimal chiphi = Utilis.TryParseDecimal(chiphi_str);
                    int camket = Utilis.TryParseInt(camket_str);
                    int thuhang = Utilis.TryParseInt(thuhang_str);

                    TSEO_Keyword entCheck = da.TSEO_Keyword.FirstOrDefault(p => p.Keyword.ToLower() == keyword.ToLower() && p.SEO_ID == seo_id);

                    if (entCheck == null)
                    {
                        TSEO_Keyword ent = new TSEO_Keyword();
                        ent.SEO_ID = seo_id;
                        ent.Keyword = keyword;
                        ent.Phan_Nhom = "";
                        ent.Loai_Nhom = loai_nhom;
                        ent.Create_Date = DateTime.Now;
                        ent.Chi_Phi = chiphi;
                        ent.CamKet = camket;
                        ent.Current_Index = thuhang;
                        //ent.Last_Index
                        da.TSEO_Keyword.Add(ent);
                    }
                    else if (chiphi > 0 || camket > 0)
                    {
                        //entCheck.SEO_ID = seo_id;
                        entCheck.Chi_Phi = chiphi;
                        entCheck.CamKet = camket;
                        //entCheck.Current_Index = thuhang;
                    }
                    da.SaveChanges();
                }
            }

            return true;

        }

        public string Update_ThuHang(int seo_id, string list_keyword)
        {
            string result = "";
            string[] arr_keyword = list_keyword.Trim().Split(new[] { Environment.NewLine }, StringSplitOptions.None);
            foreach (string item in arr_keyword)
            {
                string _tmp = item.Replace("\t", "|");
                string[] arr = _tmp.Split('|');

                string keyword = arr[0].Trim();
                string thuhang_str = arr.Length > 1 ? arr[1].Trim() : "";
                string link = arr.Length > 2 ? arr[2].Trim() : "";

                if (!string.IsNullOrEmpty(keyword))
                {
                    var ent = da.TSEO_Keyword.FirstOrDefault(p => p.Keyword.ToLower() == keyword.ToLower() && p.SEO_ID == seo_id);
                    if (ent != null)
                    {
                        int thuhang = Utilis.TryParseInt(thuhang_str);
                        ent.Current_Index = thuhang;
                        if (!string.IsNullOrEmpty(link))
                            ent.Str1 = link;
                    }
                    else
                        result += keyword + " error |";

                    da.SaveChanges();
                }
            }

            return result;

        }

        public TSEO_BaiViet Get_BaiViet_By_ID(int ID)
        {
            return da.TSEO_BaiViet.FirstOrDefault(p => p.ID_BaiViet == ID);
        }

        public TSEO_BaiViet Get_BaiViet(int ID_Keyword, int ref_type)
        {
            return da.TSEO_BaiViet.FirstOrDefault(p => p.ID_Keyword == ID_Keyword && p.Ref_type == ref_type);
        }

        public bool Update_BaiViet(TSEO_BaiViet ent)
        {
            var check = da.TSEO_BaiViet.FirstOrDefault(p => p.ID_Keyword == ent.ID_Keyword && p.Ref_type == ent.Ref_type);
            if (check == null)
                da.TSEO_BaiViet.Add(ent);
            da.SaveChanges();
            return true;

        }

        /// <summary>
        /// Bài viết SEO chính: Ref_type = 1 (theo p_TSEO_BaiViet_Rows / Count_Detail). Ghi đè bản mới nhất cùng loại.
        /// </summary>
        public bool Upsert_BaiViet_SEO_Main(int id_keyword, int staff_id, string title, string content, string metaTitle, string metaDescription)
        {
            const int refType = 1;
            string t = TruncateSeo(title, 250);
            string c = content ?? "";
            string mt = TruncateSeo(metaTitle, 70);
            string md = TruncateSeo(metaDescription, 300);

            var existing = da.TSEO_BaiViet
                .Where(p => p.ID_Keyword == id_keyword && (p.Ref_type == refType || p.Ref_type == null))
                .OrderByDescending(p => p.ID_BaiViet)
                .FirstOrDefault();

            if (existing != null)
            {
                existing.Title = t;
                existing.Content = c;
                existing.MucLuc = "";
                existing.MetaTitle = mt;
                existing.MetaDescription = md;
                existing.Modify_ID = staff_id;
                existing.Modify_Date = DateTime.Now;
            }
            else
            {
                var ent = new TSEO_BaiViet();
                ent.ID_Keyword = id_keyword;
                ent.Title = t;
                ent.Content = string.IsNullOrEmpty(c) ? "" : c;
                ent.MucLuc = "";
                ent.MetaTitle = mt;
                ent.MetaDescription = md;
                ent.Ref_type = refType;
                ent.Status = 0;
                ent.StaffID = staff_id;
                ent.Reg_ID = staff_id;
                ent.Modify_ID = staff_id;
                ent.Create_Date = DateTime.Now;
                ent.Modify_Date = DateTime.Now;
                ent.Link_Detail = "";
                da.TSEO_BaiViet.Add(ent);
            }

            var kw = da.TSEO_Keyword.FirstOrDefault(p => p.ID_Keyword == id_keyword);
            if (kw != null)
            {
                kw.MetaTitle = TruncateSeo(metaTitle, 250);
                kw.MetaDes = TruncateSeo(metaDescription, 500);
            }

            da.SaveChanges();
            return true;
        }

        static string TruncateSeo(string s, int maxLen)
        {
            if (string.IsNullOrEmpty(s)) return "";
            s = s.Trim();
            if (s.Length <= maxLen) return s;
            return s.Substring(0, maxLen);
        }

        /// <summary>
        /// Luu noi dung GPT vao TSEO_GetContent (upsert theo ID_Keyword). Cung cap nhat MetaTitle/MetaDes cua TSEO_Keyword.
        /// </summary>
        public bool Upsert_GetContent_ForKeyword(int id_keyword, int seo_id, string title, string description, string metaTitle, string metaDescription)
        {
            string t  = TruncateSeo(title, 250);
            string d  = description ?? "";
            string dShort = TruncateSeo(d, 490);
            string mt = TruncateSeo(metaTitle, 70);
            string md = TruncateSeo(metaDescription, 300);
            string linkKey = "kw_" + id_keyword;

            var existing = da.TSEO_GetContent.FirstOrDefault(p => p.Link == linkKey);
            if (existing != null)
            {
                existing.Title          = t;
                existing.Description    = dShort;
                existing.ContentPage    = d;
                existing.MetaTitle      = mt;
                existing.MetaDescription = md;
                existing.CreateDate     = DateTime.Now;
            }
            else
            {
                var ent = new TSEO_GetContent();
                ent.Link            = linkKey;
                ent.Title           = t;
                ent.Description     = dShort;
                ent.ContentPage     = d;
                ent.MetaTitle       = mt;
                ent.MetaDescription = md;
                ent.Str10           = id_keyword.ToString();
                ent.Str11           = seo_id.ToString();
                ent.CreateDate      = DateTime.Now;
                da.TSEO_GetContent.Add(ent);
            }

            var kw = da.TSEO_Keyword.FirstOrDefault(p => p.ID_Keyword == id_keyword);
            if (kw != null)
            {
                kw.MetaTitle = TruncateSeo(metaTitle, 250);
                kw.MetaDes   = TruncateSeo(metaDescription, 500);
            }

            da.SaveChanges();
            return true;
        }

        /// <summary>
        /// Sinh bai bang GPT va luu vao TSEO_GetContent; tra ve thong bao tom tat.
        /// </summary>
        public string Gemini_GenerateArticles_ForKeywords(int seoId, string commaKeywordIds, int staffId)
        {
            if (string.IsNullOrWhiteSpace(commaKeywordIds))
                return "Chua chon tu khoa (tick checkbox).";

            var sb = new System.Text.StringBuilder();
            foreach (string part in commaKeywordIds.Split(','))
            {
                int id = Utilis.TryParseInt(part.Trim());
                if (id <= 0) continue;

                try
                {
                    var kw = Get_Keyword_By_ID(id);
                    if (kw == null)
                    {
                        sb.AppendLine("ID " + id + ": khong tim thay tu khoa.");
                        continue;
                    }
                    if (!kw.SEO_ID.HasValue || kw.SEO_ID.Value != seoId)
                    {
                        sb.AppendLine("ID " + id + ": khong thuoc du an dang chon (SEO_ID=" + seoId + ").");
                        continue;
                    }

                    var payload = GeminiSeoService.GenerateForKeyword(kw.Keyword);
                    Upsert_GetContent_ForKeyword(id, seoId,
                        string.IsNullOrWhiteSpace(payload.title) ? kw.Keyword : payload.title,
                        payload.description,
                        payload.metaTitle,
                        payload.metaDescription);
                    sb.AppendLine("OK — " + kw.Keyword + " (ID " + id + ")");
                }
                catch (Exception ex)
                {
                    sb.AppendLine("Loi — keyword ID " + id + ": " + ex.Message);
                }
            }

            return sb.ToString().Trim();
        }

        public long Create_Reply(int ref_id, int ref_type, string content, string ip, int user_id, long? AttachFileID)
        {
            TReply ent = new TReply();
            ent.Content = content;
            ent.CreateDate = DateTime.Now;
            ent.IP = ip;
            ent.Rating = 0;
            ent.AttachFileID = AttachFileID;
            ent.Ref_ID = ref_id;
            ent.Ref_Type = ref_type;
            ent.Reg_ID = user_id;
            ent.StaffID = user_id;
            ent.Status = 1;
            da.TReplies.Add(ent);
            da.SaveChanges();
            return ent.ID_Reply;
        }

        public long Create_Reply_Auto(int ref_id, int ref_type, string content, string arr_to, int user_id, string sent_time)
        {
            TReply ent = new TReply();
            ent.Content = content;
            ent.CreateDate = DateTime.Now;
            ent.IP = "";
            ent.Rating = 0;
            ent.Ref_ID = ref_id;
            ent.Ref_Type = ref_type;
            ent.Reg_ID = user_id;
            ent.StaffID = user_id;
            ent.Status = 0;
            ent.Str2 = arr_to;
            ent.Str1 = sent_time;
            da.TReplies.Add(ent);
            da.SaveChanges();
            return ent.ID_Reply;
        }

        public DataSet Reply_Rows(int page, int pagesize, int ref_id, int ref_type, int status)
        {
            string sql = string.Format(@"[p_TReply_Rows] @intPage={0}, @intPageSize={1}, @ref_id={2}, @ref_type={3}, @status={4}"
                , page, pagesize, ref_id, ref_type, status);
            return (new ConnectSQL()).connect(sql);
        }
        public bool Delete_Reply(int id)
        {
            TReply existing = da.TReplies.FirstOrDefault(p => p.ID_Reply == id);
            if (existing != null)
            {
                if (existing.AttachFileID.HasValue)
                {
                    fileMng.DeleteCommonFile(existing.AttachFileID.Value, true);
                }
                da.TReplies.Remove(existing);
                da.SaveChanges();
            }
            return true;

        }

        public bool Create_BaiViet_TinDang_Array(int id_keyword, string list_link, int staff_id, int ref_type)
        {
            string[] arr = list_link.Trim().Split(new[] { Environment.NewLine }, StringSplitOptions.None);
            foreach (string item in arr)
            {
                string str = item.Trim();
                if (!string.IsNullOrEmpty(str))
                {
                    var entCheck = da.TSEO_BaiViet.FirstOrDefault(p => p.Link_Detail.ToLower() == str.ToLower());
                    if (entCheck == null)
                    {
                        TSEO_BaiViet ent = new TSEO_BaiViet();
                        ent.ID_Keyword = id_keyword;
                        ent.Title = str;
                        ent.Link_Detail = str;
                        ent.Ref_type = ref_type;

                        ent.MucLuc = "";
                        ent.Content = "";
                        ent.Status = 1;
                        ent.StaffID = staff_id;
                        ent.Reg_ID = staff_id;
                        ent.Modify_ID = staff_id;
                        ent.Modify_Date = DateTime.Now;
                        ent.Create_Date = DateTime.Now;
                        da.TSEO_BaiViet.Add(ent);
                    }
                }
                da.SaveChanges();
            }

            return true;

        }

        public bool Create_BaiViet_TinDang(int id_keyword, int seo_id, string link, int staff_id, int ref_type, int count_backlink)
        {
            string str = link.Trim();
            if (!string.IsNullOrEmpty(str))
            {
                var entCheck = da.TSEO_BaiViet.FirstOrDefault(p => p.Link_Detail.ToLower() == str.ToLower());
                if (entCheck == null)
                {
                    TSEO_BaiViet ent = new TSEO_BaiViet();
                    ent.ID_Keyword = id_keyword;
                    ent.Title = str;
                    ent.Link_Detail = str;
                    ent.Ref_type = ref_type;

                    ent.MucLuc = "";
                    ent.Content = "";
                    ent.StaffID = staff_id;
                    ent.Reg_ID = staff_id;
                    ent.Modify_ID = staff_id;
                    ent.Modify_Date = DateTime.Now;
                    ent.Create_Date = DateTime.Now;

                    ent.Int1 = count_backlink;
                    ent.Status = count_backlink > 0 ? 1 : 0;

                    ent.Int2 = seo_id;

                    da.TSEO_BaiViet.Add(ent);
                }
            }
            da.SaveChanges();

            return true;

        }



        public DataSet Check_Index()
        {
            string sql = string.Format(@"[p_TSEO_Keyword_Check_Index_Rows]");
            return (new ConnectSQL()).connect(sql);
        }

        public bool SEO_Log_Check_Index(long Ref_ID, int Log_value)
        {
            TSEO_Log ent = new TSEO_Log();
            ent.Ref_ID = (int)Ref_ID;
            ent.Ref_Type = "TSEO_Keyword";
            ent.Log_Type = "Check_Index";
            ent.Log_Date = DateTime.Now;
            ent.Log_Value_Int = Log_value;
            da.TSEO_Log.Add(ent);
            da.SaveChanges();
            return true;
        }

        public bool Delete_Log(long id)
        {
            TSEO_Log existing = da.TSEO_Log.FirstOrDefault(p => p.ID == id);
            if (existing != null)
            {
                da.TSEO_Log.Remove(existing);
                da.SaveChanges();
            }
            return true;

        }

        public DataSet Logs_Rows(int page, int pagesize, DateTime from_date, DateTime to_date, int seo_id, string log_type, int staff_id, int search_type, string search_text)
        {
            string sql = string.Format(@"[p_TSEO_Log_Rows] @intPage={0}, @intPageSize={1}, @seo_id={2}, @log_type=N'{3}', @staff_id={4}
                                                            , @search_type={5}, @strSearchText=N'{6}'
                                                            , @from_date=N'{7:yyyy-MM-dd 00:00}', @to_date=N'{8:yyyy-MM-dd 23:59}'"
                , page, pagesize, seo_id, log_type, staff_id, search_type, search_text, from_date, to_date);

            return (new ConnectSQL()).connect(sql);
        }

        public bool Save_GetContent(TSEO_GetContent ent)
        {
            try
            {
                TSEO_GetContent entCheck = da.TSEO_GetContent.FirstOrDefault(z => z.Link.ToLower() == ent.Link.ToLower());
                if (entCheck == null)
                    da.TSEO_GetContent.Add(ent);
                da.SaveChanges();

                return true;
            }
            catch
            {
                return false;
            }
        }

        public TSEO_GetContent Get_GetContent(string link)
        {
            return da.TSEO_GetContent.FirstOrDefault(z => z.Link.ToLower() == link.ToLower());
        }

        public DataSet GetContent_Rows(string type, int status)
        {
            string sql = string.Format(@"[p_TSEO_GetContent_Rows] @type='{0}', @status={1}", type, status);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet GetContent_Row(int id)
        {
            string sql = string.Format(@"[p_TSEO_GetContent_Row] @id=" + id);
            return (new ConnectSQL()).connect(sql);
        }

        public void GetContent_Post_XuongNonMuBaoHiem_News(int id)
        {
            string sql = string.Format(@"[p_TSEO_GetContent_Post_XuongMonMuBaoHiem] @id=" + id);
            (new ConnectSQL()).ConnectAndExcule(sql);
        }

        public IList<TProject> Project_Rows(int type, int status)
        {
            return da.TProjects.Where(p => (p.ProjectTypeID == type || type == 0) && (p.Status == status
                                                                                        || (status == 12 && p.Status > 0)
                                                                                        || status == -1)
                            ).OrderBy(z => z.SortOrder).ThenBy(z => z.Name).ToList();
        }

        public List<string> GetProjects(string text)
        {
            return da.TProjects.Where(z => z.Name.Contains(text)).OrderBy(p => p.Name).Select(p => p.Name).ToList();
        }
        public TProject GetProject_ByID(int _ID)
        {
            return da.TProjects.FirstOrDefault(z => z.ProjectID == _ID);
        }

        public IList<TProject> Project_Rows(int status, string types)
        {
            return da.TProjects.Where(p => (types.Contains(p.ProjectTypeID.ToString()) || types == "") && p.Status == status).OrderBy(z => z.SortOrder).ToList();
        }

        public IList<TProject> Project_Rows(int type, int status, int customer_id)
        {
            return da.TProjects.Where(p => (p.ProjectTypeID == type || type == 0) && p.CustomerID == customer_id && p.Status == status).OrderBy(z => z.SortOrder).ToList();
        }


        public DataSet TProject_Rows(int page, int pageSize, string sale_types, int cust_id, string userIDs, int status, int search_type, string search_text, DateTime from_date, DateTime to_date)
        {
            string sql = string.Format(@"[p_TProject_Rows] @intPage={0}, @intPageSize={1}, @strUserIDs='{2}'
                                            , @intStatus={3}, @intSearchType={4}, @strSearchText=N'{5}', 
                                            @fromDate='{6:yyyy-MM-dd}', @toDate='{7:yyyy-MM-dd}', @strTypes='{8}', @cust_ID={9}"
                , page, pageSize, userIDs, status, search_type, search_text, from_date, to_date, sale_types, cust_id);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet TProject_SEO_Report(int page, int pageSize, string sale_types, string userIDs, int status, int search_type, string search_text, DateTime from_date, DateTime to_date)
        {
            string sql = string.Format(@"[p_TProject_SEO_Report] @intPage={0}, @intPageSize={1}, @strUserIDs='{2}'
                                            , @intStatus={3}, @intSearchType={4}, @strSearchText=N'{5}', 
                                            @fromDate='{6:yyyy-MM-dd}', @toDate='{7:yyyy-MM-dd}', @strTypes='{8}'"
                , page, pageSize, userIDs, status, search_type, search_text, from_date, to_date, sale_types);
            return (new ConnectSQL()).connect(sql);
        }
        public void Update_Project(int id, object p_value, string type)
        {
            var ent = da.TProjects.FirstOrDefault(p => p.ProjectID == id);
            if (ent != null)
            {
                if (type == "Name") ent.Name = p_value.ToString().Trim();
                else if (type == "Domain") ent.Domain = p_value.ToString().Trim();
                else if (type == "Note" || type == "Ghi_Chu") ent.Note = p_value.ToString().Trim();
                else if (type == "ProjectTypeID" || type == "Loai") ent.ProjectTypeID = Utilis.TryParseInt(p_value);
                else if (type == "StartDate") ent.StartDate = Utilis.TryParseDate(p_value);
                else if (type == "EndDate") ent.EndDate = Utilis.TryParseDate(p_value);
                else if (type == "EmployeeID") ent.EmployeeID = Utilis.TryParseInt(p_value);
                else if (type == "CustomerID") ent.CustomerID = Utilis.TryParseInt(p_value);
                else if (type == "SortOrder") ent.SortOrder = Utilis.TryParseInt(p_value);
                else if (type == "Status") ent.Status = Utilis.TryParseInt(p_value);
                else if (type == "WebsiteID") ent.WebsiteID = Utilis.TryParseInt(p_value);

                else if (type == "DELETE") da.TProjects.Remove(ent);
                //else if (type == "DUP") Duplicate_Service(id);

                da.SaveChanges();
            }
        }

        public void Create_Project(TProject ent)
        {
            da.TProjects.Add(ent);
            da.SaveChanges();
        }

        public TSEO_Category_BaiViet GetCategoryBaiViet_ByProjectID(int _pID, int _cateID)
        {
            return da.TSEO_Category_BaiViet.FirstOrDefault(z => z.ProjectID == _pID && z.CateID == _cateID);
        }

        public void Create_or_Update_CategoryBaiViet(TSEO_Category_BaiViet ent)
        {
            var check = da.TSEO_Category_BaiViet.FirstOrDefault(z => z.ProjectID == ent.ProjectID && z.CateID == ent.CateID);
            if (check == null)
                da.TSEO_Category_BaiViet.Add(ent);
            else
            {
                check.Name = ent.Name;
            }
            da.SaveChanges();
        }

        public DataSet TSEO_Category_BaiViet_Rows(int project_id, int status, int parent_ID)
        {
            string sql = string.Format(@"[p_TSEO_Category_BaiViet_Rows] @ProjectID={0}, @Status = {1}, @ParentID={2}", project_id, status, parent_ID);
            return (new ConnectSQL()).connect(sql);
        }



        public DataSet Report_SEO(int project_id, int report_type, int search_type, string search_text, DateTime from_date, DateTime to_date)
        {
            string sql = string.Format(@"[p_Report_SEO] @project_id={0},  @report_type = {1},
                                            @intSearchType={2}, @strSearchText=N'{3}', 
                                            @fromDate='{4:yyyy-MM-dd}', @toDate='{5:yyyy-MM-dd}'"
                , project_id, report_type, search_type, search_text, from_date, to_date);
            return (new ConnectSQL()).connect(sql);
        }

      
        public bool DataForSEO_Keyword_Delete(string domain)
        {
            if (string.IsNullOrWhiteSpace(domain))
                throw new ArgumentException("Domain không được để trống.");

            var parameters = new SqlParameter[]
            {
        new SqlParameter("@Domain", domain)
            };

            ConnectSQL db = new ConnectSQL();
            db.execute_sql("p_DataForSEO_Keyword_Delete_ByDomain", parameters);
            return true;
        }


        public bool DataForSEO_Keyword_UpdateField(string domain, string columnName, string value, string originalValue = "")
        {
            var allowedColumns = new Dictionary<string, string>
    {
        { "Status",          "nvarchar" },
        { "Note",            "nvarchar" },
        { "CheckEveryWeeks", "int"      },
        { "NextCheckDate",   "date"     },
        { "TargetDomain",    "nvarchar" },
        { "Rank_Current",    "int"      },
        { "Rank_Last",       "int"      },
        { "Depth",           "int"      },
        { "RetryCount",      "int"      },
        { "ErrorMsg",        "nvarchar" },
    };

            if (!allowedColumns.TryGetValue(columnName, out string colType))
                throw new ArgumentException($"Cột '{columnName}' không được phép update.");

            object sqlValue = DataForSEOKeyword_ConvertValue(value, colType, originalValue);

            // Dùng ConnectAndExcule vì câu lệnh là Text (không phải StoredProcedure)
            // Tên cột đã được whitelist nên an toàn khi ghép string
            string sql = $"UPDATE TDataForSEO_Keyword SET [{columnName}] = @Value WHERE TargetDomain = @domain";

            // Dùng ConnectAndExcule với parameterized query
            // => Cần thêm overload nhận SqlParameter[] vào ConnectSQL (xem bên dưới)
            var parameters = new SqlParameter[]
            {
        new SqlParameter("@Value", sqlValue),
        new SqlParameter("@domain",    domain)
            };

            ConnectSQL db = new ConnectSQL();
            db.ConnectAndExcule_WithParams(sql, parameters); // hàm thêm vào ConnectSQL

            return true;
        }
        private object DataForSEOKeyword_ConvertValue(string value, string colType, string columnName = "", string originalValue = "")
        {
            if (string.IsNullOrWhiteSpace(value)) return DBNull.Value;

            switch (colType)
            {
                case "date":
                    // Chặn nếu original đang NULL
                    if (columnName == "NextCheckDate" && string.IsNullOrEmpty(originalValue))
                        throw new InvalidOperationException("Không thể cập nhật: chưa có ngày kiểm tra.");

                    if (!DateTime.TryParseExact(value, "dd/MM/yyyy",
                        System.Globalization.CultureInfo.InvariantCulture,
                        System.Globalization.DateTimeStyles.None, out DateTime dt))
                        throw new FormatException($"Định dạng ngày không hợp lệ: {value}");

                    // Double check ngày mới phải > hôm nay
                    if (dt.Date <= DateTime.Today)
                        throw new ArgumentOutOfRangeException(
                            $"Ngày kiểm tra phải lớn hơn hôm nay ({DateTime.Today:dd/MM/yyyy})");


                    return dt;

                case "int":
                    if (int.TryParse(value, out int num)) return num;
                    throw new FormatException($"Giá trị không phải số nguyên: {value}");

                default:
                    return value;
            }
        }
        private object DataForSEOKeyword_ConvertValue_BK(string value, string colType)
        {
            if (string.IsNullOrWhiteSpace(value)) return DBNull.Value;

            switch (colType)
            {
                case "date":
                    if (DateTime.TryParseExact(value, "dd/MM/yyyy",
                        System.Globalization.CultureInfo.InvariantCulture,
                        System.Globalization.DateTimeStyles.None, out DateTime dt))
                        return dt;
                    throw new FormatException($"Định dạng ngày không hợp lệ: {value}");

                case "int":
                    if (int.TryParse(value, out int num)) return num;
                    throw new FormatException($"Giá trị không phải số nguyên: {value}");

                default: // nvarchar
                    return value;
            }
        }


        public DataSet DataForSEO_Report_Dashboard()
        {
            string sql = "[p_DataForSEO_Report_Dashboard]";
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet DataForSEO_Keyword_Report(int seo_id, string keyword = "", string status = null, int onlyManual = 0)
        {
            string sql = string.Format("[p_DataForSEO_Keyword_Report] @SEO_ID={0}, @keyword=N'{1}', @Status={2}, @OnlyManual={3}",
                seo_id,
                keyword.Replace("'", "''"),
                status == null ? "NULL" : "N'" + status.Replace("'", "''") + "'",
                onlyManual);
            return (new ConnectSQL()).connect(sql);
        }

        /// <summary>
        /// Import các keyword theo danh sách ID vào hệ thống DataForSEO crawl.
        /// Gọi SP p_DataForSEO_Keyword_ImportByIDs.
        /// </summary>
        /// <param name="seo_id">ID dự án (TProject)</param>
        /// <param name="keyword_ids">CSV các ID_Keyword từ TSEO_Keyword, VD: "101,102,103"</param>
        /// <returns>Số keyword mới được import (0 nếu tất cả đã tồn tại)</returns>
        public int DataForSEO_ImportByIDs(string keyword_ids,
            int checkEveryWeeks = 1,
            string locationName = "Vietnam",
            string languageCode = "vi",
            string seDomain = "google.com.vn",
            int depth = 50)
        {
            string sql = string.Format(
                "DECLARE @cnt INT; EXEC [p_DataForSEO_Keyword_ImportByIDs]" +
                " @KeywordIDs=N'{0}', @CheckEveryWeeks={1}, @LocationName=N'{2}'," +
                " @LanguageCode=N'{3}', @SeDomain=N'{4}', @Depth={5}," +
                " @ImportedCount=@cnt OUTPUT; SELECT @cnt AS ImportedCount",
                keyword_ids.Replace("'", "''"),
                checkEveryWeeks,
                locationName.Replace("'", "''"),
                languageCode.Replace("'", "''"),
                seDomain.Replace("'", "''"),
                depth);
            DataSet ds = (new ConnectSQL()).connect(sql);
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                return Utilis.TryParseInt(ds.Tables[0].Rows[0]["ImportedCount"]);
            return 0;
        }

        /// <summary>
        /// Import keyword theo tên (nhập tay, mỗi dòng 1 từ).
        /// Gọi SP p_DataForSEO_Keyword_ImportByKeywords.
        /// seo_id cần truyền vào để tìm đúng keyword trong TSEO_Keyword.
        /// </summary>
        public int DataForSEO_ImportByKeywords(int seo_id, string keyword_list,
            int checkEveryWeeks = 1,
            string locationName = "Vietnam",
            string languageCode = "vi",
            string seDomain = "google.com.vn",
            int depth = 50)
        {
            string sql = string.Format(
                "DECLARE @cnt INT; EXEC [p_DataForSEO_Keyword_ImportByKeywords]" +
                " @SEO_ID={0}, @KeywordList=N'{1}', @CheckEveryWeeks={2}, @LocationName=N'{3}'," +
                " @LanguageCode=N'{4}', @SeDomain=N'{5}', @Depth={6}," +
                " @ImportedCount=@cnt OUTPUT; SELECT @cnt AS ImportedCount",
                seo_id,
                keyword_list.Replace("'", "''"),
                checkEveryWeeks,
                locationName.Replace("'", "''"),
                languageCode.Replace("'", "''"),
                seDomain.Replace("'", "''"),
                depth);
            DataSet ds = (new ConnectSQL()).connect(sql);
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                return Utilis.TryParseInt(ds.Tables[0].Rows[0]["ImportedCount"]);
            return 0;
        }

        /// <summary>
        /// Đặt keyword vào hàng chờ chạy thủ công (ManualPending).
        /// - keywordText có giá trị → tìm theo tên keyword trong seoId (gọi SP ByText)
        /// - keywordText rỗng        → dùng externalIds (gọi SP by IDs)
        /// Nếu keyword chưa có trong TDataForSEO_Keyword thì tự INSERT luôn.
        /// </summary>
        public int DataForSEO_SetManualPending(string externalIds, int seoId = 0, string keywordText = null,
            int checkEveryWeeks = 1,
            string locationName = "Vietnam",
            string languageCode = "vi",
            string seDomain = "google.com.vn",
            int depth = 50)
        {
            string sql;
            if (!string.IsNullOrEmpty(keywordText) && seoId > 0)
            {
                // Tìm theo tên keyword
                sql = string.Format(
                    "EXEC [p_DataForSEO_Keyword_SetManualPending]" +
                    " @SEO_ID={0}, @KeywordList=N'{1}', @CheckEveryWeeks={2}, @LocationName=N'{3}'," +
                    " @LanguageCode=N'{4}', @SeDomain=N'{5}', @Depth={6}",
                    seoId,
                    keywordText.Replace("'", "''"),
                    checkEveryWeeks,
                    locationName.Replace("'", "''"),
                    languageCode.Replace("'", "''"),
                    seDomain.Replace("'", "''"),
                    depth);
            }
            else if (!string.IsNullOrEmpty(externalIds))
            {
                // Tìm theo ExternalID
                sql = string.Format(
                    "EXEC [p_DataForSEO_Keyword_SetManualPending]" +
                    " @ExternalIDs=N'{0}', @CheckEveryWeeks={1}, @LocationName=N'{2}'," +
                    " @LanguageCode=N'{3}', @SeDomain=N'{4}', @Depth={5}",
                    externalIds.Replace("'", "''"),
                    checkEveryWeeks,
                    locationName.Replace("'", "''"),
                    languageCode.Replace("'", "''"),
                    seDomain.Replace("'", "''"),
                    depth);
            }
            else return 0;

            DataSet ds = (new ConnectSQL()).connect(sql);
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                return Utilis.TryParseInt(ds.Tables[0].Rows[0]["UpdatedCount"]);
            return 0;
        }



        #region Project Info

        public int ProjectInfo_GetInfoID(int projectId)
        {
            string sql = string.Format("SELECT InfoID FROM TProject_Info WHERE ProjectID = {0}", projectId);
            return (new ConnectSQL()).ConnectAndExculeScala(sql);
        }

        public DataSet ProjectInfo_GetList(int projectId)
        {
            string sql = string.Format("EXEC SP_TProject_Info_GetList @ProjectID={0}", projectId);
            return (new ConnectSQL()).connect(sql);
        }

        public bool ProjectInfo_Upsert(int projectId, string googleDocsMain, string reportLink, string currentLink, string note, int actionBy)
        {
            var parameters = new SqlParameter[]
            {
                new SqlParameter("@ProjectID", projectId),
                new SqlParameter("@GoogleDocsMain", string.IsNullOrEmpty(googleDocsMain) ? DBNull.Value : (object)googleDocsMain),
                new SqlParameter("@ReportLink", string.IsNullOrEmpty(reportLink) ? DBNull.Value : (object)reportLink),
                new SqlParameter("@CurrentLink", string.IsNullOrEmpty(currentLink) ? DBNull.Value : (object)currentLink),
                new SqlParameter("@Note", string.IsNullOrEmpty(note) ? DBNull.Value : (object)note),
                new SqlParameter("@ActionBy", actionBy)
            };
            ConnectSQL db = new ConnectSQL();
            db.execute_sql("SP_TProject_Info_Upsert", parameters);
            return true;
        }

        public DataSet ProjectLinks_GetList(int infoId)
        {
            string sql = string.Format("EXEC SP_TProject_Links_GetList @InfoID={0}", infoId);
            return (new ConnectSQL()).connect(sql);
        }

        public bool ProjectLinks_Save(int? linkId, int infoId, string linkType, string linkUrl, string linkLabel, int sortOrder, bool isActive, int actionBy)
        {
            var parameters = new List<SqlParameter>
            {
                new SqlParameter("@InfoID", infoId),
                new SqlParameter("@LinkType", linkType),
                new SqlParameter("@LinkUrl", linkUrl),
                new SqlParameter("@LinkLabel", string.IsNullOrEmpty(linkLabel) ? DBNull.Value : (object)linkLabel),
                new SqlParameter("@SortOrder", sortOrder),
                new SqlParameter("@IsActive", isActive),
                new SqlParameter("@ActionBy", actionBy)
            };
            if (linkId.HasValue && linkId.Value > 0)
            {
                parameters.Add(new SqlParameter("@LinkID", linkId.Value));
            }

            ConnectSQL db = new ConnectSQL();
            db.execute_sql("SP_TProject_Links_Save", parameters.ToArray());
            return true;
        }

        public bool ProjectLinks_Delete(int linkId, int actionBy)
        {
            var parameters = new SqlParameter[]
            {
                new SqlParameter("@LinkID", linkId),
                new SqlParameter("@ActionBy", actionBy)
            };
            ConnectSQL db = new ConnectSQL();
            db.execute_sql("SP_TProject_Links_Delete", parameters);
            return true;
        }

        public DataSet ProjectLog_GetList(int infoId)
        {
            string sql = string.Format("EXEC SP_TProject_InfoLog_GetList @InfoID={0}", infoId);
            return (new ConnectSQL()).connect(sql);
        }

        #endregion

    }
}