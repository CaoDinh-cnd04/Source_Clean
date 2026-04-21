using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.Controls;
using MainProject.BLC;
using MainProject.DAC;
using PQT.API;
using System.Data;

namespace MainProject.UserControl
{
    public partial class Khoa_Hoc_Public : CommonUserControl
    {
        MainProject_BLC_A_Khoa_Hoc blc = new MainProject_BLC_A_Khoa_Hoc();
        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                txtDateFrom.SelectedDate = DateTime.Now.AddMonths(-12);
                txtDateTo.SelectedDate = DateTime.Now.AddMonths(3);
                Bind_Drop_List();
                BindGridView();
            }
        }

        private void BindGridView()
        {
            int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            int trang_thai = Utilis.TryParseInt(dl_khoa_hoc_status.SelectedValue);
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            string search_text = txtKeyword.Text.Trim();
            
            DataSet ds = blc.Rows_Khoa_hoc(this.CurrentPage, pageSize, trang_thai, Khoa_Hoc_Type.Public, txtDateFrom.SelectedDate, txtDateTo.SelectedDate, search_type, search_text, this.UserID);
            if (ds.Tables.Count >= 2)
            {
                gvList.DataSource = ds.Tables[0];
                gvList.DataBind();
                int total = Utilis.TryParseInt(ds.Tables[1].Rows[0][0]);
                PQTPager1.RecordCount = total;

                lblTotal.Text = lblTotal_1.Text = total.ToString();

                PQTPager1.PageSize = pageSize;
                PQTPager1.PagerButtonCount = 10;
                PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
            }
            else
            {
                gvList.DataSource = null;
                gvList.DataBind();
                PQTPager1.RecordCount = 0;
                lblTotal.Text = lblTotal_1.Text = "0";
            }
        }

        private void Bind_Drop_List()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("KhoaHoc_Status");
            dl_khoa_hoc_status.DataSource = list;
            dl_khoa_hoc_status.DataTextField = "Name";
            dl_khoa_hoc_status.DataValueField = "BaseID";
            dl_khoa_hoc_status.DataBind();
            dl_khoa_hoc_status.Items.Insert(0, new ListItem("Tất cả", "-1"));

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
            int pageSize = this.PageSize;//Convert.ToInt32(ddlPageSize.SelectedValue);
            int page = this.CurrentPage;


            if (page > 1)
                return ((Convert.ToInt16(page) * pageSize - pageSize) > 0) ? (Convert.ToInt16(page) * pageSize - pageSize) : 0;
            return 0;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            this.CurrentPage = 1;
            BindGridView();
        }



        protected void PQTPager1_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGridView();
        }

        protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                int  item_id = Utilis.TryParseInt(e.CommandArgument);
                blc.Delete(item_id);
                BindGridView();
            }
        }

        protected int PageSize
        {
            get
            {
                return Convert.ToInt32(ddlPageSize.SelectedValue);
            }
        }


        #region Export Data

        private void Remove_Column(DataTable dt, string ColumnName)
        {
            if (dt.Columns.Contains(ColumnName))
                dt.Columns.Remove(ColumnName);
        }

        private void Edit_Column_Name(DataTable dt, string ColumnName, string NewNameColumn)
        {
            if (dt.Columns.Contains(ColumnName))
                dt.Columns[ColumnName].ColumnName = NewNameColumn;
        }

        private void AddColumn(DataTable dt, string ColumnName)
        {
            DataColumn dc = new DataColumn(ColumnName);
            dc.DataType = typeof(string);
            dc.DefaultValue = dt.TableName;
            dt.Columns.Add(dc);
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            int trang_thai = Utilis.TryParseInt(dl_khoa_hoc_status.SelectedValue);
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            string search_text = txtKeyword.Text.Trim();

            DataSet ds = blc.Rows_Khoa_hoc(1, int.MaxValue, trang_thai, Khoa_Hoc_Type.Public, txtDateFrom.SelectedDate, txtDateTo.SelectedDate, search_type, search_text, this.UserID);
            DataTable table = ds.Tables[0];
            if (table.Rows.Count == 0) return;

            //Remove_Column(table, "NUM");
            //Remove_Column(table, "CustomerID");
            //Remove_Column(table, "ParentID");
            //Remove_Column(table, "CustomerTypeID");
            //Remove_Column(table, "RegionID");
            //Remove_Column(table, "AreaID");
            //Remove_Column(table, "TerID");
            //Remove_Column(table, "SubTerID");
            //Remove_Column(table, "STATUS");
            //Remove_Column(table, "ContactName");

            //table.Columns["ZuelligCode"].SetOrdinal(0);
            //table.Columns["KimDoCode"].SetOrdinal(1);

            GridViewExportUtil.Export("Khoa_hoc_public.xls", table);
        }

        #endregion
    }
}