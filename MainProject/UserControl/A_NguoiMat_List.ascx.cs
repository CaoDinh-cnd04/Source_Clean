
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.Controls;
using PQT.API;
using MainProject.BLC;
using System.Data;
using UserManagement.DAC;
using UserManagement.BLC;
using MainProject.DAC;
using PQT.API.File;

namespace MainProject
{
    public partial class A_NguoiMat_List : CommonUserControl
    {
        int pagesize = 100;
        MainProject_BLC_ChuaVanPhuc blc = new MainProject_BLC_ChuaVanPhuc();
        // MainProject_BLC_A_Khoa_Hoc blc_khoahoc = new MainProject_BLC_A_Khoa_Hoc();

        UserMng_BLC_Users user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc_user = new UserMng_BLC_ACL_ROLES_USERS();

        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        MainProject_BLC_TCustomer blc_cus = new MainProject_BLC_TCustomer();
        FileManager fileMng = new FileManager();
        protected void Page_Load(object sender, EventArgs e)
        {
           

            if (!IsPostBack)
            {
                if (this.CustomerLoginID > 0)
                {
                    btn_Create.Visible = true;
                }
                //txtFromDate.SelectedDate = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
                txtToDate.SelectedDate = DateTime.Now;
                Bind_Drop();
                Bind_Drop_List();
                BindGirdView();

            }
        }


        private void Bind_Drop()
        {
            IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguoiMat_Status");
            dl_status.DataSource = list;
            dl_status.DataTextField = "Name";
            dl_status.DataValueField = "Option1";
            dl_status.DataBind();
        }


        private DataSet Get_Data(int page, int pageSize)
        {
            //int nhanvienchamsoc = Utilis.TryParseInt(dl_staff.SelectedValue);
            int status = Utilis.TryParseInt(dl_status.SelectedValue);
            int search_type = Utilis.TryParseInt(dl_search_type.SelectedValue);
            DataSet ds = blc.RowsA_NguoiMat_Search(page, pageSize, txtSearch.Text.Trim(), status, this.UserID, this.CustomerLoginID, search_type, txtFromDate.SelectedDate, txtToDate.SelectedDate);
            return ds;
        }
        private void BindGirdView()
        {
            DataSet ds = Get_Data(this.CurrentPage, pagesize);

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

                if (!this.IsAdmin)
                {
                    if (listUser.Count(z => z.ID == this.UserID) > 0)
                        dl_staff.SelectedValue = this.UserID.ToString();
                    else
                    {
                        dl_staff.Items.Clear();
                    }
                    //td_staff_1.Visible = td_staff_2.Visible = dl_staff.Visible = false;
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

        protected void Pager_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGirdView();
        }

        protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                A_NguoiMat ent = blc.GetA_NguoiMat_byId(Utilis.TryParseLong(e.CommandArgument));
                if (ent != null)
                {
                    if (string.IsNullOrEmpty(ent.Ma_O))
                    {
                        long _FileID = Utilis.TryParseLong(ent.HinhAnh);
                        if (_FileID > 0)
                            fileMng.DeleteCommonFile(_FileID, true);

                        blc.Delete_A_NguoiMat(ent.NguoiMat_ID);
                        MessageBox.Show("Xóa thành công!");
                    }
                    else
                        MessageBox.Show("Không thể xóa người này!");
                }
                else
                    MessageBox.Show("Xóa thất bại!");



                //blc.Delete(Utilis.TryParseInt(e.CommandArgument));
            }
            BindGirdView();

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGirdView();
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            DataSet ds = Get_Data(1, int.MaxValue);
            if (ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0) return;


            //Remove_Column(table, "NUM");
            //Remove_Column(table, "CustomerID");
            //Remove_Column(table, "ParentID");
            //Remove_Column(table, "CustomerTypeID");
            //Remove_Column(table, "RegionID");
            //Remove_Column(table, "AreaID");
            //Remove_Column(table, "TerID");
            //Remove_Column(table, "SubTerID");
            //Remove_Column(table, "STATUS");
            //Remove_Column(table, "ContactName");

            //table.Columns["ZuelligCode"].SetOrdinal(0);
            //table.Columns["KimDoCode"].SetOrdinal(1);

            GridViewExportUtil.Export("HocVien.xls", ds.Tables[0]);
        }


        //protected void dl_customer_type_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    int type = Convert.ToInt32(dl_customer_type.SelectedValue);
        //    if (type == 2)
        //        dl_status.Items[3].Attributes.Add("style", "display:none");
        //}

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


        protected long CustomerLoginID
        {
            get
            {
                return Session["CustomerLoginID"] != null ? Convert.ToInt64(Session["CustomerLoginID"].ToString()) : -1;
            }
        }
    }
}
