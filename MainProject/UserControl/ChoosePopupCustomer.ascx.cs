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
using PQT.Controls;
using UserManagement.DAC;

namespace MainProject.UserControl
{
    public partial class ChoosePopupCustomer : CommonUserControl
    {
        #region private var

        MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
        MainProject_BLC_TTerritory blc_territory = new MainProject_BLC_TTerritory();
        MainProject_BLC_TSubTerritory blc_subter = new MainProject_BLC_TSubTerritory();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        MainProject_BLC_TArea blc_Area = new MainProject_BLC_TArea();
        MainProject_BLC_TTerritory blc_Terr = new MainProject_BLC_TTerritory();
        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        //MainProject_BLC_CableLine blc_cable = new MainProject_BLC_CableLine();
        //MainProject_BLC_CableIncident blc_cableincident = new MainProject_BLC_CableIncident();

        UserMng_BLC_Users blc_user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc_roles_user = new UserMng_BLC_ACL_ROLES_USERS();

        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtToDate.SelectedDate = DateTime.Now;

               
                ddlPageSize.SelectedIndex = 4;
                Bind_Cust_Type();
                Bind_Area();
                Bind_Ter();
                Bind_Drop_List();
                BindGridView();
            }
        }
     
        private void Bind_Ter()
        {
            dl_Ter.DataSource = blc_Terr.AllTTerritoryByAreaID(Convert.ToInt32(dl_area.SelectedValue));
            dl_Ter.DataTextField = "TerName";
            dl_Ter.DataValueField = "TerID";
            dl_Ter.DataBind();
            dl_Ter.Items.Insert(0, new ListItem("Tất cả", "0"));
        }

        private void Bind_Area()
        {
            dl_area.DataSource = blc_Area.All_Area();
            dl_area.DataTextField = "AreaName";
            dl_area.DataValueField = "AreaID";
            dl_area.DataBind();
            dl_area.Items.Insert(0, new ListItem("Tất cả", "0"));
        }
        private void Bind_Drop_List()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguonKhachHang");
            dl_source.DataSource = list;
            dl_source.DataTextField = "Name";
            dl_source.DataValueField = "BaseID";
            dl_source.DataBind();
            dl_source.Items.Insert(0, new ListItem("All", "-1"));

            list = blc_basecode.All_BaseCode_By_Group_Keyword("PhanLoaiKHTiemNang");
            dl_tiem_nang.DataSource = list;
            dl_tiem_nang.DataTextField = "Name";
            dl_tiem_nang.DataValueField = "BaseID";
            dl_tiem_nang.DataBind();
            dl_tiem_nang.Items.Insert(0, new ListItem("All", "-1"));

            list = blc_basecode.All_BaseCode_By_Group_Keyword("LinhVucHoatDong");
            dl_lichvuchoatdong.DataSource = list;
            dl_lichvuchoatdong.DataTextField = "Name";
            dl_lichvuchoatdong.DataValueField = "BaseID";
            dl_lichvuchoatdong.DataBind();
            dl_lichvuchoatdong.Items.Insert(0, new ListItem("All", "-1"));

            //ACL_ROLES role = roles.GetRoles_byName("NhanVien");
            ACL_ROLES role = roles.GetRoles_byId(13);//13 IS ID GROUP ALL
            if (roles != null)
            {
                dl_nhanvienchamsoc.DataSource = blc_roles_user.GetUserListInfo_byRoleID(role.ID);
                dl_nhanvienchamsoc.DataTextField = "USER_NAME";
                dl_nhanvienchamsoc.DataValueField = "ID";
                dl_nhanvienchamsoc.DataBind();
                dl_nhanvienchamsoc.Items.Insert(0, new ListItem("ALL", "-1"));

                bool is_admin = this.IsAdmin;
                if (this.LoginID == "Qui.kieu")
                    is_admin = true;

                if (!is_admin)
                {
                    dl_nhanvienchamsoc.SelectedValue = this.UserID.ToString();
                    dl_nhanvienchamsoc.Enabled = false;
                }
            }
        }

        private void Bind_Cust_Type()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("LoaiKhachHang");
            list.Insert(0, new TBaseCode() { Name = "ALL", BaseID = -1 });
            dl_customer_type.DataSource = list;
            dl_customer_type.DataTextField = "Name";
            dl_customer_type.DataValueField = "BaseID";
            dl_customer_type.DataBind();
        }


        private void BindGridView()
        {
            int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            int area_id = Utilis.TryParseInt(dl_area.SelectedValue);
            int ter_id = Utilis.TryParseInt(dl_Ter.SelectedValue);
            int cust_type_id = Utilis.TryParseInt(dl_customer_type.SelectedValue);
            int source_id = Utilis.TryParseInt(dl_source.SelectedValue);
            int nhan_vien_cham_soc = Utilis.TryParseInt(dl_nhanvienchamsoc.SelectedValue);
            int linhvuc_id = Utilis.TryParseInt(dl_lichvuchoatdong.SelectedValue);
            int tinhtrang_id = Utilis.TryParseInt(dl_tinhtrang.SelectedValue);
            int tiem_nang_id = Utilis.TryParseInt(dl_tiem_nang.SelectedValue);
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            string search_text = txtKeyword.Text.Trim();

            DataSet ds = blc_customer.Rows_Customer(this.CurrentPage, pageSize, source_id, tiem_nang_id, area_id, ter_id, cust_type_id, linhvuc_id, tinhtrang_id, search_type, search_text, nhan_vien_cham_soc, txtFromDate.SelectedDate, txtToDate.SelectedDate);
            if (ds.Tables.Count >= 2)
            {
                gv_Customer.DataSource = ds.Tables[0];
                gv_Customer.DataBind();
                int total = Utilis.TryParseInt(ds.Tables[1].Rows[0][0]);
                PQTPager1.RecordCount = total;

                lblTotal.Text = lblTotal_1.Text = total.ToString();
                lblTotal_1.Text = lblTotal_1.Text = total.ToString();

                PQTPager1.PageSize = pageSize;
                PQTPager1.PagerButtonCount = 10;
                PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
            }
            else
            {
                gv_Customer.DataSource = null;
                gv_Customer.DataBind();
                PQTPager1.RecordCount = 0;
                lblTotal.Text = lblTotal_1.Text = "0";
            }
        }
        protected string Get_NhanVienChamSoc(object p_sub)
        {
            UserMng_BLC_Users blc_user = new UserMng_BLC_Users();
            USER u = blc_user.GetUser_byId(Convert.ToInt32(p_sub));
            return u == null ? "" : u.USER_NAME;
           
        }
        protected void btnChoose_Click(object sender, EventArgs e)
        {

        }

        protected void dl_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Ter();
        }

        protected void gv_Customer_RowCommand(object sender, GridViewCommandEventArgs e)
        {

        }

        protected void gv_Customer_RowDataBound(object sender, GridViewRowEventArgs e)
        {

        }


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
                return Convert.ToInt32(ddlPageSize.SelectedValue);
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


        protected string GetCustomerTypeName(object obj)
        {
            return "";
        }

        protected string GetArea_region(object AreaID, int p_index)
        {
            TArea ent = blc_Area.GetTArea_byId(Convert.ToInt32(AreaID));
            if (p_index == 1)
                return ent != null ? ent.AreaName : "";
            return ent != null ? ent.TRegion.RegionName : "";

        }
        protected string GetTerName(object obj)
        {
            TTerritory TTer = blc_Terr.GetTTerritory_byId(Convert.ToInt32(obj));
            return TTer != null ? TTer.TerName + "&nbsp;-&nbsp;" : "";
        }

        protected void PQTPager1_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            //BindGridView();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGridView();
        }
    }
}
