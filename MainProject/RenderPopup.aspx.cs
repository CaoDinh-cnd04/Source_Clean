using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.API;
using System.Threading;
using System.Globalization;

namespace MainProject
{
    public partial class RenderPopup : CommonPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected override void InitializeCulture()
        {
            SetCulture("en-US", "en-US");
            base.InitializeCulture();
        }

        protected void SetCulture(string name, string locale)
        {
            Thread.CurrentThread.CurrentUICulture = new CultureInfo(name);
            Thread.CurrentThread.CurrentCulture = new CultureInfo(locale);
        }


        protected override void CreateChildControls()
        {
            string moduleController = String.Empty;
            string smid = String.Empty;
            string muid = string.Empty;

            if (Request.QueryString["muid"] != null)
                muid = Request.QueryString["muid"];



            if (Request.QueryString["md"] != null)
                moduleController = Request.QueryString["md"];
            if (Request.QueryString["smid"] != null)
                smid = Request.QueryString["smid"];

            //try
            //{


            string controlPath = "~/Modules/" + smid + "/" + moduleController;
            if (string.IsNullOrEmpty(smid))
                controlPath = "~/UserControl/" + "/" + LoadPage;
            Control control = LoadControl(controlPath);
            control.EnableViewState = true;
            Panel_Modules.Controls.Add(control);
            //}
            //catch(Exception ex)
            //{
            //    MessageBox.Show(ex.Message, true);
            //}
        }

        private string LoadPage
        {
            get
            {
                if (Request.QueryString["muid"] != null)
                {
                    string muid = Request.QueryString["muid"].ToString();
                    return PageInfo(muid);
                }
                return string.Empty;
            }

        }

        public string PageInfo(string p_key)
        {
            string ret = string.Empty;
            string modulePath = Request.QueryString["smid"];
            ModulePageInfo modulePageInfo = ModulePageInfo.PageInfoLoad(modulePath);
            foreach (PageInfo p in modulePageInfo.pageInfos)
            {
                if (p.key == p_key)
                {
                    ret = p.pageName;
                    break;
                }
            }
            return ret;
        }


    }
}
