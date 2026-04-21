using MainProject.BLC;
using MainProject.DAC;
using Microsoft.VisualBasic.Devices;
using PQT.API;
using PQT.Common;
using PQT.Controls;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using UserManagement.BLC;
using UserManagement.DAC;

namespace MainProject.UserControl
{
    public partial class TSEO_Keyword_List : CommonUserControl
    {
        MainProject_BLC_SEO blc = new MainProject_BLC_SEO();
        //UserMng_BLC_Users blc_user = new UserMng_BLC_Users();
        //UserMng_BLC_ACL_ROLES_USERS blc_role_user = new UserMng_BLC_ACL_ROLES_USERS();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Drop();
                BindStaff();

                if (Session["Search_SEO_Nhom"] != null) txt_nhom.Text = Session["Search_SEO_Nhom"].ToString();
                if (Session["Search_SEOType"] != null) dl_type.SelectedValue = Session["Search_SEOType"].ToString();
                //if (Session["Search_SEOID"] != null)
                //{
                //    dl_seo.SelectedValue = Session["Search_SEOID"].ToString();
                //    dl_seo_project.SelectedValue = Session["Search_SEOID"].ToString();
                //}

                BindGridView();
            }
        }

        private void Bind_Drop()
        {
            int type = Helper.ValidateParam("type", 1);
            IList<TProject> list = blc.Project_Rows(type, -1);

            int project_id = Helper.ValidateParam("pID", -1);

            SEO.Bind_Drop_Project(dl_seo, list, project_id);
            SEO.Bind_Drop_Project(dl_seo_project, list, project_id);
        }

        //private void Bind_Drop_BK()
        //{
        //    MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        //    string option_1 = Helper.ValidateParam("op1", "");
        //    IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword_And_Option1("SEOProject", option_1);
        //    dl_seo.DataSource = list;
        //    dl_seo.DataTextField = "Name";
        //    dl_seo.DataValueField = "Option2";
        //    dl_seo.DataBind();

        //    dl_seo_project.DataSource = list;
        //    dl_seo_project.DataTextField = "Name";
        //    dl_seo_project.DataValueField = "Option2";
        //    dl_seo_project.DataBind();
        //}

        private void BindStaff()
        {
            UserMng_BLC_ACL_ROLES blc_role = new UserMng_BLC_ACL_ROLES();
            UserMng_BLC_ACL_ROLES_USERS blc_role_user = new UserMng_BLC_ACL_ROLES_USERS();

            int Roles_All_ID = Convert.ToInt32(Config.GetConfigValue_From_Config("Role_All_ID"));
            ACL_ROLES role = blc_role.GetRoles_byId(Roles_All_ID);
            if (role != null)
            {
                int roleID = blc_role.GetRoles_byName("NhanVien").ID;
                dl_staff.DataSource = blc_role_user.GetUserListInfo_byRoleID(roleID);
                dl_staff.DataTextField = "USER_NAME";
                dl_staff.DataValueField = "ID";
                dl_staff.DataBind();
                dl_staff.Items.Insert(0, new ListItem("Tất cả", "0"));

                //bool is_admin = this.IsAdmin;
                //if (!is_admin)
                //{
                //    dl_staff.SelectedValue = this.UserID.ToString();
                //    dl_staff.Enabled = false;
                //}
            }
        }


        private void BindGridView()
        {
            Session["Search_SEOID"] = dl_seo.SelectedValue;
            Session["Search_SEOType"] = dl_type.SelectedValue;
            Session["Search_SEO_Nhom"] = txt_nhom.Text;

            int type = Convert.ToInt32(dl_type.SelectedValue);
            int status = Convert.ToInt32(ddlStatus.SelectedValue);
            int seo_id = Utilis.TryParseInt(dl_seo.SelectedValue);
            int staff_id = Convert.ToInt32(dl_staff.SelectedValue);
            int top_from = Utilis.TryParseInt(txt_top_from.Text, 1);
            int top_to = Utilis.TryParseInt(txt_top_to.Text, 1001);
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            string searchText = txtKeyword.Text;
            string nhom = txt_nhom.Text;

            DataSet ds = blc.Keyword_Rows(this.CurrentPage, this.PageSize, seo_id, type, status, staff_id, search_type, searchText, nhom, top_from, top_to);

            if (ds.Tables.Count < 2)
                return;
            gvList.DataSource = ds.Tables[0];
            gvList.DataBind();

            rpt_total.DataSource = ds.Tables[1];
            rpt_total.DataBind();

            int total = Utilis.TryParseInt(ds.Tables[1].Rows[0][0]);
            lbl_total.Text = total.ToString();
            PQTPager1.RecordCount = total;

            PQTPager1.PageSize = PageSize;
            PQTPager1.PagerButtonCount = 10;
            PQTPager1.CurrentPageIndex = this.CurrentPage - 1;

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {

            this.CurrentPage = 1;
            BindGridView();
        }

        protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Utilis.TryParseInt(e.CommandArgument);
            if (e.CommandName == "DeleteItem")
            {
                blc.Delete(id);
            }
            BindGridView();
        }

        protected void Pager_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGridView();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            int seo_id = Utilis.TryParseInt(dl_seo_project.SelectedValue);
            string keyword = txt_keywords.Text.Trim()
            .Replace((char)160, ' ')   // đổi NBSP về space thường
            .Trim()
            .Normalize(NormalizationForm.FormC);

            keyword = Regex.Replace(keyword, @"\s+", " ");

            blc.Create_or_update(seo_id, txt_keywords.Text.Trim());
            BindGridView();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txt_keyword_update.Text))
                blc.Update_Multi_By_List_Keyword(this.SEO_ID, txt_keyword_update.Text, txt_update_value.Text, dl_update_column.SelectedValue);
            else
                blc.Update_Multi(hdn_ids.Value, txt_update_value.Text, dl_update_column.SelectedValue);
            BindGridView();
        }

        protected void btnUpdate_Command(object sender, CommandEventArgs e)
        {
            if (e.CommandName == "UpdateThuHang")
            {
                int seo_id = Utilis.TryParseInt(dl_seo_project.SelectedValue);
                if (!string.IsNullOrEmpty(txt_keywords.Text))
                {
                    string result = blc.Update_ThuHang(seo_id, txt_keywords.Text.Trim());
                    if (!string.IsNullOrEmpty(result))
                        MessageBox.Show("Result: " + result);
                }
            }

            BindGridView();
        }



        protected void btnDelete_Click(object sender, EventArgs e)
        {
            foreach (string item in hdn_ids.Value.Split(','))
            {
                int id = Utilis.TryParseInt(item.Trim());
                blc.Delete(id);
            }
            BindGridView();
        }

        protected void btnImportDataForSEO_Click(object sender, EventArgs e)
        {
            int weeks       = Utilis.TryParseInt(txt_dfseo_weeks.Text, 2);
            string location = txt_dfseo_location.Text.Trim();
            string lang     = txt_dfseo_lang.Text.Trim();
            string se       = txt_dfseo_se.Text.Trim();
            int depth       = Utilis.TryParseInt(txt_dfseo_depth.Text, 50);

            if (weeks < 1)  weeks  = 1;
            if (depth < 10) depth  = 10;
            if (string.IsNullOrEmpty(location)) location = "Vietnam";
            if (string.IsNullOrEmpty(lang))     lang     = "vi";
            if (string.IsNullOrEmpty(se))       se       = "google.com.vn";

            int imported;
            string keywordText = txt_dfseo_keywords.Text.Trim();

            if (!string.IsNullOrEmpty(keywordText))
            {
                // Case 2: nhập tên keyword trực tiếp → dùng SP ImportByKeywords
                imported = blc.DataForSEO_ImportByKeywords(this.SEO_ID , keywordText, weeks, location, lang, se, depth);
            }
            else
            {
                // Case 1: dùng danh sách ID đã check
                string ids = hdn_ids.Value.Trim().Trim(',');
                if (string.IsNullOrEmpty(ids)) return;
                imported = blc.DataForSEO_ImportByIDs(ids, weeks, location, lang, se, depth);
            }

            MessageBox.Show(string.Format("Import DataForSEO: {0} từ khoá mới được thêm vào hàng chờ crawl.", imported));
            BindGridView();
        }

        protected int PageSize
        {
            get
            {
                int pagesize = Utilis.TryParseInt(txt_pageSize.Text);
                return pagesize > 0 ? pagesize : 200;
            }
        }
        private int CurrentPage
        {
            get
            {
                if (ViewState["g_CurrentPage"] != null)
                    return Convert.ToInt32(ViewState["g_CurrentPage"]);
                return 1;
            }
            set
            {
                ViewState["g_CurrentPage"] = value;
            }
        }

        protected int SEO_ID
        {
            get {
                return Helper.ValidateParam("pID", 0);
            }
        }

        protected void dl_seo_SelectedIndexChanged(object sender, EventArgs e)
        {
            string url = this.URL_Change_Param("pID", dl_seo.SelectedValue);
            Response.Redirect(url);
        }
    }
}