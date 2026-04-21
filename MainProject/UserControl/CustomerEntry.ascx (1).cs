using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.BLC;
using MainProject.DAC;
using Telerik.WebControls;
using PQT.API;
using System.Collections;
using System.Data;

namespace MainProject.UserControl
{
    public partial class CustomerEntry : CommonUserControl
    {
        #region private var

        MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
        MainProject_BLC_TTerritory blc_territory = new MainProject_BLC_TTerritory();
        MainProject_BLC_TSubTerritory blc_subter = new MainProject_BLC_TSubTerritory();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        MainProject_BLC_TArea blc_Area = new MainProject_BLC_TArea();
        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();


        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Area();
                Bind_Cust_Type();
                Bind_Cust_Source();
                Bind_Chuc_Vu();
                Bind_Info();
            }
        }

        private void Bind_Info()
        {
            TCustomer entCust = blc_customer.GetTCustomer_byId(this.CustID);
            if (entCust != null)
            {
                dl_area.SelectedValue = entCust.AreaID.ToString();
                Bind_Ter();
                dl_ter.SelectedValue = entCust.TerID.ToString();

                dl_gender_ndd.SelectedValue = entCust.NDD_Gioi_Tinh.ToString();
                dl_gender_ndd.SelectedValue = entCust.NDD_Gioi_Tinh.ToString();
                dl_Chuc_Vu_NDD.SelectedValue = entCust.NDD_Chuc_Vu.ToString();
                dl_customer_type.SelectedValue = entCust.CustomerTypeID.ToString();
                dl_source.SelectedValue = entCust.CustomerSourceID.ToString();


                txt_name.Text = entCust.CustomerName;
                txt_address.Text = entCust.Address1;
                txt_NDD.Text = entCust.Nguoi_Dai_Dien;
                txt_tel.Text = entCust.Tel;
                txt_email.Text = entCust.Email;
                txt_phone.Text = entCust.Phone;
                txtTaxCode.Text = entCust.TaxCode;
                txt_ngay_cap.Text = entCust.Cap_Ngay_Tai;
                txt_bank_code.Text = entCust.BankCode;
                txt_bank.Text = entCust.Bank;
                txt_contact_name.Text = entCust.ContactName;
                txt_contact_email.Text = entCust.ContactEmail;
                txt_contact_phone.Text = entCust.ContactPhone;
                txt_note.Text = entCust.Note;
            }
            else
            {
                Bind_Ter();
                btnDelete.Visible = false;
            }
        }

        #region Bind Drop List
        private void Bind_Area()
        {
            IList<TArea> list = blc_Area.AllTAreaByRegionID(0);
            list.Insert(0, new TArea() { AreaID = 0, AreaName = "Chọn khu vực" });
            dl_area.DataSource = list;
            dl_area.DataTextField = "AreaName";
            dl_area.DataValueField = "AreaID";
            dl_area.DataBind();
        }

        private void Bind_Ter()
        {
            int area_id = Convert.ToInt32(dl_area.SelectedValue);
            IList<TTerritory> list = blc_territory.AllTTerritoryByAreaID(area_id);
            list.Insert(0, new TTerritory() { TerID = 0, TerName = "Chọn quận huyện" });
            dl_ter.DataSource = list;
            dl_ter.DataTextField = "TerName";
            dl_ter.DataValueField = "TerID";
            dl_ter.DataBind();
        }

        private void Bind_Cust_Type()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("LoaiKhachHang");
            dl_customer_type.DataSource = list;
            dl_customer_type.DataTextField = "Name";
            dl_customer_type.DataValueField = "BaseID";
            dl_customer_type.DataBind();
        }

        private void Bind_Cust_Source()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguonKhachHang");
            dl_source.DataSource = list;
            dl_source.DataTextField = "Name";
            dl_source.DataValueField = "BaseID";
            dl_source.DataBind();
        }

        private void Bind_Chuc_Vu()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("ChucVu");
            dl_Chuc_Vu_NDD.DataSource = list;
            dl_Chuc_Vu_NDD.DataTextField = "Name";
            dl_Chuc_Vu_NDD.DataValueField = "BaseID";
            dl_Chuc_Vu_NDD.DataBind();
        }

        #endregion

        protected void dl_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Ter();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            TCustomer entCust = blc_customer.GetTCustomer_byId(this.CustID);
            if (entCust == null)
            {
                entCust = new TCustomer();
                entCust.Reg_ID = this.UserID;
                entCust.RegDate = DateTime.Now;
            }
            else
                entCust.CustomerID = this.CustID;

            entCust.Status = 1;
            entCust.RegionID = 1;
            entCust.AreaID = Utilis.TryParseInt(dl_area.SelectedValue);
            entCust.TerID = Utilis.TryParseInt(dl_ter.SelectedValue);

            entCust.NDD_Gioi_Tinh = Utilis.TryParseInt(dl_gender_ndd.SelectedValue);
            entCust.NDD_Chuc_Vu = Utilis.TryParseInt(dl_Chuc_Vu_NDD.SelectedValue);
            entCust.CustomerTypeID = Utilis.TryParseInt(dl_customer_type.SelectedValue);
            entCust.CustomerSourceID = Utilis.TryParseInt(dl_source.SelectedValue);
            entCust.CustomerSource = dl_source.SelectedItem.Text;


            entCust.CustomerCode = "XVNET_C";
            entCust.CustomerName = txt_name.Text;
            entCust.Address1 = txt_address.Text;
            entCust.Nguoi_Dai_Dien = txt_NDD.Text;
            entCust.Tel = txt_tel.Text;
            entCust.Email = txt_email.Text;
            entCust.Phone = txt_phone.Text;
            entCust.TaxCode = txtTaxCode.Text;
            entCust.Cap_Ngay_Tai = txt_ngay_cap.Text;
            entCust.BankCode = txt_bank_code.Text;
            entCust.Bank = txt_bank.Text;
            entCust.ContactName = txt_contact_name.Text;
            entCust.ContactEmail = txt_contact_email.Text;
            entCust.ContactPhone = txt_contact_phone.Text;
            entCust.Note = txt_note.Text;

            entCust.Modify_ID = this.UserID;
            entCust.Modify_Date = DateTime.Now;
            entCust.Staff_ID = this.UserID;

            blc_customer.Add(entCust);

            Response.Redirect("~/RenderMain.aspx?muid=Customer");
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            blc_customer.Delete(this.CustID, true);
            Response.Redirect("~/RenderMain.aspx?muid=Customer");
        }

        protected long CustID
        {
            get
            {
                return Utility.ValidateParam("ID", 0);
            }
        }
    }
}
