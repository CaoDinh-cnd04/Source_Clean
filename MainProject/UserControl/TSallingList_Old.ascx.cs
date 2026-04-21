using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.Controls;
using MainProject.BLC;
using MainProject.DAC;
using PhuocMinh.API;
using Telerik.WebControls;
using System.Drawing;
using System.Web.UI.DataVisualization.Charting;
using System.Data;
using System.IO;

namespace MainProject.UserControl
{
    public partial class TSallingList_Old : CommonUserControl
    {
        #region Privare property

        MainProject_BLC_TCustomer blc = new MainProject_BLC_TCustomer();
        MainProject_BLC_TTerritory blc_ter = new MainProject_BLC_TTerritory();
        MainProject_BLC_TSubTerritory blc_sub = new MainProject_BLC_TSubTerritory();
        MainProject_BLC_TSector blc_sector = new MainProject_BLC_TSector();
        MainProject_BLC_TVersion blc_version = new MainProject_BLC_TVersion();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        MainProject_BLC_TArea blc_area = new MainProject_BLC_TArea();
        MainProject_BLC_TSalling blc_Salling = new MainProject_BLC_TSalling();
        int pageSize = 20;
        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["action"] != null && Request.QueryString["SalesID"] != null)
            {
                if (Request.QueryString["action"].Equals("delete"))
                {
                    blc_Salling.Delete(Utility.ValidateParam("SalesID", 0));
                    BindGrid();
                }
            }

            if (Request.QueryString["s"] != null)
            {
                string[] arr = Request.QueryString["s"].ToString().Split('-');

                this.SortOption = arr[0];
                this.SortType = arr[1];
                BindGrid();
            }
            if (!IsPostBack)
            {
               
                Bind_Distributor();
                binddropProduct();
                Bind_Version();
                Bind_Region();
                Bind_Sector();
                Bind_Area();
                Bind_Ter();
                txtDateFrom.SelectedDate = new DateTime(2010, 01, 01);// DateTime.Now.AddDays(-1);
                txtDateTo.SelectedDate = DateTime.Now;
                
                //BindGrid();
            }
            ScriptManager.RegisterStartupScript(this, this.GetType(), "SetFilterReportTypeOnload", "SetFilterReportTypeOnload();", true);
            pageSize = Convert.ToInt32(ddlPageSize.SelectedValue);
        }

        #region Bind_Method
        void binddropProduct()
        {
            dl_product.Items.Clear();

            IList<TProduct> listProduct = null;

            if (dl_product_type.SelectedValue.Equals("-1"))
                listProduct = (new MainProject_BLC_TProduct()).AllTProduct();
            else
                listProduct = (new MainProject_BLC_TProduct()).GetTProduct_byPromote(Convert.ToBoolean(dl_product_type.SelectedValue.Equals("0") ? "False" : "True"));

            var none = new TProduct();
            none.ProductID = 0;
            none.ProductName = "All Pro";
            listProduct.Insert(0, none);

            dl_product.DataSource = listProduct;
            dl_product.DataTextField = "ProductName";
            dl_product.DataValueField = "ProductID";
            dl_product.DataBind();
        }

        private void Bind_Version()
        {
            IList<TVersion> list = blc_version.AllTVersion();

            ddlVersion.DataSource = list;
            ddlVersion.DataTextField = "VersionName";
            ddlVersion.DataValueField = "VersionID";
            ddlVersion.DataBind();
        }

        private void Bind_Region()
        {
            IList<TRegion> region = blc_region.AllParentRegion();
            TRegion region_none = new TRegion();
            region_none.RegionID = 0;
            region_none.RegionName = "ALL Region";
            region.Insert(0, region_none);

            if (region != null)
            {
                dl_Region.DataSource = region;
                dl_Region.DataTextField = "RegionName";
                dl_Region.DataValueField = "RegionID";
                dl_Region.DataBind();
            }
        }

        private void Bind_Area()
        {
            dl_area.Items.Clear();
            IList<TArea> listArea = blc_area.AllTAreaByRegionID(Convert.ToInt32(dl_Region.SelectedValue));
            TArea region_none = new TArea();
            region_none.AreaID = 0;
            region_none.AreaName = "ALL Area";
            listArea.Insert(0, region_none);

            dl_area.DataSource = listArea;
            dl_area.DataTextField = "AreaName";
            dl_area.DataValueField = "AreaID";
            dl_area.DataBind();
        }

        private void Bind_Ter()
        {
            //dl_Ter.Items.Clear();
            IList<TTerritory> terri = blc_ter.AllTTerritoryByListAreaID(1, int.MaxValue, dl_area.SelectedValue);
            TTerritory region_none = new TTerritory();
            region_none.TerID = 0;
            region_none.TerName = "ALL Region";
            terri.Insert(0, region_none);

            dl_Ter.DataSource = terri;
            dl_Ter.DataTextField = "TerName";
            dl_Ter.DataValueField = "TerID";
            dl_Ter.DataBind();
        }

        private void Bind_SubTer()
        {
            dl_subterri.Items.Clear();
            IList<TSubTerritory> subter = blc_sub.AllSubTerritoryByListTerID(1, int.MaxValue, dl_Ter.SelectedValue);
            string ids = "";
            foreach (TSubTerritory ent in subter)
            {
                dl_subterri.Items.Add(new ListItem(ent.SubTerName, ent.SubTerID.ToString()));
                ids += ent.SubTerID + ",";
            }
            ids = ids.TrimEnd(',');

            ListItem allItem = new ListItem();
            allItem.Value = ids;
            allItem.Text = "ALL Sub Ter";
            dl_subterri.Items.Insert(0, allItem);
        }

        public string BindCustomerName(object ID)
        {
            if (ID == System.DBNull.Value)
                return "No name";
            var cus = (new MainProject_BLC_TCustomer()).GetTCustomer_byId(Convert.ToInt32(ID));
            if (cus == null)
                return "Not Found";
            return cus.CustomerName;
        }

        public string BindProductName(object productID)
        {
            if (productID == System.DBNull.Value)
                return "No name";
            if (string.IsNullOrEmpty(productID.ToString()))
                return "No name";
            return (new MainProject_BLC_TTender()).GetProductName_byProductID(Convert.ToInt16(productID));
        }

        public string BingRegion(object ID)
        {
            if (ID == System.DBNull.Value)
                return "No name";
            if (string.IsNullOrEmpty(ID.ToString()))
                return "No name";
            var r = (new MainProject_BLC_TRegion()).GetTRegion_byId(Convert.ToInt32(ID));
            return r != null ? r.RegionName : "No name";
        }

        public string BingDistributor(object ID)
        {
            if (ID == System.DBNull.Value)
                return "No name";
            if (string.IsNullOrEmpty(ID.ToString()))
                return "No name";
            var r = (new MainProject_BLC_TDistributor()).GetTDistributor_byId(Convert.ToInt32(ID));
            return r != null ? r.DistributorName : "No name";
        }

        public string BingArea(object ID)
        {
            if (ID == System.DBNull.Value)
                return "No name";
            if (string.IsNullOrEmpty(ID.ToString()))
                return "No name";
            var r = (new MainProject_BLC_TArea()).GetTArea_byId(Convert.ToInt32(ID));
            return r != null ? r.AreaName : "No name";
        }

        public string BingTer(object ID)
        {
            if (ID == System.DBNull.Value)
                return "No name";
            if (string.IsNullOrEmpty(ID.ToString()))
                return "No name";
            var r = (new MainProject_BLC_TTerritory()).GetTTerritory_byId(Convert.ToInt32(ID));
            return r != null ? r.TerName : "No name";
        }

        public string BingSubTer(object ID)
        {
            if (ID == System.DBNull.Value)
                return "No name";
            if (string.IsNullOrEmpty(ID.ToString()))
                return "No name";
            var r = (new MainProject_BLC_TSubTerritory()).GetTSubTerritory_byId(Convert.ToInt32(ID));
            return r != null ? r.SubTerName : "No name";
        }

        private void Bind_Sector()
        {
            IList<TSector> list = blc_sector.AllTSectorParent_ByRegionID(Convert.ToInt32(dl_Region.SelectedValue));
            TSector ent = new TSector();
            ent.SectorID = 0;
            ent.SectorName = "All Sector";
            list.Insert(0, ent);

            dl_sector.DataSource = list;
            dl_sector.DataTextField = "SectorName";
            dl_sector.DataValueField = "SectorID";
            dl_sector.DataBind();
        }

        private void Bind_Distributor()
        {
            MainProject_BLC_TDistributor blc_distributor = new MainProject_BLC_TDistributor();
            IList<TDistributor> list = blc_distributor.AllTDistributorActive();

            ddlDistributor.DataSource = list;
            ddlDistributor.DataTextField = "DistributorName";
            ddlDistributor.DataValueField = "DistributorID";
            ddlDistributor.DataBind();
        }

        void BindGrid()
        {
            try
            {

                var ds = getData(this.CurrentPage, pageSize);

                if (ds.Tables.Count != 0)
                {

                    string FromYear = txtDateFrom.SelectedDate.ToString("yyyy.MM.dd");
                    string ToYear = txtDateTo.SelectedDate.ToString("yyyy.MM.dd");

                    grid.DataSource = ds;
                    grid.DataBind();
                   
                    int distributorID = Convert.ToInt32(ddlDistributor.SelectedValue);
                    int searchType = Convert.ToInt32(ddlSearchType.SelectedValue);
                    int total = 20;
                    if (rdoReportBy_GEO.Checked)
                        total = blc_Salling.p_TSalling_Report_Custom_Geo_Count(FromYear, ToYear,distributorID,
                                Convert.ToInt32(dl_Region.SelectedValue),
                                Convert.ToInt32(dl_area.SelectedValue),
                                Convert.ToInt32(dl_Ter.SelectedValue),
                                Convert.ToInt32(dl_product_type.SelectedValue),
                                dl_product.SelectedValue, searchType, txtSearchText.Text.Trim());
                    else
                        total = blc_Salling.p_TSalling_Report_Custom_Sector_Count(FromYear, ToYear,distributorID,
                            Convert.ToInt32(dl_Region.SelectedValue),
                            Convert.ToInt32(dl_sector.SelectedValue),
                            Convert.ToInt32(dl_product_type.SelectedValue),
                            dl_product.SelectedValue, Convert.ToInt32(ddlVersion.SelectedValue), searchType, txtSearchText.Text.Trim());

                    PQTPager1.RecordCount = total;
                    lblTotal.Text = total.ToString();
                    PQTPager1.PageSize = pageSize;
                    PQTPager1.PagerButtonCount = 10;
                    PQTPager1.CurrentPageIndex = this.CurrentPage - 1;
                }
                else
                {
                    grid.DataSource = null;
                    grid.DataBind();
                    PQTPager1.RecordCount = 1;
                }

            }
            catch (System.Exception ex)
            {
                PQTPager1.RecordCount = 1;
            }
        }

        protected void Pager_PageIndexChanged(object sender, PageIndexChangedEventArgs e)
        {
            this.CurrentPage = e.NewPageIndex + 1;
            BindGrid();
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

        DataSet getData(int pageIndex, int pageSize)
        {
            DataSet ds = new DataSet();

            #region Get Data

            string FromYear = txtDateFrom.SelectedDate.ToString("yyyy.MM.dd");
            string ToYear = txtDateTo.SelectedDate.ToString("yyyy.MM.dd");
            int distributorID = Convert.ToInt32(ddlDistributor.SelectedValue);
            int searchType = Convert.ToInt32(ddlSearchType.SelectedValue);
            if (rdoReportBy_GEO.Checked)
            {
                ds = blc_Salling.p_TSalling_Report_Custom_Geo(FromYear, ToYear, distributorID,
                     Convert.ToInt32(dl_Region.SelectedValue),
                     Convert.ToInt32(dl_area.SelectedValue),
                     Convert.ToInt32(dl_Ter.SelectedValue),
                     Convert.ToInt32(dl_product_type.SelectedValue),
                     dl_product.SelectedValue, getSelect(), pageIndex, pageSize, searchType, txtSearchText.Text.Trim(),
                     this.SortOption, this.SortType);
            }
            else
            {
                ds = blc_Salling.p_TSalling_Report_Custom_Sector(FromYear, ToYear,distributorID,
                     Convert.ToInt32(dl_Region.SelectedValue),
                     Convert.ToInt32(dl_sector.SelectedValue),
                     Convert.ToInt32(dl_product_type.SelectedValue),
                     dl_product.SelectedValue,
                     Convert.ToInt32(ddlVersion.SelectedValue), getSelect(), this.CurrentPage, pageSize, searchType, txtSearchText.Text.Trim(),
                     this.SortOption, this.SortType);
            }

            #endregion

            //ds = BindName(ds);

            return ds;
        }

        //public int numpage()
        //{
        //    int page = this.CurrentPage;
        //    int pageSize = 20;

        //    if (page > 1)
        //        return ((Convert.ToInt16(page) * pageSize - pageSize) > 0) ? (Convert.ToInt16(page) * pageSize - pageSize) : 0;
        //    return 0;
        //}

        DataSet BindName(DataSet ds)
        {
            if (ds.Tables.Count == 0) return ds;
            if (ds.Tables[0].Rows.Count == 0) return ds;

            foreach (DataRow dr in ds.Tables[0].Rows)
            {
                if (checkColname(dr, "RegionID"))
                    dr["RegionID"] = BingRegion(dr["RegionID"].ToString());
                if (checkColname(dr, "CustomerID"))
                    dr["CustomerID"] = BindCustomerName(dr["CustomerID"]);
                if (checkColname(dr, "ProductID"))
                    dr["ProductID"] = BindProductName(dr["ProductID"]);
                if (checkColname(dr, "AreaID"))
                    dr["AreaID"] = BingArea(dr["AreaID"]);
                if (checkColname(dr, "TerID"))
                    dr["TerID"] = BingTer(dr["TerID"]);
                if (checkColname(dr, "DistributorID"))
                    dr["DistributorID"] = BingDistributor(dr["DistributorID"]);
                if (checkColname(dr, "SubTerID"))
                    dr["SubTerID"] = BingSubTer(dr["SubTerID"]);
            }

            return ds;
        }

        bool checkColname(DataRow dr, string colname)
        {
            try
            {
                string a = dr[colname].ToString();
                return true;
            }
            catch
            {
                return false;
            }
        }

        string getSelect()
        {
            //string str = hdnChk.Value;
            //var arr = str.Split(';');
            //str = "";
            //for (int i = 0; i < arr.Length; i++)
            //{
            //    if (!string.IsNullOrEmpty(arr[i]))
            //    {
            //            str +=  arr[i] + ",";
            //    }
            //}
            //if (str == "") return str;

            //str = str.Substring(0, str.Length - 1);

            return @"*";
        }

        #endregion

        #region Events

        protected void grid_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {

                e.Row.Style["white-space"] = "nowrap";
                int count = e.Row.Cells.Count;
                for (int i = 1; i < count; i++)
                {
                    TableCell cell;
                    cell = e.Row.Cells[i];

                    string text;
                    text = cell.Text;


                    LinkButton btnSortUp = new LinkButton();
                    btnSortUp.ID = string.Format("btnSortUp_{0}", i);

                    LinkButton btnSortDown = new LinkButton();
                    btnSortDown.ID = string.Format("btnSortDown_{0}", i);

                    Label lblName = new Label();
                    lblName.CssClass = "text002";

                    lblName.Text = text;

                    cell.Controls.Add(lblName);
                    cell.Controls.AddAt(1, btnSortUp);
                    cell.Controls.AddAt(2, btnSortDown);

                    btnSortUp.CommandName = "SortItem";
                    btnSortUp.CssClass = "btnSort";
                    btnSortUp.CommandArgument = text + "-ASC";
                    //btnSortUp.ImageUrl = "/images/tipsy-north.gif";
                    btnSortUp.PostBackUrl = "/RenderMain.aspx?muid=Report_CustomTSalling&s=" + text + "-ASC";
                    btnSortUp.Text = "&nbsp;&nbsp;&nbsp;";

                    btnSortDown.CommandName = "SortItem";
                    btnSortDown.CssClass = "btnSort1";
                    btnSortDown.CommandArgument = text + "-DESC";
                    // btnSortDown.ImageUrl = "/images/tipsy-south.gif";
                    btnSortDown.PostBackUrl = "/RenderMain.aspx?muid=Report_CustomTSalling&s=" + text + "-DESC";
                    btnSortDown.Text = "&nbsp;&nbsp;&nbsp;";
                }
                //System.Data.DataRowView drv = (System.Data.DataRowView)e.Row.DataItem;
                //if (e.Row.RowType == DataControlRowType.DataRow)
                //{
                //    if (drv["RegionID"]!=null)
                //    {
                //        drv["RegionID"] = BingRegion(drv["RegionID"].ToString());
                //    }
                //}

            }
            DataRowView drv = e.Row.DataItem as DataRowView;
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                for (int i = 2; i < drv.DataView.Table.Columns.Count; i++)
                {
                    Object ob = drv[i];
                    if (!Convert.IsDBNull(ob))
                    {
                        double iParsedValue = 0;
                        if (double.TryParse(ob.ToString(), out iParsedValue))
                        {
                            TableCell cell = e.Row.Cells[i];
                            cell.Text = String.Format(System.Globalization.CultureInfo.CurrentCulture,
                               "{0:N0}", new object[] { iParsedValue });
                            cell.CssClass = "R";
                        }
                    }
                }

            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            this.CurrentPage = 1;
            SortOption = "S.SalesID";
            SortType = "DESC";
            BindGrid();
        }

        protected void dl_Region_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Sector();
            Bind_Area();
            Bind_Ter();
            Bind_SubTer();
        }

        protected void dl_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Ter();
            Bind_SubTer();
        }

        protected void dl_Ter_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_SubTer();
        }

        protected void txt_ShowAll_Click(object sender, EventArgs e)
        {

        }

        protected void dl_product_type_SelectedIndexChanged(object sender, EventArgs e)
        {
            binddropProduct();
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            DataSet ds = getData(1, int.MaxValue);
            if (ds.Tables.Count == 0) return;

            GridViewExportUtil.Export("Salling.xls", ds.Tables[0]);
        }

        #endregion

        #region properties
        string _sortType = "ASC";
        protected string SortType
        {
            get
            {
                return _sortType;
            }
            set
            {
                _sortType = value;
            }
        }
        string _sortOption = "Customer";
        protected string SortOption
        {
            get
            {
                return _sortOption;
            }
            set
            {
                _sortOption = value;
            }
        }

        #endregion

        protected void grid_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SortItem")
            {
                string[] arr = e.CommandArgument.ToString().Split('-');
                this.SortOption = arr[0];
                this.SortType = arr[1];
                BindGrid();
            }
        }
    }
}