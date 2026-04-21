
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
using MainProject.DAC;

namespace MainProject
{
    public partial class TRegionList : CommonUserControl
    {
        int pagesize = 10;
        MainProject_BLC_TRegion blc = new MainProject_BLC_TRegion();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindGirdView();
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

        private void BindGirdView()
        {
            gvList.DataSource = blc.SearchRegion(txtSearch.Text);
            gvList.DataBind();
            
            //int total = blc.GetTotalRecord(txtSearch.Text);

            //PQTPager1.RecordCount = total;

            //PQTPager1.PageSize = pagesize;
            //PQTPager1.PagerButtonCount = 5;

            //PQTPager1.CurrentPageIndex = this.CurrentPage - 1;

        }

        //public int numpage()
        //{
        //    int page = this.CurrentPage;
        //    int pagesize = 10;

        //    if (page > 1)
        //        return ((Convert.ToInt16(page) * pagesize - pagesize) > 0) ? (Convert.ToInt16(page) * pagesize - pagesize) : 0;
        //    return 0;
        //}

        //protected void Pager_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        //{
        //    this.CurrentPage = e.NewPageIndex + 1;
        //    BindGirdView();
        //} 
        
         protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGirdView();
        }

         protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
         {
             if(e.CommandName=="DeleteItem")
             {
                 blc.Delete(Convert.ToInt32(e.CommandArgument));
                 BindGirdView();
             }
         }

         #region Export Data

         private void EventColumn(DataTable dt, string ColumnName)
         {
             if (dt.Columns.Contains(ColumnName))
                 dt.Columns.Remove(ColumnName);
         }

         private void EventColumn(DataTable dt, string ColumnName, string NewNameColumn)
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
             IList<p_TRegion_Search_Rows> list = blc.SearchRegion(txtSearch.Text);

             if (list.Count() == 0) return;

             DataTable table = Utilis.LINQToDataTable_No_Add_Type_Column(list);
             if (table.Rows.Count == 0) return;

             //EventColumn(table, "RegionID");
             EventColumn(table, "ParentID");
             EventColumn(table, "Status");
             EventColumn(table, "FMID");
             EventColumn(table, "SortOrder");
          
             EventColumn(table, "OldEmployeeID", "FMID");
             EventColumn(table, "EmployeeName", "Field Sales Manager");
             GridViewExportUtil.Export("Region.xls", table);
         }

         #endregion

    }
}
