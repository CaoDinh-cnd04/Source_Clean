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
    public partial class PrintReport_withTitle : System.Web.UI.Page
    {
           
        public string ID_Data
        {
            get{
                return Utility.ValidateParam("id", "tblData");
            }
        }

        public string Title_Data
        {
            get
            { return Utility.ValidateParam("title", "lbTitleData"); }
        }
        
    }
}