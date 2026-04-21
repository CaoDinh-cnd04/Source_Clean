using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.BLC;
using PQT.API;

namespace MainProject
{
    public partial class _Default : CommonPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["LoginInfo"] == null)
                Response.Redirect("~/login.aspx");

            
        }

        //public int VersionID
        //{
        //    get
        //    {
        //        if (Session["VersionID"] != null)
        //            return Convert.ToInt32(Session["VersionID"]);
        //        return 1;
        //    }

        //}
    }
}
