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
using UserManagement.BLC;
using UserManagement.DAC;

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
        UserMng_BLC_Users user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc = new UserMng_BLC_ACL_ROLES_USERS();

        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Loai_Khach_Hang();
                Bind_Area();
                Bind_Cust_Type();
                Bind_Cust_Source();
                Bind_Loai_Hinh();
                Bind_Linh_Vuc_Hoat_Dong();
                Bind_Chuc_Vu();
                Bind_Nhan_Vien_Cham_Soc();
                Bind_Phong_Ban();
                Bind_Info();
                if(this.CustomerLoginID > 0)
                {
                    txt_Login_UserName.ReadOnly = true;

                }
            }
        }

        private void Bind_Info()
        {
            TCustomer entCust = blc_customer.GetTCustomer_byId(this.CustID);
            if (entCust != null)
            {
                if (!this.IsAdmin)
                {
                    if (Session["View_Of_Order_Sale"] != null && Session["View_Of_Order_Sale"].ToString() != "1" && entCust.Staff_ID != this.UserID)
                    {
                        MessageBox.Show("Không xem được thông tin khách hàng của Sale khác", "/");
                        //Response.Redirect("/");
                    }
                }

                dl_area.SelectedValue = entCust.AreaID.ToString();
                Bind_Ter();
                dl_ter.SelectedValue = entCust.TerID.ToString();
                dl_status.SelectedValue = entCust.Status.ToString();
                dl_loaihinh.SelectedValue = entCust.Loai_Hinh_ID.ToString();
                dl_linhvuchd.SelectedValue = entCust.Linh_Vuc_ID.ToString();

                dl_gender_ndd.SelectedValue = entCust.NDD_Gioi_Tinh.ToString();
                dl_gender_ndd.SelectedValue = entCust.NDD_Gioi_Tinh.ToString();
                dl_Chuc_Vu_NDD.SelectedValue = entCust.NDD_Chuc_Vu.ToString();
                dl_Phong_Ban_NDD.SelectedValue = entCust.NDD_Phong_Ban.ToString();
                dl_customer_type.SelectedValue = entCust.CustomerTypeID.ToString();
                dl_source.SelectedValue = entCust.CustomerSourceID.ToString();
                dl_nhanvienchamsoc.SelectedValue = entCust.Staff_ID.ToString();
                dl_loaikhachhang.SelectedValue = entCust.Tiem_Nang_ID.ToString();


                txt_name.Text = entCust.CustomerName;
                txt_address.Text = entCust.Address1;
                txt_address_2.Text = entCust.Address2;
                txt_NDD.Text = entCust.Nguoi_Dai_Dien;
                txt_tel.Text = entCust.Tel;
                txt_email.Text = entCust.Email;
                txt_phone.Text = entCust.Phone;
                txtTaxCode.Text = entCust.TaxCode;
                txt_quimo.Text = entCust.Qui_Mo;
                txt_nganhnghe.Text = entCust.Nganh_Nghe;
                txt_Cap_Ngay_Tai.Text = entCust.Cap_Ngay_Tai;
                txt_fax.Text = entCust.Fax;
                txt_bank_code.Text = entCust.BankCode;
                txt_bank.Text = entCust.Bank;
                //txt_contact_name.Text = entCust.ContactName;
                //txt_contact_email.Text = entCust.ContactEmail;
                txt_contact_phone.Text = entCust.ContactPhone;
                txt_note.Text = entCust.Note;
                txt_namecode.Text = entCust.CustomerCode;
                txt_chuongtrinhquantam.Text = entCust.Chuong_Trinh_Quan_Tam;

                txt_Login_UserName.Text = entCust.Login_UserName;
                txt_Login_Password.Text = entCust.Login_Password;
            }
            else
            {
                Bind_Ter();
                btnDelete.Visible = false;
            }
        }

        #region Bind Drop List

        private void Bind_Loai_Khach_Hang()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("PhanLoaiKHTiemNang");
            if (list != null)
            {
                dl_loaikhachhang.DataSource = list;
                dl_loaikhachhang.DataTextField = "Name";
                dl_loaikhachhang.DataValueField = "BaseID";
                dl_loaikhachhang.DataBind();
            }
        }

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
            list.Insert(0, new TTerritory() { TerID = 0, TerName = "Chọn phường xã" });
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
            dl_source.Items.Insert(0, new ListItem("Chọn nguồn", "0"));
        }

        private void Bind_Chuc_Vu()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("ChucVu");
            dl_Chuc_Vu_NDD.DataSource = list;
            dl_Chuc_Vu_NDD.DataTextField = "Name";
            dl_Chuc_Vu_NDD.DataValueField = "BaseID";
            dl_Chuc_Vu_NDD.DataBind();
        }
        private void Bind_Phong_Ban()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("PhongBan");
            dl_Phong_Ban_NDD.DataSource = list;
            dl_Phong_Ban_NDD.DataTextField = "Name";
            dl_Phong_Ban_NDD.DataValueField = "BaseID";
            dl_Phong_Ban_NDD.DataBind();
        }
        private void Bind_Loai_Hinh()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("LoaiHinh");
            dl_loaihinh.DataSource = list;
            dl_loaihinh.DataTextField = "Name";
            dl_loaihinh.DataValueField = "BaseID";
            dl_loaihinh.DataBind();
        }
        private void Bind_Linh_Vuc_Hoat_Dong()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("LinhVucHoatDong");
            dl_linhvuchd.DataSource = list;
            dl_linhvuchd.DataTextField = "Name";
            dl_linhvuchd.DataValueField = "BaseID";
            dl_linhvuchd.DataBind();
        }

        private void Bind_Nhan_Vien_Cham_Soc()
        {

            //ACL_ROLES role = roles.GetRoles_byName("NhanVien");
            ACL_ROLES role = roles.GetRoles_byId(13);//13 IS ID GROUP ALL
            if (roles != null)
            {
                dl_nhanvienchamsoc.DataSource = blc.GetUserListInfo_byRoleID(role.ID);
                dl_nhanvienchamsoc.DataTextField = "USER_NAME";
                dl_nhanvienchamsoc.DataValueField = "ID";
                dl_nhanvienchamsoc.DataBind();
                try
                {
                    dl_nhanvienchamsoc.SelectedValue = this.UserID.ToString();
                    //dl_nhanvienchamsoc.Enabled = this.IsAdmin;
                }
                catch (Exception ex)
                { }
            }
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
            entCust.Status = Utilis.TryParseInt(dl_status.SelectedValue);
            entCust.NDD_Gioi_Tinh = Utilis.TryParseInt(dl_gender_ndd.SelectedValue);
            entCust.NDD_Chuc_Vu = Utilis.TryParseInt(dl_Chuc_Vu_NDD.SelectedValue);
            entCust.NDD_Phong_Ban = Utilis.TryParseInt(dl_Phong_Ban_NDD.SelectedValue);
            entCust.CustomerTypeID = Utilis.TryParseInt(dl_customer_type.SelectedValue);
            entCust.CustomerSourceID = Utilis.TryParseInt(dl_source.SelectedValue);
            entCust.CustomerSource = dl_source.SelectedItem.Text;
            entCust.Linh_Vuc_ID = Utilis.TryParseInt(dl_linhvuchd.SelectedValue);
            entCust.Loai_Hinh_ID = Utilis.TryParseInt(dl_loaihinh.SelectedValue);
            entCust.Staff_ID = Utilis.TryParseInt(dl_nhanvienchamsoc.SelectedValue);
            entCust.Tiem_Nang_ID = Utilis.TryParseInt(dl_loaikhachhang.SelectedValue);


            entCust.CustomerCode = txt_namecode.Text;
            entCust.CustomerName = txt_name.Text;
            entCust.Address1 = txt_address.Text;
            entCust.Address2 = txt_address_2.Text;
            entCust.Nguoi_Dai_Dien = txt_NDD.Text;
            entCust.Tel = txt_tel.Text;
            entCust.Email = txt_email.Text;
            entCust.Phone = txt_phone.Text;
            entCust.TaxCode = txtTaxCode.Text;
            entCust.Nganh_Nghe = txt_nganhnghe.Text;
            entCust.Qui_Mo = txt_quimo.Text;
            entCust.Cap_Ngay_Tai = txt_Cap_Ngay_Tai.Text;
            entCust.Fax = txt_fax.Text;
            entCust.BankCode = txt_bank_code.Text;
            entCust.Bank = txt_bank.Text;
            // entCust.ContactName = txt_contact_name.Text;
            // entCust.ContactEmail = txt_contact_email.Text;
            if (hdn_check_username_exists.Value == "1")
                entCust.Login_UserName = txt_Login_UserName.Text;
            entCust.Login_Password = txt_Login_Password.Text;
            entCust.ContactPhone = txt_contact_phone.Text;
            entCust.Note = txt_note.Text;
            entCust.Chuong_Trinh_Quan_Tam = txt_chuongtrinhquantam.Text;

            entCust.Modify_ID = this.UserID;
            entCust.Modify_Date = DateTime.Now;
            //entCust.Staff_ID = this.UserID;
            entCust.Reg_ID = this.UserID;

            blc_customer.Add(entCust);
            Response.Redirect("~/RenderMain.aspx?muid=Customer");

            //int count_exists = blc_customer.Count_Exist(entCust.CustomerName);
            //if (count_exists == 0)
            //{
            //    blc_customer.Add(entCust);
            //    Response.Redirect("~/RenderMain.aspx?muid=Customer");
            //}
            //else
            //    MessageBox.Show("Khách hàng này đã tồn tại");

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            blc_customer.Delete(this.CustID, true);
            Response.Redirect("~/RenderMain.aspx?muid=Customer");
        }

        protected long CustomerLoginID
        {
            get
            {
                return Session["CustomerLoginID"] != null
                    ? Convert.ToInt64(Session["CustomerLoginID"])
                    : 0;
            }
        }

        protected long CustID
        {
            get
            {
                long id = Utility.ValidateParam("ID", 0);
                if(id == 0)
                    id = Session["CustomerLoginID"] != null ? Convert.ToInt64(Session["CustomerLoginID"].ToString()) : 0;
                return id;
            }

        }
    }
}
