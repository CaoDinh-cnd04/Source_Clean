using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.BLC;
using MainProject.DAC;
using PhuocMinh.API;
using System.Data;

namespace MainProject.UserControl
{
    public partial class CustomerType : CommonUserControl
    {
        SERVIER_BLC_CustomerType BLC = new SERVIER_BLC_CustomerType();
        MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
        MainProject_BLC_TCustomerType blc_type = new MainProject_BLC_TCustomerType();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["action"] != null && Request.QueryString["ID"] != null)
            {
                if (Request.QueryString["action"].Equals("delete"))
                {
                    int CustomerType_ID = Convert.ToInt32(Request.QueryString["ID"]);
                    TCustomer CustomerEnt = blc_customer.CheckCustomerType(CustomerType_ID);
                    if (CustomerEnt != null)
                    {
                        MessageBox.Show("This item have child item, can not delete!", true);
                    }
                    else
                    {
                        BLC.Delete(Utility.ValidateParam("ID", 0));
                        BindGridView();
                    }
                }
            }

            if (!IsPostBack)
            {
                this.SortOption = 1;
                this.SortType = 1;
                BindGridView();
            }
        }

        private void BindGridView()
        {
            gv_customertype.DataSource = blc_type.RowsTCustomerType(this.SortOption, this.SortType);
            gv_customertype.DataBind();
        }

        protected string GetCustypeName(object p_id)
        {
            if (DBNull.Value == p_id)
                return String.Empty;

            TCustomerType ent = BLC.GetCustomerType_Id(Convert.ToInt32(p_id));
            return ent != null ? ent.CustomerTypeName : String.Empty;

        }

        protected void gv_customertype_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SortItem")
            {
                LinkButton linkSort = e.CommandSource as LinkButton;
                this.ActiveColumn = linkSort.ID;
                this.ActiveCss = linkSort.CssClass != "Active_Down" ? "Active_Down" : "Active_Up";
                string[] arr = e.CommandArgument.ToString().Split('-');
                this.SortOption = Convert.ToInt32(arr[0]);
                this.SortType = this.ActiveCss == "Active_Down" ? 1 : 2;
                BindGridView();
            }
        }


        protected void gv_customertype_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if(e.Row.RowType == DataControlRowType.Header)
            {
                LinkButton linkSort = e.Row.FindControl(this.ActiveColumn) as LinkButton;
                if(linkSort!=null)
                {
                    linkSort.CssClass = this.ActiveCss;
                }
            }
        }


        #region Property

        protected string ActiveColumn
        {
            get
            {
                if (ViewState["g_ActiveColumn"] != null)
                    return Convert.ToString(ViewState["g_ActiveColumn"]);
                return "";
            }
            set
            {
                ViewState["g_ActiveColumn"] = value;
            }
        }

        protected string ActiveCss
        {
            get
            {
                if (ViewState["g_ActiveCss"] != null)
                    return Convert.ToString(ViewState["g_ActiveCss"]);
                return "";
            }
            set
            {
                ViewState["g_ActiveCss"] = value;
            }
        }



        protected int SortType
        {
            get
            {
                if (ViewState["g_SortType"] != null)
                    return Convert.ToInt32(ViewState["g_SortType"]);
                return 1;
            }
            set
            {
                ViewState["g_SortType"] = value;
            }
        }

        protected int SortOption
        {
            get
            {
                if (ViewState["g_SortOption"] != null)
                    return Convert.ToInt32(ViewState["g_SortOption"]);
                return 1;
            }
            set
            {
                ViewState["g_SortOption"] = value;
            }
        }

        #endregion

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

        DataTable BindDatatable(DataTable dt)
        {
            if (dt.Rows.Count == 0) return dt;
            foreach(DataRow dr in dt.Rows)
            {
                if (dr["ParentID"] != null)
                    dr["ParentID"] = GetCustypeName(dr["ParentID"]).ToString();
            }
            return dt;
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            IList<TCustomerType> list = blc_type.RowsTCustomerType(this.SortOption, this.SortType);

            if (list.Count() == 0) return;

            DataTable table = Utilis.LINQToDataTable_No_Add_Type_Column(list);

            if (table.Rows.Count == 0) return;

            EventColumn(table, "CustomerTypeID");
            //EventColumn(table, "ParentID");
            EventColumn(table, "TCustomers");
            EventColumn(table, "EntityState");
            EventColumn(table, "EntityKey");
            EventColumn(table, "Code");

            table.Columns["ZuelligCode"].SetOrdinal(0);
            table.Columns["KimDoCode"].SetOrdinal(1);
            table.Columns["ServierCode"].SetOrdinal(2);

            table = BindDatatable(table);

            EventColumn(table, "ParentID", "ParentName");

            GridViewExportUtil.Export("Customer_Type.xls", table);
        }

        #endregion
    }
}