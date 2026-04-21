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
using PQT.API.File;
using PQT.API.DataDefine.Sys;
using PQT.Common;

namespace MainProject.UserControl
{
    public partial class TContractTypeList : CommonUserControl
    {
        MainProject_BLC_TContractType blc_contracttype = new MainProject_BLC_TContractType();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGridView();
            }
        }
        private void BindGridView()
        {
            //int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            //int area_id = Utilis.TryParseInt(dl_area.SelectedValue);
            //int ter_id = Utilis.TryParseInt(dl_Ter.SelectedValue);
            //int cust_type_id = Utilis.TryParseInt(dl_customer_type.SelectedValue);
            //int source_id = Utilis.TryParseInt(dl_source.SelectedValue);
            //int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            //string search_text = txtKeyword.Text.Trim();

            //DataSet ds = blc.Rows_Customer(this.CurrentPage, pageSize, source_id, area_id, ter_id, cust_type_id, search_type, search_text);
            List<TContractType> list = blc_contracttype.All_ContractType().ToList();
            if (list.Count > 0)
            {
                gv_Customer.DataSource = list;
                gv_Customer.DataBind();

            }
            else
            {
                gv_Customer.DataSource = null;
                gv_Customer.DataBind();
            }
        }

        private void Bind_Cust_Source()
        {
            //IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguonKhachHang");
            //dl_source.DataSource = list;
            //dl_source.DataTextField = "Name";
            //dl_source.DataValueField = "BaseID";
            //dl_source.DataBind();
            //dl_source.Items.Insert(0, new ListItem("All", "-1"));
        }

        private void Bind_Cust_Type()
        {
            //IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("LoaiKhachHang");
            //list.Insert(0, new TBaseCode() { Name = "ALL", BaseID = -1 });
            //dl_customer_type.DataSource = list;
            //dl_customer_type.DataTextField = "Name";
            //dl_customer_type.DataValueField = "BaseID";
            //dl_customer_type.DataBind();
        }



        protected void gv_Customer_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                int id = Utilis.TryParseInt(e.CommandArgument);
                blc_contracttype.Delete(id);
                BindGridView();
            }
        }

    }
}