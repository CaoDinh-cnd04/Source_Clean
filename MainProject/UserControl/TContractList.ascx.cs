using MainProject.BLC;
using PQT.API;
using PQT.Common;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using UserManagement.BLC;
using UserManagement.DAC;

namespace MainProject.UserControl
{
    public partial class TContractList : CommonUserControl
    {
        MainProject_BLC_Common blc = new MainProject_BLC_Common();
        MainProject_BLC_TContract blc_contract = new MainProject_BLC_TContract();
        MainProject_BLC_TContractType blc_contracttype = new MainProject_BLC_TContractType();
        UserMng_BLC_Users blc_user = new UserMng_BLC_Users();
        MainProject_BLC_TArea blc_Area = new MainProject_BLC_TArea();
        MainProject_BLC_TTerritory blc_Terr = new MainProject_BLC_TTerritory();

        UserMng_BLC_ACL_ROLES_USERS blc_role_user = new UserMng_BLC_ACL_ROLES_USERS();
        UserMng_BLC_ACL_ROLES blc_role = new UserMng_BLC_ACL_ROLES();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindContractTypes();
                BindStaff();
                BindArea();
                BindTerr();
                BindGridView();
            }
        }

        private void BindArea()
        {
            dl_area.DataSource = blc_Area.All_Area();
            dl_area.DataTextField = "AreaName";
            dl_area.DataValueField = "AreaID";
            dl_area.DataBind();
            dl_area.Items.Insert(0, new ListItem("Tất cả", "0"));
        }

        private void BindTerr()
        {

            dl_Ter.DataSource = blc_Terr.AllTTerritory();
            dl_Ter.DataTextField = "TerName";
            dl_Ter.DataValueField = "TerID";
            dl_Ter.DataBind();
            dl_Ter.Items.Insert(0, new ListItem("Tất cả", "0"));
        }

        protected void dl_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            int selectedAreaID = Convert.ToInt32(dl_area.SelectedValue);

            dl_Ter.DataSource = blc_Terr.AllTTerritoryByAreaID(selectedAreaID);
            dl_Ter.DataTextField = "TerName";
            dl_Ter.DataValueField = "TerID";
            dl_Ter.DataBind();
            dl_Ter.Items.Insert(0, new ListItem("Tất cả", "0"));


        }

        //private void BindStaff()
        //{
        //    dl_staff.DataSource = blc_user.AllUsers();
        //    dl_staff.DataTextField = "USER_NAME";
        //    dl_staff.DataValueField = "ID";
        //    dl_staff.DataBind();
        //    dl_staff.Items.Insert(0, new ListItem("Tất cả", "0"));
        //}
        private void BindStaff()
        {
            int Roles_All_ID = Convert.ToInt32(Config.GetConfigValue_From_Config("Role_All_ID"));
            Roles_All_ID = 13;
            dl_staff.DataSource = blc_role_user.GetUserListInfo_byRoleID(Roles_All_ID);
            dl_staff.DataTextField = "USER_NAME";
            dl_staff.DataValueField = "ID";
            dl_staff.DataBind();
            dl_staff.Items.Insert(0, new ListItem("Tất cả", "0"));

            bool is_admin = this.IsAdmin;
            if (this.LoginID == "Qui.kieu")
                is_admin = true;

            if (!is_admin)
            {
                dl_staff.SelectedValue = this.UserID.ToString();
                dl_staff.Enabled = false;
            }

        }

        private void BindContractTypes()
        {
            dl_contract_type.DataSource = blc_contracttype.All_ContractType();
            dl_contract_type.DataTextField = "Contract_Type_Name";
            dl_contract_type.DataValueField = "Contract_Type_ID";
            dl_contract_type.DataBind();
            dl_contract_type.Items.Insert(0, new ListItem("Tất cả", "-1"));

        }

        private void BindGridView()
        {
            int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            int contractTypeID = Convert.ToInt32(dl_contract_type.SelectedValue);
            int areaID = Convert.ToInt32(dl_area.SelectedValue);
            int terrID = Convert.ToInt32(dl_Ter.SelectedValue);
            int status = Convert.ToInt32(ddlStatus.SelectedValue);
            int userID = Convert.ToInt32(dl_staff.SelectedValue);
            string searchText = txtKeyword.Text;

            DataSet ds = blc_contract.RowsTContract(this.CurrentPage, this.PageSize, contractTypeID, userID, areaID, terrID, 1, 1, 0, searchText, status);
            if (ds.Tables.Count >= 2)
            {
                gvList.DataSource = ds.Tables[0];
                gvList.DataBind();
                int total = Utilis.TryParseInt(ds.Tables[1].Rows[0][0]);
                lblTotal.Text = total.ToString("N0");
                PQTPager1.RecordCount = total;

                PQTPager1.PageSize = pageSize;
                PQTPager1.PagerButtonCount = 10;
                PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
            }
            else
            {
                gvList.DataSource = null;
                gvList.DataBind();
                PQTPager1.RecordCount = 0;
                lblTotal.Text = "0";
            }

        }

        #region Page Numner
        public int numpage()
        {
            int pageSize = this.PageSize;//Convert.ToInt32(ddlPageSize.SelectedValue);
            int page = this.CurrentPage;


            if (page > 1)
                return ((Convert.ToInt16(page) * pageSize - pageSize) > 0) ? (Convert.ToInt16(page) * pageSize - pageSize) : 0;
            return 0;
        }
        protected int PageSize
        {
            get
            {
                return 20;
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
        #endregion

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGridView();

        }

        protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                int contractID = Convert.ToInt32(e.CommandArgument);
                blc_contract.Delete(contractID, true);

                BindGridView();

            }
        }

        protected void PQTPager1_PageIndexChanged(object sender, PQT.Controls.PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGridView();
        }


        protected string getStatus(object status)
        {
            int stat = Convert.ToInt32(status);
            if (stat == 1)
                return "Mới";
            else if (stat == 2)
                return "Đặt cọc";
            else if (stat == 3)
                return "Thi công";
            else if (stat == 4)
                return "Nghiệm thu";
            else if (stat == 5)
                return "Hủy";

            return "";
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
            int contractTypeID = Convert.ToInt32(dl_contract_type.SelectedValue);
            int areaID = Convert.ToInt32(dl_area.SelectedValue);
            int terrID = Convert.ToInt32(dl_Ter.SelectedValue);
            int status = Convert.ToInt32(ddlStatus.SelectedValue);
            int userID = Convert.ToInt32(dl_staff.SelectedValue);
            string searchText = txtKeyword.Text;

            DataSet ds = blc_contract.RowsTContract(this.CurrentPage, this.PageSize, contractTypeID, userID, areaID, terrID, 1, 1, 0, searchText, status);

            DataTable table = ds.Tables[0];
            if (table.Rows.Count == 0) return;

            //Remove_Column(table, "Staff_ID");
            //Remove_Column(table, "TerID");
            //Remove_Column(table, "AreaID");
            //Remove_Column(table, "Gioi_Tinh");

            //Remove_Column(table, "Nguoi_Dai_Dien");
            //Remove_Column(table, "NDD_Chuc_Vu");
            //Remove_Column(table, "NDD_Phong_Ban");
            //Remove_Column(table, "Address2");
            //Remove_Column(table, "ContactName");
            //Remove_Column(table, "ContactEmail");
            //Remove_Column(table, "ContactPhone");
            //Remove_Column(table, "CustomerTypeID");
            //Remove_Column(table, "Status");
            //Remove_Column(table, "Fax");
            //Remove_Column(table, "Cap_Ngay_Tai");
            //Remove_Column(table, "Reg_ID");
            //Remove_Column(table, "SubTerID");
            //Remove_Column(table, "CustomerSourceID");
            //Remove_Column(table, "BankCode");
            //Remove_Column(table, "Bank");
            //Remove_Column(table, "BankOwner");
            //Remove_Column(table, "CustomerSource");
            //Remove_Column(table, "RegionID");
            //Remove_Column(table, "Modify_ID");
            //Remove_Column(table, "Loai_Hinh_ID");
            //Remove_Column(table, "Linh_Vuc_ID");
            //Remove_Column(table, "Tiem_Nang_ID");
            //Remove_Column(table, "KH_Cong_Ty");
            //Remove_Column(table, "Total_Payment");
            //Remove_Column(table, "Total_Contract");
            //Remove_Column(table, "Chuong_Trinh_Quan_Tam");
            //Remove_Column(table, "CustomerType");
            //Remove_Column(table, "Tiem_Nang");

            //table.Columns["ZuelligCode"].SetOrdinal(0);
            //table.Columns["KimDoCode"].SetOrdinal(1);

            GridViewExportUtil.Export("Contract.xls", table);



        }

        #endregion

    }
}