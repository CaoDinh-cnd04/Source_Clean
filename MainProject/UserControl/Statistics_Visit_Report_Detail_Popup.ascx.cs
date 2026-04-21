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

namespace MainProject.UserControl
{
    public partial class Statistics_Visit_Report_Detail_Popup : CommonUserControl
    {
        MainProject_BLC_Common blc = new MainProject_BLC_Common();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindGridView();
        }

        private void BindGridView()
        {
            string str_from = Helper.ValidateParam("from_date", "");
            string str_to= Helper.ValidateParam("to_date", "");
            if (str_from == "" || str_to == "") return;

            DateTime from_date = Utilis.TryParseDate(str_from);
            DateTime to_date = Utilis.TryParseDate(str_to);
            int user_id = Helper.ValidateParam("user_id", 0);

            DataSet ds = blc.Log_Visit_Visit_Report_Detail(from_date, to_date, user_id);
            if (ds.Tables[0].Rows.Count > 0)
            {
                rpt_list.DataSource = ds.Tables[0];
                rpt_list.DataBind();
            }
        }

    }
}