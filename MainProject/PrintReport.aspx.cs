using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.IO;
using PQT.API;

namespace MainProject
{
    public partial class PrintReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.Title = Utility.ValidateParam("t", "");

        }

    
        public string ID_Data
        {
            get{
                return Utility.ValidateParam("id", "tblData");
            }
        }
    }


}