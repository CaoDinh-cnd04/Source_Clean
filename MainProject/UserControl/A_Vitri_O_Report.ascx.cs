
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

namespace MainProject
{
    public partial class A_Vitri_O_Report : CommonUserControl
    {
        MainProject_BLC_ChuaVanPhuc blc = new MainProject_BLC_ChuaVanPhuc();

        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!IsPostBack)
            {
                Bind_Drop_List();
                BindGirdView();
            }
        }

        private DataSet Get_Data()
        {
            string lau_khuvuc = dl_khuvuc_tang.SelectedValue;
            DataSet ds = blc.RowsA_ViTri_O_Report(lau_khuvuc);
            return ds;
        }
        private void BindGirdView()
        {
            DataSet ds = Get_Data();

            if (ds !=null && ds.Tables.Count > 0)
            {
                rpt_A.DataSource = ds.Tables[0];
                rpt_A.DataBind();

                rpt_B.DataSource = ds.Tables[1];
                rpt_B.DataBind();

                rpt_MT.DataSource = ds.Tables[2];
                rpt_MT.DataBind();

                rpt_MS.DataSource = ds.Tables[3];
                rpt_MS.DataBind();
            }
        }

        private void Bind_Drop_List()
        {
            
        }

        protected void gvList_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteItem")
            {
                //blc.Delete(Utilis.TryParseInt(e.CommandArgument));
            }
            BindGirdView();

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGirdView();
        }

    }
}
