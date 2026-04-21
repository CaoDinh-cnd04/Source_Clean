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
    public partial class ChoosePopupHocVien : CommonUserControl
    {
        int pagesize = 100;
        MainProject_BLC_ChuaVanPhuc blc = new MainProject_BLC_ChuaVanPhuc();
       // MainProject_BLC_A_Khoa_Hoc blc_khoahoc = new MainProject_BLC_A_Khoa_Hoc();

        UserMng_BLC_Users user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc_user = new UserMng_BLC_ACL_ROLES_USERS();

        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        MainProject_BLC_TCustomer blc_cus = new MainProject_BLC_TCustomer();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //txtFromDate.SelectedDate = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
                txtToDate.SelectedDate = DateTime.Now;

                Bind_Drop_List();
                Bind_List();

            }
        }


        private void Bind_List()
        {
            int type = Convert.ToInt32(dl_customer_type.SelectedValue);
            int nhanvienchamsoc = Utilis.TryParseInt(dl_staff.SelectedValue);
            int status = Utilis.TryParseInt(dl_status.SelectedValue);
            int search_type = Utilis.TryParseInt(dl_search_type.SelectedValue);
            DataSet ds = null;// blc.RowsA_HocVien_Search(this.CurrentPage, pagesize, txtSearch.Text.Trim(), type, -1, status, nhanvienchamsoc, search_type, txtFromDate.SelectedDate, txtToDate.SelectedDate);
            if (ds.Tables.Count > 0)
            {
                gvList.DataSource = ds.Tables[0];
                gvList.DataBind();

                int total = Convert.ToInt32(ds.Tables[1].Rows[0][0]);

                PQTPager1.RecordCount = total;

                PQTPager1.PageSize = pagesize;
                PQTPager1.PagerButtonCount = 5;

                PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
            }
            else
            {
                gvList.DataSource = null;
                gvList.DataBind();
            }
        }

        private void Bind_Drop_List()
        {
            //ACL_ROLES role = roles.GetRoles_byName("NhanVien");
            ACL_ROLES role = roles.GetRoles_byId(13);//13 IS ID GROUP ALL
            if (roles != null)
            {
                var listUser = blc_user.GetUserListInfo_byRoleID(role.ID);
                dl_staff.DataSource = listUser;
                dl_staff.DataTextField = "USER_NAME";
                dl_staff.DataValueField = "ID";
                dl_staff.DataBind();
                dl_staff.Items.Insert(0, new ListItem("Tất cả", "-1"));

                bool is_admin = this.IsAdmin;
                if (this.LoginID == "Qui.kieu")
                    is_admin = true;

                if (!is_admin)
                {
                    if (listUser.Count(z => z.ID == this.UserID) > 0)
                        dl_staff.SelectedValue = this.UserID.ToString();
                    else
                    {
                        dl_staff.Items.Clear();
                    }
                    td_staff_1.Visible = td_staff_2.Visible = dl_staff.Visible = false;
                }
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

        public int numpage()
        {
            int page = this.CurrentPage;
            int pagesize = 10;

            if (page > 1)
                return ((Convert.ToInt16(page) * pagesize - pagesize) > 0) ? (Convert.ToInt16(page) * pagesize - pagesize) : 0;
            return 0;
        }

        protected void PQTPager1_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            Bind_List();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Bind_List();
        }

        protected void btnChoose_Click(object sender, EventArgs e)
        {
        }

        
        protected void dl_customer_type_SelectedIndexChanged(object sender, EventArgs e)
        {
            int type = Convert.ToInt32(dl_customer_type.SelectedValue);
            if (type == 2)
                dl_status.Items[3].Attributes.Add("style", "display:none");
        }

        protected string GetChucVu(object ChucVuID)
        {
            TBaseCode ent = blc_basecode.GetBaseCode_byId(Convert.ToInt32(ChucVuID));
            return ent != null ? ent.Name : "";
        }
        protected string Get_NguoiTao(object p_sub)
        {
            USER u = user.GetUser_byId(Convert.ToInt32(p_sub));
            return u == null ? "" : u.USER_NAME;
        }
        protected string Get_KhachHang(object p_sub)
        {
            TCustomer C = blc_cus.GetTCustomer_byId(Convert.ToInt64(p_sub));
            return C == null ? "" : C.CustomerName;
        }
    }
}
