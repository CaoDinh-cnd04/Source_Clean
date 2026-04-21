using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.BLC;
using MainProject.DAC;
using Telerik.WebControls;
using PhuocMinh.API;
using System.Collections;

namespace MainProject.UserControl
{
    public partial class CustomerEntry_With_Param_Old : CommonUserControl
    {
        #region private var

        MainProject_BLC_TMapCustomer blc_mapCus = new MainProject_BLC_TMapCustomer();
        MainProject_BLC_TDistributor blc_dis = new MainProject_BLC_TDistributor();
        MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
        SERVIER_BLC_CustomerType blc_CustomerType = new SERVIER_BLC_CustomerType();
        MainProject_BLC_TTerritory blc_territory = new MainProject_BLC_TTerritory();
        MainProject_BLC_TLocalGroup blc_LocalGroup = new MainProject_BLC_TLocalGroup();
        MainProject_BLC_TBrick blc_Brick = new MainProject_BLC_TBrick();
        MainProject_BLC_TSector blc_sector = new MainProject_BLC_TSector();
        MainProject_BLC_TSubTerritory blc_subter = new MainProject_BLC_TSubTerritory();
        MainProject_BLC_TRegion blc_region = new MainProject_BLC_TRegion();
        MainProject_BLC_TArea blc_Area = new MainProject_BLC_TArea();
        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "GetValue", "GetValue();", true);
            }
            fv_customer.ChangeMode(FormViewMode.Insert);
            BindDistributorCode();
        }

        private void BindDistributorCode()
        {
            Repeater rptDistributor = fv_customer.FindControl("rptDistributor_insert") as Repeater;
            if (rptDistributor != null)
            {
                IList<TDistributor> listDis = blc_dis.AllTDistributorActive();
                rptDistributor.DataSource = listDis;
                rptDistributor.DataBind();
            }
        }

        private void BindDistributorCode_edit()
        {
            HiddenField hdnDisCusID_edit = fv_customer.FindControl("hdnDisCusID_edit") as HiddenField;
            Repeater rptDistributor = fv_customer.FindControl("rptDistributor_edit") as Repeater;

            if (rptDistributor != null)
            {
                long custs = Convert.ToInt64(hdnDisCusID_edit.Value);
                IList<TMapCustomer> list = blc_mapCus.GetTMapCustomer_bycustId(custs);
                rptDistributor.DataSource = list;
                rptDistributor.DataBind();
            }
        }

        protected string nameDis(object disID)
        {
            TDistributor ent = blc_dis.GetTDistributor_byId(Convert.ToInt32(disID));
            return ent != null ? ent.DistributorName : "";
        }

        #region DropDownList
        private DropDownList findcontrol_DropList(string findcontrol)
        {
            return fv_customer.FindControl(findcontrol) as DropDownList;
        }
        private void DropList(string findcontrol, string textfield, string valuefield, object list)
        {
            DropDownList dl = findcontrol_DropList(findcontrol);
            if (dl != null)
            {
                dl.DataSource = list;
                dl.DataTextField = textfield;
                dl.DataValueField = valuefield;
                dl.DataBind();
            }

        }

        private void BindDropAndSelect(string findcontrol, string textfield, string valuefield, object list, string selectedValue)
        {
            DropDownList dl = findcontrol_DropList(findcontrol);
            if (dl != null)
            {
                dl.DataSource = list;
                dl.DataTextField = textfield;
                dl.DataValueField = valuefield;
                dl.DataBind();
                if (!string.IsNullOrEmpty(selectedValue))
                    dl.SelectedValue = selectedValue;
            }

        }

        /*private void BindDropList()
        {
            DropDownList dl_insert_localgroupname = fv_customer.FindControl("dl_insert_localgroupname") as DropDownList;
            MainProject_BLC_TLocalGroup blc_local = new MainProject_BLC_TLocalGroup();
            IList<TLocalGroup> list_local = blc_local.AllTLocalGroup();
            //TLocalGroup local_none = new TLocalGroup();
            //customer_none.CustomerID = 0;
            //local_none.LocalGroupName = "None";
            //list_local.Insert(0, local_none);
            if (dl_insert_localgroupname != null)
            {
                dl_insert_localgroupname.DataSource = list_local;
                dl_insert_localgroupname.DataTextField = "LocalGroupName";
                dl_insert_localgroupname.DataValueField = "LocalGroupID";
                dl_insert_localgroupname.DataBind();
            }

            DropDownList dl_insert_Discountname = fv_customer.FindControl("dl_insert_Discountname") as DropDownList;
            dl_insert_Discountname.Items.Add(new ListItem() { Text = "5%", Value = "5" });
            dl_insert_Discountname.Items.Add(new ListItem() { Text = "10%", Value = "10" });
            dl_insert_Discountname.Items.Add(new ListItem() { Text = "15%", Value = "15" });

            //RadDatePicker txtDateFrom = fv_customer.FindControl("txtDateFrom") as RadDatePicker;
            //txtDateFrom.SelectedDate = DateTime.Now;

            //RadDatePicker txtDateTo = fv_customer.FindControl("txtDateTo") as RadDatePicker;
            //txtDateTo.SelectedDate = DateTime.Now;
        }*/
        #endregion

        #region Get method

        protected string GetCustomerTypeName(object p_customerTypeID)
        {

            TCustomerType ent = blc_CustomerType.GetCustomerType_Id(Convert.ToInt32(p_customerTypeID));
            return ent != null ? ent.CustomerTypeName : string.Empty;
        }

        protected string GetParentIDName(object p_ParentID)
        {
            string paren = p_ParentID.ToString();
            if (paren.Equals("0") || string.IsNullOrEmpty(paren.ToString()))
            {
                return "None";
            }
            else
            {
                TCustomer ent = blc_customer.GetTCustomer_byId(Convert.ToInt64(p_ParentID));
                return ent != null ? ent.CustomerName : string.Empty;
            }
        }

        protected string GetLocalGroupIDName(object p_LocalGroupID)
        {

            TLocalGroup ent = blc_LocalGroup.GetTLocalGroup_byId(Convert.ToInt32(p_LocalGroupID));
            return ent != null ? ent.LocalGroupName : string.Empty;
        }

        protected string GetBrickIDName(object p_BrickID)
        {
            TBrick ent = blc_Brick.GetTBrick_byId(Convert.ToInt32(p_BrickID));
            return ent != null ? ent.BrickName : string.Empty;
        }

        protected string GetSTATUSName(object p_STATUS)
        {
            string status = p_STATUS.ToString();
            if (status.Equals("0"))
                return MainProject_BLC_Constant.STATUS_ACTIVE;
            else
                if (status.Equals("1"))
                    return MainProject_BLC_Constant.STATUS_INACTIVE;
                else
                    if (status.Equals("2"))
                        return MainProject_BLC_Constant.STATUS_INVALID;
            return MainProject_BLC_Constant.STATUS_DELETE;
        }

        protected string GetSectorIDName(object p_SectorID)
        {

            TSector ent = blc_sector.GetTSector_byId(Convert.ToInt32(p_SectorID));
            return ent != null ? ent.SectorName : string.Empty;
        }

        protected string GetTer_sub_IDName(object p_Territory, object p_sub)
        {
            TTerritory terrytory = blc_territory.GetTTerritory_byId(Convert.ToInt32(p_Territory));
            TSubTerritory subterritory = blc_subter.GetTSubTerritory_byId(Convert.ToInt32(p_sub));
            return terrytory != null && subterritory != null ? terrytory.TerName + "<br/>" + subterritory.SubTerName : string.Empty;
        }

        protected string GetArea_region(object TerritoryID)
        {
            string area = "";
            MainProject_BLC_TArea blc_area = new MainProject_BLC_TArea();
            MainProject_BLC_TRegion blc_reiogn = new MainProject_BLC_TRegion();
            var ter = blc_territory.GetTTerritory_byId(Convert.ToInt32(TerritoryID));
            int area_ID = Convert.ToInt32(ter != null ? ter.AreaID : 0);
            if (area_ID == 0)
            {
                return "No name";
            }
            int region_ID = Convert.ToInt32(blc_area.GetTArea_byId(Convert.ToInt32(area_ID)).RegionID);
            if (area_ID != 0 && region_ID != 0)
            {
                TRegion region_name = blc_region.GetTRegion_byId(region_ID);
                TArea area_name = blc_area.GetTArea_byId(area_ID);

                return area_name != null ? region_name.RegionName + "<br/>" + area_name.AreaName : string.Empty;
            }

            return area;

        }

        #endregion

        #region BindDropInsert

        void Bind_customertype()
        {
            IList<TCustomerType> list = blc_CustomerType.AllCustomerType();
            DropList("dl_insert_custometType", "CustomerTypeName", "CustomerTypeID", list);
            //if (Request.QueryString["ID"] != null)
            //{
            //    findcontrol_DropList("dl_insert_custometType").SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt32(Request.QueryString["ID"])).CustomerTypeID.ToString();
            //}
        }
        //void Bind_parentID()
        //{
        //    IList<TCustomer> list = blc_customer.AllTCustomer();
        //    TCustomer customer_none = new TCustomer();
        //    customer_none.CustomerID = 0;
        //    customer_none.CustomerName = "None";
        //    list.Insert(0, customer_none);
        //    DropList("dl_insert_parentname", "CustomerName", "CustomerID", list);

        //}
        void Bind_SectorID()
        {
            IList<TSector> list = blc_sector.AllTSector();
            DropList("dl_insert_sectorname", "SectorName", "SectorID", list);
        }
        //void Bind_BrickID()
        //{
        //    IList<TBrick> list = blc_Brick.AllTBrick();
        //    DropList("dl_insert_brickname", "BrickName", "BrickID", list);
        //    //if (Request.QueryString["ID"] != null)
        //    //{
        //    //    findcontrol_DropList("dl_insert_brickname").SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt32(Request.QueryString["ID"])).BrickID.ToString();
        //    //}
        //}
        //void Bind_TerrID()
        //{
        //    IList<TTerritory> list = blc_territory.AllTTerritory();
        //    DropList("dl_insert_territoryname", "TerName", "TerID", list);
        //    //if (Request.QueryString["ID"] != null)
        //    //{
        //    //    findcontrol_DropList("dl_insert_territoryname").SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt32(Request.QueryString["ID"])).TerID.ToString();
        //    //}
        //}
        //void Bind_SubterID()
        //{
        //    IList<TSubTerritory> list = blc_subter.AllTSubTerritory();
        //    DropList("dl_insert_subterritoryname", "SubTerName", "SubTerID", list);
        //    //if (Request.QueryString["ID"] != null)
        //    //{
        //    //    findcontrol_DropList("dl_insert_subterritoryname").SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt32(Request.QueryString["ID"])).SubTerID.ToString();
        //    //}
        //}
        void Bind_LocalGroupID()
        {
            IList<TLocalGroup> list = blc_LocalGroup.AllTLocalGroup();
            DropList("dl_insert_localgroupname", "LocalGroupName", "LocalGroupID", list);
            //if (Request.QueryString["ID"] != null)
            //{
            //    findcontrol_DropList("dl_insert_localgroupname").SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt32(Request.QueryString["ID"])).LocalGroupID.ToString();
            //}
        }
        void DropList_Discountname()
        {
            DropDownList dl_insert_Discountname = fv_customer.FindControl("dl_insert_Discountname") as DropDownList;
            dl_insert_Discountname.Items.Add(new ListItem() { Text = "5%", Value = "5" });
            dl_insert_Discountname.Items.Add(new ListItem() { Text = "10%", Value = "10" });
            dl_insert_Discountname.Items.Add(new ListItem() { Text = "15%", Value = "15" });

            if (Request.QueryString["ID"] != null)
            {
                dl_insert_Discountname.SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt64(Request.QueryString["ID"])).DiscountLevel.ToString();
            }

        }
        private void Bind_InsertArea(string p_type)
        {
            DropDownList dropRegion = findcontrol_DropList("dl_" + p_type + "_region");
            if (dropRegion != null)
            {
                IList<TArea> list = blc_Area.AllTAreaByRegionID_With_ALL(Convert.ToInt32(dropRegion.SelectedValue));
                DropList("dl_" + p_type + "_area", "AreaName", "AreaID", list);
            }
        }

        private void Bind_InsertTer(string p_type)
        {
            DropDownList dropParent = findcontrol_DropList("dl_" + p_type + "_area");
            if (dropParent != null)
            {
                IList<TTerritory> list = blc_territory.AllTTerritoryByAreaID(Convert.ToInt32(dropParent.SelectedValue));
                DropList("dl_" + p_type + "_ter", "TerName", "TerID", list);
            }
        }

        private void Bind_InsertSubTer(string p_type)
        {
            DropDownList dropParent = findcontrol_DropList("dl_" + p_type + "_ter");
            if (dropParent != null)
            {
                IList<TSubTerritory> list = blc_subter.AllTSubTerritoryByTerID(Convert.ToInt32(dropParent.SelectedValue));
                DropList("dl_" + p_type + "_subter", "SubTerName", "SubTerID", list);
            }
        }

        #endregion

        #region BindEdit
        void DL_Status()
        {
            DropDownList dl_Edit_Status = fv_customer.FindControl("dl_Edit_Status") as DropDownList;
            dl_Edit_Status.Items.Add(new ListItem() { Text = MainProject_BLC_Constant.STATUS_ACTIVE, Value = "1" });
            dl_Edit_Status.Items.Add(new ListItem() { Text = MainProject_BLC_Constant.STATUS_INACTIVE, Value = "0" });
            dl_Edit_Status.Items.Add(new ListItem() { Text = MainProject_BLC_Constant.STATUS_INVALID, Value = "2" });
            dl_Edit_Status.Items.Add(new ListItem() { Text = MainProject_BLC_Constant.STATUS_DELETE, Value = "3" });

            if (Request.QueryString["ID"] != null)
            {
                dl_Edit_Status.SelectedValue = blc_customer.GetTCustomer_byId(Convert.ToInt64(Request.QueryString["ID"])).STATUS.ToString();
            }

        }
        void Bind_EditCustomertype()
        {
            IList<TCustomerType> list = blc_CustomerType.AllCustomerType();
            TCustomer entCus = blc_customer.GetTCustomer_byId(Utility.ValidateParam("ID", 0));
            if (entCus != null)
            {
                string selectedValue = entCus.CustomerTypeID.ToString();
                BindDropAndSelect("dl_Edit_custometType", "CustomerTypeName", "CustomerTypeID", list, selectedValue);
            }
        }


        void Bind_EditSectort()
        {
            IList<TSector> list = blc_sector.AllTSector();
            TCustomer entCus = blc_customer.GetTCustomer_byId(Utility.ValidateParam("ID", 0));
            if (entCus != null)
            {
                string selectValue = entCus.SectorID.ToString();
                BindDropAndSelect("dl_Edit_sectorname", "SectorName", "SectorID", list, selectValue);
            }
        }
        void Bind_EditBrick()
        {
            IList<TBrick> list = blc_Brick.AllTBrick();
            TCustomer entCus = blc_customer.GetTCustomer_byId(Utility.ValidateParam("ID", 0));
            if (entCus != null)
            {
                string selectValue = entCus.BrickID.ToString();
                BindDropAndSelect("dl_Edit_brickname", "BrickName", "BrickID", list, selectValue);
            }
        }
        void Bind_EditLocalGroup()
        {
            IList<TLocalGroup> list = blc_LocalGroup.AllTLocalGroup();
            TCustomer entCus = blc_customer.GetTCustomer_byId(Utility.ValidateParam("ID", 0));
            if (entCus != null)
            {
                string selectValue = entCus.LocalGroupID.ToString();
                BindDropAndSelect("dl_Edit_localgroupname", "LocalGroupName", "LocalGroupID", list, selectValue);
            }
        }

        private void Bind_EditRegion()
        {
            string SelectValue = "";
            if (Request.QueryString["ID"] != null)
            {
                long ID = Convert.ToInt64(Request.QueryString["ID"]);
                TCustomer ent = blc_customer.GetTCustomer_byId(ID);
                if (ent != null)
                {
                    if (ent.RegionID != null)
                    {
                        SelectValue = ent.RegionID.ToString();
                    }
                }

            }
            IList<TRegion> list = blc_region.AllParentRegion();
            BindDropAndSelect("dl_Edit_region", "RegionName", "RegionID", list, SelectValue);
        }
        private void Bind_EditArea()
        {
            DropDownList dropParent = findcontrol_DropList("dl_Edit_region");
            if (dropParent != null)
            {
                if (Request.QueryString["ID"] != null)
                {
                    long ID = Convert.ToInt64(Request.QueryString["ID"]);
                    TCustomer ent = blc_customer.GetTCustomer_byId(ID);
                    if (ent != null && dropParent.SelectedIndex != -1)
                    {
                        IList<TArea> list = blc_Area.AllTAreaByRegionID(Convert.ToInt32(dropParent.SelectedValue));
                        if (ent.AreaID != null)
                        {
                            string SelectValue = ent.AreaID.ToString();
                            BindDropAndSelect("dl_Edit_area", "AreaName", "AreaID", list, SelectValue);
                        }
                    }
                }
            }
        }

        private void Bind_EditTer()
        {
            DropDownList dropParent = findcontrol_DropList("dl_Edit_area");
            if (dropParent != null)
            {
                if (Request.QueryString["ID"] != null && dropParent.SelectedIndex != -1)
                {
                    long ID = Convert.ToInt64(Request.QueryString["ID"]);
                    int TerID = Convert.ToInt32(blc_customer.GetTCustomer_byId(ID).TerID);
                    IList<TTerritory> list = blc_territory.AllTTerritoryByAreaID(Convert.ToInt32(dropParent.SelectedValue));
                    TTerritory entCus = blc_territory.GetTTerritory_byId(TerID);
                    if (entCus != null)
                    {
                        string selectValue = entCus.TerID.ToString();
                        BindDropAndSelect("dl_Edit_ter", "TerName", "TerID", list, selectValue);
                    }
                }
            }
        }

        private void Bind_EditSubTer()
        {
            DropDownList dropParent = findcontrol_DropList("dl_Edit_ter");
            if (dropParent != null)
            {
                if (Request.QueryString["ID"] != null && dropParent.SelectedIndex != -1)
                {
                    long ID = Convert.ToInt64(Request.QueryString["ID"]);

                    int subterrID = Convert.ToInt32(blc_customer.GetTCustomer_byId(ID).SubTerID);
                    IList<TSubTerritory> list = blc_subter.AllTSubTerritoryByTerID(Convert.ToInt32(dropParent.SelectedValue));
                    TSubTerritory entCus = blc_subter.GetTSubTerritory_byId(subterrID);
                    if (entCus != null)
                    {
                        string selectValue = entCus.SubTerID.ToString();
                        BindDropAndSelect("dl_Edit_subter", "SubTerName", "SubTerID", list, selectValue);
                    }
                }
            }
        }

        #endregion

        #region Events

        protected void btnRefreshCus_Click(object sender, EventArgs e)
        {
            var customer = ((new MainProject_BLC_TCustomer()).GetTCustomer_byId(Convert.ToInt32(hdnCusID.Value)));
            Label lblCustomerName = fv_customer.FindControl("lblCustomerName") as Label;

            if (lblCustomerName != null)
            {
                lblCustomerName.Text = customer != null ? customer.CustomerName : string.Empty;
                lblCustomerName.Style["color"] = "Blue";
            }
        }
        protected void btnSelectBrick_Reload_Click(object sender, EventArgs e)
        {
            var Brick = ((new MainProject_BLC_TBrick()).GetTBrick_byId(Convert.ToInt32(hdnBrickID.Value)));
            Label lb_BrickInsert = fv_customer.FindControl("lb_BrickInsert") as Label;

            if (lb_BrickInsert != null)
            {
                lb_BrickInsert.Text = Brick != null ? Brick.BrickName : string.Empty;
                lb_BrickInsert.Style["color"] = "Blue";
            }
        }
        #region FormView events

        protected void fv_customer_ItemDeleted(object sender, FormViewDeletedEventArgs e)
        {
            Response.Redirect("/RenderMain.aspx?muid=Customer");
        }

        protected void fv_customer_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            TextBox txtCustomerName = fv_customer.FindControl("CustomerNameTextBox") as TextBox;
            string url = "/Renderpopup.aspx?muid=Tender_ChooseCustomer&C=" + txtCustomerName != null ? txtCustomerName.Text : "";
            if (Request.QueryString["p"] != null)
                url = "/Renderpopup.aspx?muid=" + Request.QueryString["p"].ToString();
            else
                url = "/Renderpopup.aspx?muid=Tender_ChooseCustomer";
            Response.Redirect(url);
        }

        protected void fv_customer_DataBound(object sender, EventArgs e)
        {
            if (fv_customer.CurrentMode == FormViewMode.Insert)
            {
                Bind_InsertArea("insert");
                Bind_InsertTer("insert");
                Bind_InsertSubTer("insert");

                Bind_customertype();
                //Bind_parentID();
                Bind_SectorID();
                //Bind_BrickID();
                //Bind_TerrID();
                DropList_Discountname();
                Bind_LocalGroupID();
                //Bind_SubterID();

            }
            else
                if (fv_customer.CurrentMode == FormViewMode.Edit)
                {
                    Bind_EditLocalGroup();
                    DropList_Discountname();
                    Bind_EditCustomertype();
                    Bind_EditSectort();
                    Bind_EditBrick();
                    DL_Status();

                    Bind_EditRegion();
                    Bind_EditArea();
                    Bind_EditTer();
                    Bind_EditSubTer();
                    BindDistributorCode_edit();
                }
            BindCodeServier();
            BindCustChannel();
            BindDistributorCode();
        }

        #endregion

        #region Object DataSource Events

        protected void ODS_Customer_Inserting(object sender, ObjectDataSourceMethodEventArgs e)
        {
            RadDatePicker txtDateFrom = fv_customer.FindControl("txtDateFrom") as RadDatePicker;
            RadDatePicker txtDateTo = fv_customer.FindControl("txtDateTo") as RadDatePicker;
            DropDownList ddlCusChannel = fv_customer.FindControl("ddlCusChannel") as DropDownList;

            e.InputParameters["CustOfAgent"] = ddlCusChannel.SelectedValue;
            e.InputParameters["CustomerTypeID"] = findcontrol_DropList("dl_insert_custometType").SelectedValue;
            e.InputParameters["ParentID"] = Convert.ToInt32(hdnCusID.Value);
            e.InputParameters["SectorID"] = "0";
            e.InputParameters["BrickID"] = Convert.ToInt32(hdnBrickID.Value);
            e.InputParameters["RegionID"] = findcontrol_DropList("dl_insert_region").SelectedValue;
            e.InputParameters["AreaID"] = findcontrol_DropList("dl_insert_area").SelectedValue;
            e.InputParameters["TerID"] = findcontrol_DropList("dl_insert_ter").SelectedValue;
            e.InputParameters["SubTerID"] = findcontrol_DropList("dl_insert_subter").SelectedValue;
            e.InputParameters["LocalGroupID"] = findcontrol_DropList("dl_insert_localgroupname").SelectedValue;
            e.InputParameters["DiscountLevel"] = findcontrol_DropList("dl_insert_Discountname").SelectedValue;
            e.InputParameters["BeginDate"] = txtDateFrom.SelectedDate;
            e.InputParameters["EndDate"] = Convert.ToDateTime("01-01-2099");

        }



        protected void ODS_Customer_Updating(object sender, ObjectDataSourceMethodEventArgs e)
        {
            RadDatePicker txtDateFrom = fv_customer.FindControl("txtDateFrom") as RadDatePicker;
            RadDatePicker txtDateTo = fv_customer.FindControl("txtDateTo") as RadDatePicker;
            DropDownList ddlCusChannel = fv_customer.FindControl("ddlCusChannel") as DropDownList;

            e.InputParameters["CustOfAgent"] = ddlCusChannel.SelectedValue;
            e.InputParameters["CustomerTypeID"] = findcontrol_DropList("dl_Edit_custometType").SelectedValue;
            e.InputParameters["ParentID"] = hdnCusID.Value;
            e.InputParameters["SectorID"] = "0";
            e.InputParameters["BrickID"] = hdnBrickID.Value; ;
            e.InputParameters["RegionID"] = findcontrol_DropList("dl_Edit_region").SelectedValue;
            e.InputParameters["AreaID"] = findcontrol_DropList("dl_Edit_area").SelectedValue;
            e.InputParameters["TerID"] = findcontrol_DropList("dl_Edit_ter").SelectedValue;
            e.InputParameters["SubTerID"] = findcontrol_DropList("dl_Edit_subter").SelectedValue;
            e.InputParameters["LocalGroupID"] = findcontrol_DropList("dl_Edit_localgroupname").SelectedValue;
            e.InputParameters["DiscountLevel"] = findcontrol_DropList("dl_insert_Discountname").SelectedValue;
            e.InputParameters["BeginDate"] = txtDateFrom.SelectedDate;
            e.InputParameters["EndDate"] = Convert.ToDateTime("01-01-2099");
            e.InputParameters["STATUS"] = findcontrol_DropList("dl_Edit_Status").SelectedValue;

        }

        #endregion

        #region Drop list change index event

        protected void dl_insert_region_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_InsertArea("insert");
            Bind_InsertTer("insert");
            Bind_InsertSubTer("insert");
        }

        protected void dl_insert_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_InsertTer("insert");
            Bind_InsertSubTer("insert");
        }

        protected void dl_insert_ter_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_InsertSubTer("insert");
        }

        protected void dl_Edit_region_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_InsertArea("Edit");
            Bind_InsertTer("Edit");
            Bind_InsertSubTer("Edit");
        }

        protected void dl_Edit_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_InsertTer("Edit");
            Bind_InsertSubTer("Edit");
        }

        protected void dl_Edit_ter_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_InsertSubTer("Edit");
        }

        #endregion

        private void DistributorID_insert()
        {
            long cusID = blc_customer.Get_TopID_TCustomer();
            Repeater rptDistributor = fv_customer.FindControl("rptDistributor_insert") as Repeater;

            TMapCustomer entMap = new TMapCustomer();
            TDistributor entdis = new TDistributor();
            TextBox CustomerNameTextBox = fv_customer.FindControl("CustomerNameTextBox") as TextBox;
            int ZuelligID = Convert.ToInt32(Config.GetConfigValue("ZuelligID"));

            if (rptDistributor != null && CustomerNameTextBox!=null)
            {
                foreach (RepeaterItem dr in rptDistributor.Items)
                {
                    HiddenField hdnDisID = dr.FindControl("hdnDisID_insert") as HiddenField;
                    TextBox txtCus_Dis_Code = dr.FindControl("txtCus_Dis_Code_insert") as TextBox;
                    if (txtCus_Dis_Code != null)
                    {
                        if (!string.IsNullOrEmpty(txtCus_Dis_Code.Text))
                        {
                            entMap.CustomerID = cusID;
                            entMap.DistributorCustomerID = txtCus_Dis_Code.Text;
                            entMap.DistributorID = Convert.ToInt32(hdnDisID.Value);
                            entMap.DistributorCustomerName = CustomerNameTextBox.Text;
                            blc_mapCus.Create(entMap);
                        }
                        else
                        {
                            if (ZuelligID == Convert.ToInt32(hdnDisID.Value))
                            {
                                entMap.CustomerID = cusID;
                                entMap.DistributorCustomerID = CodeMapCusID_insert_edit();
                                entMap.DistributorID = ZuelligID;
                                entMap.DistributorCustomerName = CustomerNameTextBox.Text;
                                blc_mapCus.Create(entMap);
                            }
                        }
                    }
                }
            }
        }

        private void DistributorID_edit()
        {
            HiddenField hdnDisCusID_edit = fv_customer.FindControl("hdnDisCusID_edit") as HiddenField;
            Repeater rptDistributor = fv_customer.FindControl("rptDistributor_edit") as Repeater;
            TextBox CustomerNameTextBox = fv_customer.FindControl("CustomerNameTextBox") as TextBox;
            TMapCustomer entMap = new TMapCustomer();
            int ZuelligID = Convert.ToInt32(Config.GetConfigValue("ZuelligID"));

            if (rptDistributor != null)
            {
                foreach (RepeaterItem dr in rptDistributor.Items)
                {
                    HiddenField hdnDisID = dr.FindControl("hdnDisID_edit") as HiddenField;
                    TextBox txtCus_Dis_Code = dr.FindControl("txtCus_Dis_Code_edit") as TextBox;
                    if (txtCus_Dis_Code != null && CustomerNameTextBox!=null)
                    {
                        if (!string.IsNullOrEmpty(txtCus_Dis_Code.Text))
                        {
                            long custsID = Convert.ToInt64(hdnDisCusID_edit.Value);
                            int disID = Convert.ToInt32(hdnDisID.Value);
                            string DisCusID = txtCus_Dis_Code.Text;

                            blc_mapCus.Update(custsID, disID, DisCusID, CustomerNameTextBox.Text);
                        }
                        else
                        {
                            if (Convert.ToInt32(hdnDisID.Value) == ZuelligID)
                            {
                                long custsID = Convert.ToInt64(hdnDisCusID_edit.Value);

                                string DisCusID = CodeMapCusID_insert_edit();

                                blc_mapCus.Update(custsID, ZuelligID, DisCusID, CustomerNameTextBox.Text);
                            }
                        }
                    }
                }
            }
        }

        protected void ODS_Customer_Inserted(object sender, ObjectDataSourceStatusEventArgs e)
        {
            DistributorID_insert();
        }

        #endregion

        protected void ODS_Customer_Updated(object sender, ObjectDataSourceStatusEventArgs e)
        {
            DistributorID_edit();
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            if (!CheckExistingName())
                hdnExsting.Value = "1";
            else
                hdnExsting.Value = "0";

            ScriptManager.RegisterStartupScript(this, this.GetType(), "CheckNameExisting", "CheckNameExisting();", true);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            TextBox txtCustomerName = fv_customer.FindControl("CustomerNameTextBox") as TextBox;
            string url = "/Renderpopup.aspx?muid=Tender_ChooseCustomer&C=" + txtCustomerName != null ? txtCustomerName.Text : "";
            if (Request.QueryString["p"] != null)
                url = "/Renderpopup.aspx?muid=" + Request.QueryString["p"].ToString();
            else
                url = "/Renderpopup.aspx?muid=Tender_ChooseCustomer";
            Response.Redirect(url);
        }

        bool CheckExistingName()
        {
            hdnMessage.Value = "";
            var listcus = blc_customer.GetTCustomer_byCusName(((TextBox)fv_customer.FindControl("CustomerNameTextBox")).Text.Trim());
            if (listcus != null)
            {
                hdnMessage.Value += "System has existing this customer name, Customers in system:";
                int count = 0;
                foreach (var item in listcus)
                {
                    count++;
                    hdnMessage.Value += "\n\n" + count.ToString();
                    hdnMessage.Value += ". Customer name = " + item.CustomerName;
                    hdnMessage.Value += "\n Address = " + item.Address;
                    hdnMessage.Value += "\n Customer type = " + blc_CustomerType.GetCustomerType_Id(item.CustomerTypeID.Value).CustomerTypeName;
                }

                hdnMessage.Value += "\n\n\nYour new Customer:";
                hdnMessage.Value += "\n\n Customer name = " + ((TextBox)fv_customer.FindControl("CustomerNameTextBox")).Text;
                hdnMessage.Value += "\n Address = " + ((TextBox)fv_customer.FindControl("AddressTextBox")).Text;
                hdnMessage.Value += "\n Customer type = " + blc_CustomerType.GetCustomerType_Id(Convert.ToInt32(findcontrol_DropList("dl_insert_custometType").SelectedValue)).CustomerTypeName;
                return false;
            }
            return true;
        }

        protected void btnInsertAgain_Click(object sender, EventArgs e)
        {
            //((Button)(fv_customer.FindControl("btnInsert"))).c;
            //ODS_Customer.Insert();
        }

        #region  channel

        private void BindCustChannel()
        {
            DropDownList ddlCusChannel = fv_customer.FindControl("ddlCusChannel") as DropDownList;
            Label lblcustchannel = fv_customer.FindControl("lblcustchannel") as Label;
            if (ddlCusChannel != null)
            {
                ddlCusChannel.Items.Add(new ListItem() { Text = "All", Value = "1" });
                ddlCusChannel.Items.Add(new ListItem() { Text = "Agent", Value = "2" });
                ddlCusChannel.Items.Add(new ListItem() { Text = "Tender", Value = "3" });
            }

            TCustomer entCus = blc_customer.GetTCustomer_byId(Utility.ValidateParam("ID", 0));
            if (entCus != null)
            {
                //int ChanelCus = Convert.ToInt32(entCus.CustOfAgent!=null ? entCus.CustOfAgent : 1);
                //ddlCusChannel.SelectedValue = ChanelCus.ToString();
                int ChanelCus = Convert.ToInt32(entCus.CustOfAgent);
                if (ddlCusChannel != null)
                    ddlCusChannel.SelectedValue = ChanelCus > 0 ? ChanelCus.ToString() : "1";

                if (lblcustchannel != null)
                {
                    if (ChanelCus == 1)
                    {
                        lblcustchannel.Text = "All";
                    }
                    if (ChanelCus == 2)
                    {
                        lblcustchannel.Text = "Agent";
                    }
                    if (ChanelCus == 3)
                    {
                        lblcustchannel.Text = "Sales";
                    }
                }
            }

            if (Request.QueryString["p"] != null)
            {
                if (Request.QueryString["p"].Equals("TenderEntry"))
                {
                    ddlCusChannel.SelectedValue = "3";
                    ddlCusChannel.Enabled = false;
                }
            }
        }

        #endregion

        #region Code_servier - distCusID

        private string NumberCode(string strPrefix)
        {
            long countCode = blc_mapCus.CountDistCustID(strPrefix);
            return (countCode).ToString("00000");
        }

        private void BindCodeServier()
        {
            TextBox txtNumberCode = fv_customer.FindControl("txtNumberCode") as TextBox;
            DropDownList ddlCode = fv_customer.FindControl("ddlCode") as DropDownList;
            int ZuelligID = Convert.ToInt32(Config.GetConfigValue("ZuelligID"));

            ArrayList ids = new ArrayList(Config.GetConfigValue("CodeServier").Split(','));
            if (ddlCode != null)
            {
                foreach (var item in ids)
                {
                    ddlCode.Items.Add(new ListItem() { Text = item.ToString(), Value = item.ToString() });
                }

                if (txtNumberCode != null)
                {
                    txtNumberCode.Text = NumberCode(ddlCode.SelectedValue);
                }
            }

            TMapCustomer entCus = blc_mapCus.GetTMapCustomer_byId(Utility.ValidateParam("ID", 0), ZuelligID);
            if (entCus != null)
            {
                if (!String.IsNullOrEmpty(entCus.DistributorCustomerID) && ddlCode != null && txtNumberCode != null)
                {
                    string CodeServier = entCus.DistributorCustomerID.ToString();

                    foreach (string item in ids)
                    {
                        if (CodeServier.IndexOf(item) >= 0)
                        {
                            ddlCode.SelectedValue = item;
                            txtNumberCode.Text = CodeServier.Replace(item, "");
                            break;
                        }
                    }
                }
            }
        }

        private string CodeMapCusID_insert_edit()
        {
            DropDownList ddlCode = fv_customer.FindControl("ddlCode") as DropDownList;
            TextBox txtNumberCode = fv_customer.FindControl("txtNumberCode") as TextBox;
            return ddlCode.SelectedValue + txtNumberCode.Text;
        }

        protected void ddlCodechanged(object sender, EventArgs e)
        {
            DropDownList ddlCode = fv_customer.FindControl("ddlCode") as DropDownList;
            TextBox txtNumberCode = fv_customer.FindControl("txtNumberCode") as TextBox;
            int ZuelligID = Convert.ToInt32(Config.GetConfigValue("ZuelligID"));
            TMapCustomer entCus = blc_mapCus.GetTMapCustomer_byId(Utility.ValidateParam("ID", 0), ZuelligID);

            if (txtNumberCode != null && ddlCode != null)
            {
                if (entCus != null)
                {
                    if (!String.IsNullOrEmpty(entCus.DistributorCustomerID))
                    {
                        string CodeServier = entCus.DistributorCustomerID.ToString();
                        txtNumberCode.Text = NumberCode(ddlCode.SelectedValue);
                    }
                }
                else
                    txtNumberCode.Text = NumberCode(ddlCode.SelectedValue);
            }
        }

#endregion
    }
}