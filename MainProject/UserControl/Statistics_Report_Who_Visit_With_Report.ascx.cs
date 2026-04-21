using MainProject.BLC;
using PQT.API;
using PQT.Controls;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MainProject.UserControl
{
    public partial class Statistics_Report_Who_Visit_With_Report : CommonUserControl
    {
        int page_size = 100;
        MainProject_BLC_Common blc = new MainProject_BLC_Common();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Year_Month();
                BindGridView();
            }

        }

        private DataSet Get_Data(int p_page, int p_page_size)
        {
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);

            DateTime start_date = txtDateFrom.SelectedDate;
            DateTime end_date = txtDateTo.SelectedDate;

            DataSet ds = blc.Log_Visit_Who_Visit(p_page, p_page_size, start_date, end_date, search_type, txt_search_text.Text.Trim());
            return ds;
        }
        private void BindGridView()
        {
            Bind_Date_Label();

            DataSet ds = Get_Data(this.CurrentPage, page_size);
            if (ds.Tables[0].Rows.Count > 0)
            {
                rpt_list.DataSource = ds.Tables[0];
                rpt_list.DataBind();

                int total = Convert.ToInt32(ds.Tables[1].Rows[0][0]);
                PQTPager1.RecordCount = total;

                lblTotal.Text = total.ToString();

                PQTPager1.PageSize = page_size;
                PQTPager1.PagerButtonCount = 10;
                PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
            }
            else
            {
                rpt_list.DataSource = null;
                rpt_list.DataBind();
                PQTPager1.RecordCount = 0;

                lblTotal.Text = 0.ToString();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGridView();
        }


        protected void PQTPager1_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGridView();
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

            DataSet ds = Get_Data(1, int.MaxValue);
            DataTable table = ds.Tables[0];

            if (table.Rows.Count == 0) return;

            Remove_Column(table, "NUM");
            //Remove_Column(table, "Comment");
           
            GridViewExportUtil.Export("Statistics_Who_Visit.xls", table);
        }

        #endregion

        private int CurrentPage
        {
            get
            {
                if (Session["g_CurrentPage"] != null)
                    return Convert.ToInt32(Session["g_CurrentPage"]);
                return 1;
            }
            set
            {
                Session["g_CurrentPage"] = value;
            }
        }

       
        private void Bind_Year_Month()
        {
            int year = DateTime.Now.Year;
            int month = DateTime.Now.Month;
            DateTime start_date = Convert.ToDateTime(string.Format("{0}-{1:00}-01", year, month));
            txtDateFrom.SelectedDate = start_date;
            txtDateTo.SelectedDate = DateTime.Now;

            //start_date = start_date.AddMonths(-1);
            //DateTime end_date = start_date.AddMonths(2).AddDays(-1);
            //txtDateTo.SelectedDate = end_date;


            Bind_Date_Label();
        }

        private void Bind_Date_Label()
        {
            //int year = Convert.ToInt32(dl_year.SelectedValue);
            //int month = Convert.ToInt32(dl_month.SelectedValue);
            //DateTime start_date = Convert.ToDateTime(string.Format("{0}-{1:00}-01", year, month));
            //lbl_month.Text = start_date.ToString("MMMM yyyy");
            //lbl_ytd.Text = "CTD " + start_date.ToString("MMM yyyy");
        }
    }
}