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
using PQT.API.File;
using PQT.API.DataDefine.Sys;
using PQT.Common;
using System.Net.Mail;
using UserManagement.DAC;

namespace MainProject.UserControl
{
    public partial class TContractEntry : CommonUserControl
    {
        #region private var

        MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
        MainProject_BLC_TTerritory blc_territory = new MainProject_BLC_TTerritory();
        MainProject_BLC_TSubTerritory blc_subter = new MainProject_BLC_TSubTerritory();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        MainProject_BLC_TArea blc_Area = new MainProject_BLC_TArea();
        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        MainProject_BLC_TContract blc_contract = new MainProject_BLC_TContract();
        MainProject_BLC_TContractType blc_contracttype = new MainProject_BLC_TContractType();

        UserMng_BLC_Users blc_user = new UserMng_BLC_Users();

        UserMng_BLC_ACL_ROLES_USERS blc_role_user = new UserMng_BLC_ACL_ROLES_USERS();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();

        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_ContractType();
                Bind_Nhan_Vien_Cham_Soc();
                Bind_Info();

            }
        }

        private void Bind_ContractType()
        {
            dl_ContractType.DataSource = blc_contracttype.All_ContractType();
            dl_ContractType.DataValueField = "Contract_Type_ID";
            dl_ContractType.DataTextField = "Contract_Type_Name";
            dl_ContractType.DataBind();
        }


        private void Bind_Info()
        {

            MainProject.DAC.TContract contract = blc_contract.GetTContract_byId(this.CustID);
            if (contract != null)
            {
                hdnCusID.Value = contract.CustomerID.ToString() ?? "0";
                dl_ContractType.SelectedValue = contract.ContactTypeID.ToString() ?? "0";

                TCustomer cust = blc_customer.GetTCustomer_byId(contract.CustomerID ?? 0);
                if (cust != null)
                {
                    lblCustomer.Text = cust.CustomerName;
                }

                txtContractCode.Text = contract.ContractCode;
                txtSignDate.SelectedDate = contract.SignDate ?? Convert.ToDateTime("1911/01/01");
                txtBeginDate.SelectedDate = contract.BeginDate ?? Convert.ToDateTime("1911/01/01");
                txtEndDate.SelectedDate = contract.EndDate ?? Convert.ToDateTime("1911/01/01");
                ddlStatus.SelectedValue = contract.Status.ToString();
                dl_status_payment.SelectedValue = contract.Option_4;
                chkHasVAT.Checked = contract.VAT == 1;
                txtNote.Text = contract.Note;
                txtValueBefTax.Text = string.Format("{0:N0}", contract.ValueBefTax);
                if (contract.Days.HasValue)
                    txt_days.Text = contract.Days.Value.ToString("N1");
                txt_PaymentPersen.Text = contract.PaymentPersen;

                dl_nhanvienchamsoc.SelectedValue = contract.UserID.ToString();


                this.CurrentContractStatus = contract.Status ?? 0;

            }
            else
            {
                txtSignDate.SelectedDate = DateTime.Now;
                txtBeginDate.SelectedDate = DateTime.Now;
                txtEndDate.SelectedDate = DateTime.Now;
                txtValueBefTax.Text = "0";

            }
        }


        private void Bind_Nhan_Vien_Cham_Soc()
        {

            //ACL_ROLES role = roles.GetRoles_byName("NhanVien");
            ACL_ROLES role = roles.GetRoles_byId(13);//13 IS ID GROUP ALL
            if (roles != null)
            {
                dl_nhanvienchamsoc.DataSource = blc_role_user.GetUserListInfo_byRoleID(role.ID);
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



        protected void btnUpdate_Click(object sender, EventArgs e)
        {

        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
        }

        private void BindUserSelected()
        {

        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            TContract contract = blc_contract.GetTContract_byId(this.CustID);
            bool isNewContract = false;
            if (contract == null)
            {

                contract = new TContract();
                contract.Renew_Date = System.DateTime.Now;
                contract.Create_Date = System.DateTime.Now;
                contract.Create_By = this.UserID;

                isNewContract = true;
            }


            contract.CustomerID = Helper.TryParseInt(hdnCusID.Value, 0);
            contract.ContractCode = txtContractCode.Text;
            contract.SignDate = txtSignDate.SelectedDate;
            contract.BeginDate = txtBeginDate.SelectedDate;
            contract.EndDate = txtEndDate.SelectedDate;

            if(!string.IsNullOrEmpty(txt_days.Text))
                contract.Days = Helper.TryParseDecimal(txt_days.Text, 0);
            contract.PaymentPersen = txt_PaymentPersen.Text;


            contract.Value1 = 0;
            contract.Value2 = 0;
            contract.Value3 = 0;
            contract.ValueBefTax = Convert.ToDecimal(Helper.TryParseFloat(txtValueBefTax.Text, 0));
            contract.Value4 = 0;
            contract.Option_1 = "";

            contract.Option_4 = dl_status_payment.SelectedValue;
            contract.Status = Convert.ToInt32(ddlStatus.SelectedValue);
            contract.VAT = chkHasVAT.Checked ? 1 : 0;
            contract.Note = txtNote.Text;
            contract.UserID = Convert.ToInt32(dl_nhanvienchamsoc.SelectedValue);
            contract.ContactTypeID = Convert.ToInt32(dl_ContractType.SelectedValue);
            contract.Modify_ID = this.UserID;
            contract.Modify_Date = System.DateTime.Now;

            blc_contract.Add(contract);

            Response.Redirect("~/RenderMain.aspx?muid=TContractList");

        }

        private int CurrentContractStatus
        {

            get
            {
                if (ViewState["CurrentContractStatus"] != null)
                    return Convert.ToInt32(ViewState["CurrentContractStatus"]);
                return 0;
            }
            set
            {
                ViewState["CurrentContractStatus"] = value;
            }
        }

        protected int CustID
        {
            get
            {
                return Utility.ValidateParam("ContractID", 0);
            }
        }

    }
}
