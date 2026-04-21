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
using PQT.API.DataDefine;
using System.Data;
using UserManagement.BLC;
using UserManagement.DAC;
using System.IO;


namespace MainProject.UserControl
{
    public partial class Customer : CommonUserControl
    {
        MainProject_BLC_TCustomer blc = new MainProject_BLC_TCustomer();
        MainProject_BLC_TTerritory blc_ter = new MainProject_BLC_TTerritory();
        MainProject_BLC_TSubTerritory blc_sub = new MainProject_BLC_TSubTerritory();
        MainProject_BLC_TArea blc_area = new MainProject_BLC_TArea();
        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        UserMng_BLC_Users blc_user = new UserMng_BLC_Users();
        UserMng_BLC_ACL_ROLES roles = new UserMng_BLC_ACL_ROLES();
        UserMng_BLC_ACL_ROLES_USERS blc_roles_user = new UserMng_BLC_ACL_ROLES_USERS();
        string p_search_key = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string p_search_type = Utility.ValidateParam("p_search_type", "1");
                p_search_key = Utility.ValidateParam("p_search_key", "");

                dl_search_type.SelectedValue = p_search_type;
                txtKeyword.Text = p_search_key;

                //txtFromDate.SelectedDate = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
                txtToDate.SelectedDate = DateTime.Now;

                string quan_tam = Utility.ValidateParam("quan_tam", "");
                if (!string.IsNullOrEmpty(quan_tam))
                {
                    txtKeyword.Text = quan_tam;
                    dl_search_type.SelectedValue = "7";
                }
                ddlPageSize.SelectedIndex = 4;
                //Bind_Area();
                Bind_Drop_List();

                if (!string.IsNullOrEmpty(p_search_key))
                    dl_nhanvienchamsoc.SelectedValue = "-1";

                BindGridView();

            }
        }

        private void BindGridView()
        {
            int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            int area_id = -1; //Utilis.TryParseInt(dl_area.SelectedValue);
            int ter_id = -1; //Utilis.TryParseInt(dl_Ter.SelectedValue);
            int cust_type_id = -1; // Utilis.TryParseInt(dl_customer_type.SelectedValue);
            int source_id = -1;
            int nhan_vien_cham_soc = Utilis.TryParseInt(dl_nhanvienchamsoc.SelectedValue);
            int linhvuc_id = -1; //  Utilis.TryParseInt(dl_lichvuchoatdong.SelectedValue);
            int tinhtrang_id = Utilis.TryParseInt(dl_tinhtrang.SelectedValue);
            int tiem_nang_id = -1;
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            string search_text = txtKeyword.Text.Trim();

            DataSet ds = blc.Rows_Customer(this.CurrentPage, pageSize, source_id, tiem_nang_id, area_id, ter_id, cust_type_id, linhvuc_id, tinhtrang_id, search_type, search_text, nhan_vien_cham_soc, txtFromDate.SelectedDate, txtToDate.SelectedDate);
            if (ds.Tables.Count >= 2)
            {
                gv_Customer.DataSource = ds.Tables[0];
                gv_Customer.DataBind();
                int total = Utilis.TryParseInt(ds.Tables[1].Rows[0][0]);
                PQTPager1.RecordCount = total;

                lblTotal.Text = lblTotal_1.Text = total.ToString();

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

        private void Bind_Drop_List()
        {
            //IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguonKhachHang");
            //dl_source.DataSource = list;
            //dl_source.DataTextField = "Name";
            //dl_source.DataValueField = "BaseID";
            //dl_source.DataBind();
            //dl_source.Items.Insert(0, new ListItem("All", "-1"));


            //ACL_ROLES role = roles.GetRoles_byName("NhanVien");
            ACL_ROLES role = roles.GetRoles_byId(13);//13 IS ID GROUP ALL
            if (roles != null)
            {
                var listUser = blc_roles_user.GetUserListInfo_byRoleID(role.ID);
                dl_nhanvienchamsoc.DataSource = listUser;
                dl_nhanvienchamsoc.DataTextField = "USER_NAME";
                dl_nhanvienchamsoc.DataValueField = "ID";
                dl_nhanvienchamsoc.DataBind();
                dl_nhanvienchamsoc.Items.Insert(0, new ListItem("ALL", "-1"));

                bool is_admin = this.IsAdmin;

                if (!is_admin)
                {
                    if (listUser.Count(z => z.ID == this.UserID) > 0)
                        dl_nhanvienchamsoc.SelectedValue = this.UserID.ToString();
                    else
                    {
                        dl_nhanvienchamsoc.Items.Clear();
                    }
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
            int pageSize = this.PageSize;//Convert.ToInt32(ddlPageSize.SelectedValue);
            int page = this.CurrentPage;


            if (page > 1)
                return ((Convert.ToInt16(page) * pageSize - pageSize) > 0) ? (Convert.ToInt16(page) * pageSize - pageSize) : 0;
            return 0;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            this.CurrentPage = 1;
            BindGridView();
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string[] ids = hdnIDs.Value.TrimEnd('|').Split('|');
            foreach (string item in ids)
            {
                blc.Delete(Utilis.TryParseLong(item), true);
            }
            BindGridView();
        }

        protected string Get_NhanVienChamSoc(object p_sub)
        {
            USER u = blc_user.GetUser_byId(Convert.ToInt32(p_sub));
            return u == null ? "" : u.USER_NAME;
            //TSubTerritory subterritory = blc_sub.GetTSubTerritory_byId(Convert.ToInt32(p_sub));
            //return subterritory != null && subterritory != null ? subterritory.TTerritory.TerName + "&nbsp;-&nbsp;" + subterritory.SubTerName : string.Empty;
        }
        protected string Get_NhatKyHoatDong(object p_sub)
        {
            TCustomer_NhatKyLamViec cus = blc.Nhat_Ky_Lam_Viec_Rows(Convert.ToInt32(p_sub), 1, 1).FirstOrDefault();

            return cus == null ? "" : cus.Noi_Dung_Trao_Doi;

        }
        protected string GetTer_sub_IDName(object p_sub)
        {
            TSubTerritory subterritory = blc_sub.GetTSubTerritory_byId(Convert.ToInt32(p_sub));
            return subterritory != null && subterritory != null ? subterritory.TTerritory.TerName + "&nbsp;-&nbsp;" + subterritory.SubTerName : string.Empty;
        }
        protected string GetArea_region(object AreaID, int p_index)
        {
            TArea ent = blc_area.GetTArea_byId(Convert.ToInt32(AreaID));
            if (p_index == 1)
                return ent != null ? ent.AreaName : "";
            return ent != null ? ent.TRegion.RegionName : "";

        }


        protected void PQTPager1_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGridView();
        }


        private void Bind_Area()
        {
            dl_area.Items.Clear();
            IList<TArea> listArea = blc_area.AllTAreaByRegionID(0);

            string ids_area = "";
            foreach (TArea ent in listArea)
            {
                dl_area.Items.Add(new ListItem(ent.AreaName, ent.AreaID.ToString()));
                ids_area += ent.AreaID + ",";
            }
            ids_area = ids_area.TrimEnd(',');

            ListItem allItem = new ListItem();
            allItem.Value = ids_area;
            allItem.Text = "ALL";
            dl_area.Items.Insert(0, allItem);

        }

        private void Bind_Ter()
        {
            dl_Ter.Items.Clear();
            int area_id = Utilis.TryParseInt(dl_area.SelectedValue);
            IList<TTerritory> terri = blc_ter.AllTTerritoryByAreaID(area_id);
            string ids_ter = "";
            foreach (TTerritory ent in terri)
            {
                dl_Ter.Items.Add(new ListItem(ent.TerName, ent.TerID.ToString()));
                ids_ter += ent.TerID + ",";
            }
            ids_ter = ids_ter.TrimEnd(',');

            ListItem allItem = new ListItem();
            allItem.Value = ids_ter;
            allItem.Text = "ALL";
            dl_Ter.Items.Insert(0, allItem);
        }

        protected void dl_Region_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Area();
            Bind_Ter();
        }

        protected void dl_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Ter();
        }

        protected void gv_Customer_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                long cust_id = Utilis.TryParseLong(e.CommandArgument);
                blc.Delete(cust_id, true);
                BindGridView();
            }
        }

        protected int PageSize
        {
            get
            {
                return Convert.ToInt32(ddlPageSize.SelectedValue);
            }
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
            int pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
            int area_id = Utilis.TryParseInt(dl_area.SelectedValue);
            int ter_id = Utilis.TryParseInt(dl_Ter.SelectedValue);
            int cust_type_id = -1;
            int search_type = Convert.ToInt32(dl_search_type.SelectedValue);
            string search_text = txtKeyword.Text.Trim();
            int source_id = -1;
            int tiem_nang_id = -1;
            int lichvuc_id = -1;
            int tinhtrang_id = Utilis.TryParseInt(dl_tinhtrang.SelectedValue);
            int nhan_vien_cham_soc = Utilis.TryParseInt(dl_nhanvienchamsoc.SelectedValue);

            //pageSize = int.MaxValue;
            DataSet ds = blc.Rows_Customer(this.CurrentPage, pageSize, source_id, tiem_nang_id, area_id, ter_id, cust_type_id, lichvuc_id, tinhtrang_id, search_type, search_text, nhan_vien_cham_soc, txtFromDate.SelectedDate, txtToDate.SelectedDate);
            DataTable table = ds.Tables[0];
            if (table.Rows.Count == 0) return;


            GridViewExportUtil.Export("Customer.xls", table);
        }

        #endregion


    }
}