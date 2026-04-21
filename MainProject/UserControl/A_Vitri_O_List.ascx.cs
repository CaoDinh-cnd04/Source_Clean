
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.Controls;
using PQT.API;
using MainProject.BLC;
using System.Data;
using UserManagement.DAC;
using UserManagement.BLC;
using MainProject.DAC;

namespace MainProject
{
    public partial class A_Vitri_O_List : CommonUserControl
    {
        int pagesize = 100;
        MainProject_BLC_ChuaVanPhuc blc = new MainProject_BLC_ChuaVanPhuc();
        //MainProject_BLC_A_Khoa_Hoc blc_khoahoc = new MainProject_BLC_A_Khoa_Hoc();

        UserMng_BLC_Users user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc_user = new UserMng_BLC_ACL_ROLES_USERS();

        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        MainProject_BLC_TCustomer blc_cus = new MainProject_BLC_TCustomer();

        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!IsPostBack)
            {
                //txtFromDate.SelectedDate = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
                txtToDate.SelectedDate = DateTime.Now;

                Bind_Drop_List();
                BindGirdView();
            }
        }

        private DataSet Get_Data(int page, int pageSize)
        {
            string lau_khuvuc = dl_khuvuc_tang.SelectedValue;
            int status = Convert.ToInt32(dl_status.SelectedValue);
            int search_type = Utilis.TryParseInt(dl_search_type.SelectedValue);
            DataSet ds = blc.RowsA_ViTri_O_Search(page, pageSize, lau_khuvuc, status, search_type, txtSearch.Text.Trim(),txtFromDate.SelectedDate, txtToDate.SelectedDate);
            return ds;
        }
        private void BindGirdView()
        {
            DataSet ds = Get_Data(this.CurrentPage, pagesize);

            if (ds !=null && ds.Tables.Count > 0)
            {
                gvList.DataSource = ds.Tables[0];
                gvList.DataBind();

                int total = Convert.ToInt32(ds.Tables[1].Rows[0][0]);
                lbl_total.Text= total.ToString("N0");
                PQTPager1.RecordCount = total;

                PQTPager1.PageSize = pagesize;
                PQTPager1.PagerButtonCount = 5;

                PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
            }
            else
            {
                gvList.DataSource = null;
                gvList.DataBind();
            }
        }

        private void Bind_Drop_List()
        {
            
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

        public int numpage()
        {
            int page = this.CurrentPage;
            int pagesize = 10;

            if (page > 1)
                return ((Convert.ToInt16(page) * pagesize - pagesize) > 0) ? (Convert.ToInt16(page) * pagesize - pagesize) : 0;
            return 0;
        }

        protected void Pager_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGirdView();
        }

        protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                //blc.Delete(Utilis.TryParseInt(e.CommandArgument));
            }
            BindGirdView();

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGirdView();
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            DataSet ds = Get_Data(1, int.MaxValue);
            if (ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0) return;

            GridViewExportUtil.Export("ViTriO.xls", ds.Tables[0]);
        }

    }
}
