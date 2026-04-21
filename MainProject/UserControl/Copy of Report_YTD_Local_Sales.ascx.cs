
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.Controls;
using PhuocMinh.API;
using MainProject.BLC;
using MainProject.DAC;
using System.Data;

namespace MainProject
{
    public partial class Report_YTD_Local_Sales : CommonUserControl
    {
        int product_type = 1;
        MainProject_BLC_TProductGroup blc_pro_group = new MainProject_BLC_TProductGroup();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        MainProject_BLC_TCustomerType blc_cust_type = new MainProject_BLC_TCustomerType();
        MainProject_BLC_TSalling blc_sales = new MainProject_BLC_TSalling();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindGirdView();
            }
        }


        private void BindGirdView()
        {

            DateTime report_date = DateTime.Now;
            string str_ytd_date = string.Format("{0}-10-01", report_date.Month > 9 ? report_date.Year : report_date.Year - 1);
            DateTime ytd_date = Convert.ToDateTime(str_ytd_date);

            ltr_date.Text = report_date.ToString("MMM yy");

            IList<p_TSalling_Report_YTD_Local_Sales> list = blc_sales.p_TSalling_Report_YTD_Local_Sales(ytd_date, report_date, product_type);
            this.Data_Source = list;


            IList<TRegion> list_region = blc_region.AllParentRegion();
            this.List_Region = list_region;



            IList<TCustomerType> list_cust_type = blc_cust_type.AllTCustomerType_With_ListID("13,3,4");
            list_cust_type.Add(new TCustomerType() { CustomerTypeID = 0, CustomerTypeName = "TOTAL" });
            rpt_channel.DataSource = list_cust_type;
            rpt_channel.DataBind();



        }

        protected decimal Get_USD(object p_product_group_id, object p_cust_type_id, object p_region_id)
        {
            int product_group_id = Convert.ToInt32(p_product_group_id);
            string cust_type_id = p_cust_type_id.ToString();
            int region_id = Convert.ToInt32(p_region_id);

            decimal result = 0;
            result = this.Data_Source.Where(z => (z.ProductGroupID == product_group_id || product_group_id == 0)
                               && (cust_type_id.Contains(z.CustomerTypeID.ToString()) || cust_type_id == "0")
                               && (z.RegionID == region_id || region_id == 0)).Sum(z => z.Sales_USD);

            this.Current_USD = result;
            this.Current_Product_Group_ID = product_group_id;

            return result;
        }

        protected decimal Get_Share(object p_product_group_id, object p_cust_type_id, object p_region_id)
        {
            int product_group_id = Convert.ToInt32(p_product_group_id);
            string cust_type_id = p_cust_type_id.ToString();
            int region_id = Convert.ToInt32(p_region_id);

            decimal total_usd = 0;
            total_usd = this.Data_Source.Where(z => (z.ProductGroupID == product_group_id || product_group_id == 0)
                               && (z.RegionID == region_id || region_id == 0)).Sum(z => z.Sales_USD);

            return this.Current_USD / total_usd * 100;
        }

        protected decimal Get_Growth(object p_product_group_id, object p_cust_type_id, object p_region_id)
        {
            int product_group_id = Convert.ToInt32(p_product_group_id);
            string cust_type_id = p_cust_type_id.ToString();
            int region_id = Convert.ToInt32(p_region_id);

            decimal Current_USD_1 = this.Data_Source.Where(z => (z.ProductGroupID == product_group_id || product_group_id == 0)
                                   && (z.RegionID == region_id || region_id == 0)).Sum(z => z.Sales_USD_1);



            return Current_USD_1 != 0 ? (this.Current_USD - Current_USD_1) / Current_USD_1 * 100 : 0;
        }

        private IList<p_TSalling_Report_YTD_Local_Sales> Data_Source
        {
            get;
            set;
        }

        private IList<TRegion> List_Region
        {
            get;
            set;
        }

        private decimal Current_USD
        {
            get;
            set;
        }

        protected int Current_Product_Group_ID
        {
            get;
            set;
        }

        protected string Current_Cust_Type_ID
        {
            get;
            set;
        }

        protected string Current_Cust_Type_Name
        {
            get;
            set;
        }

        protected void rpt_channel_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            TCustomerType entCurrent = (TCustomerType)e.Item.DataItem;
            this.Current_Cust_Type_ID = entCurrent.CustomerTypeID == 13 ? "1,8" : entCurrent.CustomerTypeID.ToString();
            this.Current_Cust_Type_Name = entCurrent.CustomerTypeName;

            Repeater rpt_product_group = e.Item.FindControl("rpt_product_group") as Repeater;
            if (rpt_product_group != null)
            {
                DataTable dt = blc_pro_group.GetTProductGroup_By_Promo(product_type);
                DataRow dr = dt.NewRow();
                dr["ProductGroupID"] = 0;
                dr["ProductGroupName"] = "Promoted Total";
                dt.Rows.Add(dr);

                rpt_product_group.DataSource = dt;
                rpt_product_group.DataBind();
            }

            Repeater rpt_region_h1 = e.Item.FindControl("rpt_region_h1") as Repeater;
            Repeater rpt_region_h2 = e.Item.FindControl("rpt_region_h2") as Repeater;
            if (rpt_region_h2 != null && rpt_region_h1 != null)
            {
                rpt_region_h1.DataSource = this.List_Region;
                rpt_region_h1.DataBind();

                rpt_region_h2.DataSource = this.List_Region;
                rpt_region_h2.DataBind();
            }
        }

        protected void rpt_product_group_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            Repeater rpt_region = e.Item.FindControl("rpt_region") as Repeater;
            if (rpt_region != null)
            {
                rpt_region.DataSource = this.List_Region;
                rpt_region.DataBind();
            }
        }


    }
}
