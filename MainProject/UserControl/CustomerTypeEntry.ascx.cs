using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.BLC;
using MainProject.DAC;
using PhuocMinh.API;

namespace MainProject.UserControl
{
    public partial class CustomerTypeEntry : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["action"] != null)
                {
                    if (Request.QueryString["action"].Equals("addnew"))
                    {
                        fv_customer.ChangeMode(FormViewMode.Insert);
                    }
                }
            }
        }

        protected void fv_customer_ItemDeleted(object sender, FormViewDeletedEventArgs e)
        {
            if (e.AffectedRows != 0)
            {
                Response.Redirect("/RenderMain.aspx?muid=CustomerType");
            }
        }

        protected void fv_customer_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            Response.Redirect("/RenderMain.aspx?muid=CustomerType");
        }

        protected void ODS_CustomerType_Deleting(object sender, ObjectDataSourceMethodEventArgs e)
        {
            MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
            int CustomerType_ID = Convert.ToInt32(e.InputParameters["CustomerTypeID"]);
            TCustomer customerent = blc_customer.CheckCustomerType(CustomerType_ID);
            if (customerent != null)
            {
                MessageBox.Show("This item have product, can not delete!", true);
                e.Cancel = true;
            }
        }

        protected void fv_customer_DataBound(object sender, EventArgs e)
        {
            DropDownList ddlParenttCusType = fv_customer.FindControl("ddlParenttCusType") as DropDownList;
            MainProject_BLC_TCustomerType blc_cusType = new MainProject_BLC_TCustomerType();
            if(ddlParenttCusType!=null)
            {
                IList<TCustomerType> list = blc_cusType.AllTCustomerType();
                list.Insert(0, new TCustomerType() { CustomerTypeID = 0, CustomerTypeName = "ALL" });
                ddlParenttCusType.DataSource = list;
                ddlParenttCusType.DataTextField = "CustomerTypeName";
                ddlParenttCusType.DataValueField = "CustomerTypeID";
                ddlParenttCusType.DataBind();

                TCustomerType entCusType = blc_cusType.GetTCustomerType_byId(Convert.ToInt32(Utility.ValidateParam("ID",0)));
                ddlParenttCusType.SelectedValue = entCusType != null ? entCusType.ParentID.ToString() : "0";

            }
        }

        protected void ODS_CustomerType_Updating(object sender, ObjectDataSourceMethodEventArgs e)
        {
            DropDownList ddlParenttCusType = fv_customer.FindControl("ddlParenttCusType") as DropDownList;
            if (ddlParenttCusType != null)
            {
                e.InputParameters["ParentID"] = ddlParenttCusType.SelectedValue;
            }
        }
    }
}