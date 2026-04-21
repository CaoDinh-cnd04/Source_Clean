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

using PQT.Common;
using PQT.API.File;
using System.IO;
using System.Drawing;
using System.Drawing.Imaging;
using System.Drawing.Drawing2D;

using System.Threading;
using System.Text;

namespace MainProject.UserControl
{
    public partial class SEO_Tab : CommonUserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
            }
        }

        protected int SEO_ID
        {
            get
            {
                return Helper.ValidateParam("pID", 0);
            }
        }

    }


}
