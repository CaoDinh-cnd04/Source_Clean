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
using PQT.API.File;
using PQT.API.DataDefine.Sys;
using PQT.Common;

namespace MainProject.UserControl
{
    public partial class TContractTypeEntry : CommonUserControl
    {
        #region private var

        MainProject_BLC_TBaseCode blc_basecode = new MainProject_BLC_TBaseCode();
        MainProject_BLC_TContractType blc_contracttype = new MainProject_BLC_TContractType();

        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //Bind_Area();
                //Bind_Cust_Type();
                //Bind_Cust_Source();
                //Bind_Chuc_Vu();
                Bind_Info();
            }
        }

        private void Bind_Info()
        {
            MainProject.DAC.TContractType entCust= blc_contracttype.GetTContractType_byId(this.CustID);
             //MainProject.DAC.CableLine entCust = blc_cable.GetCableLine_byId(this.CustID);
            if (entCust != null)
            {
                //dl_area.SelectedValue = entCust.AreaID.ToString();
                //Bind_Ter();
                //dl_ter.SelectedValue = entCust.TerID.ToString();

                //dl_gender_ndd.SelectedValue = entCust.NDD_Gioi_Tinh.ToString();
                //dl_gender_ndd.SelectedValue = entCust.NDD_Gioi_Tinh.ToString();
                //dl_Chuc_Vu_NDD.SelectedValue = entCust.NDD_Chuc_Vu.ToString();
                //dl_customer_type.SelectedValue = entCust.CustomerTypeID.ToString();
                //dl_source.SelectedValue = entCust.CustomerSourceID.ToString();


                txt_name.Text = entCust.Contract_Type_Name;
                txt_SortOrder.Text = entCust.Sort_Order.ToString();
                txt_option1.Text = entCust.Option_1;
                txt_option2.Text = entCust.Option_2;
                //txt_note.Text = entCust.Description;

            }
            else
            {
                //Bind_Ter();
                btnDelete.Visible = false;
            }
        }

        //private string GetMapFilePath(long p_fileID)
        //{
        //    FileManager fileMng = new FileManager();
        //    CommonFileEntity fileEnt = fileMng.RowCommonFile(p_fileID);
        //    if (fileEnt != null)
        //        return string.Format("/{0}{1}", Config.CableLineMapFilePath.Replace("\\", "/"), fileEnt.ServerFileName);
        //    return string.Empty;
        //}

        #region Bind Drop List
        private void Bind_Area()
        {
            //IList<TArea> list = blc_Area.AllTAreaByRegionID(0);
            //list.Insert(0, new TArea() { AreaID = 0, AreaName = "Chọn khu vực" });
            //dl_area.DataSource = list;
            //dl_area.DataTextField = "AreaName";
            //dl_area.DataValueField = "AreaID";
            //dl_area.DataBind();
        }

        private void Bind_Ter()
        {
            //int area_id = Convert.ToInt32(dl_area.SelectedValue);
            //IList<TTerritory> list = blc_territory.AllTTerritoryByAreaID(area_id);
            //list.Insert(0, new TTerritory() { TerID = 0, TerName = "Chọn phường xã" });
            //dl_ter.DataSource = list;
            //dl_ter.DataTextField = "TerName";
            //dl_ter.DataValueField = "TerID";
            //dl_ter.DataBind();
        }

        private void Bind_Cust_Type()
        {
            //IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("LoaiKhachHang");
            //dl_customer_type.DataSource = list;
            //dl_customer_type.DataTextField = "Name";
            //dl_customer_type.DataValueField = "BaseID";
            //dl_customer_type.DataBind();
        }

        private void Bind_Cust_Source()
        {
            //IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("NguonKhachHang");
            //dl_source.DataSource = list;
            //dl_source.DataTextField = "Name";
            //dl_source.DataValueField = "BaseID";
            //dl_source.DataBind();
        }

        private void Bind_Chuc_Vu()
        {
            //IList<TBaseCode> list = blc_basecode.All_BaseCode_By_Group_Keyword("ChucVu");
            //dl_Chuc_Vu_NDD.DataSource = list;
            //dl_Chuc_Vu_NDD.DataTextField = "Name";
            //dl_Chuc_Vu_NDD.DataValueField = "BaseID";
            //dl_Chuc_Vu_NDD.DataBind();
        }

        #endregion

        protected void dl_area_SelectedIndexChanged(object sender, EventArgs e)
        {
            Bind_Ter();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            TContractType entCust = blc_contracttype.GetTContractType_byId(this.CustID);
            if (entCust == null)
            {
                entCust = new TContractType();
            }
            else entCust.Contract_Type_ID = this.CustID;

            entCust.Contract_Type_Name = txt_name.Text;

            entCust.Sort_Order = Helper.TryParseInt(txt_SortOrder.Text, 0);
            entCust.Option_1 = string.IsNullOrEmpty(txt_option1.Text) ? "" : txt_option1.Text;
            entCust.Option_2 = string.IsNullOrEmpty(txt_option2.Text) ? "" : txt_option2.Text;

            blc_contracttype.Update_TContractType(entCust);

            Response.Redirect("~/RenderMain.aspx?muid=TContractTypeList");
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            blc_contracttype.Delete(this.CustID);
            Response.Redirect("~/RenderMain.aspx?muid=TContractTypeList");
        }

        protected int CustID
        {
            get
            {
                return Utility.ValidateParam("ID", -1);
            }
        }
    }
}
