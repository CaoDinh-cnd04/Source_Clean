using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.API;
using UserManagement.DAC;
using MainProject.BLC;

namespace MainProject
{
    public partial class RenderModule : CommonPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MainProject_BLC_Common blc = new MainProject_BLC_Common();
                //Cache["ProductListAll"] = (new MainProject_BLC_TProduct()).AllTProductTemp();
                //Cache["RegionListAll"] = blc.AllTRegionTemp();
                //Cache["SectorListAll"] = blc.AllTSectorTemp();
            }
        }

        public int VersionID
        {
            get
            {
                if (Session["VersionID"] != null)
                    return Convert.ToInt32(Session["VersionID"]);
                return 1;
            }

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


            if (Session["LoginInfo"] != null)
            {
                if (CheckAccessPage())
                {
                    if (Session["CurrentURLRequest"] != null)
                    {
                        string url = Session["CurrentURLRequest"].ToString();
                        Session.Remove("CurrentURLRequest");
                        Response.Redirect(url);
                    }


                    string controlPath = "~/Modules/" + smid + "/" + moduleController;
                    Control control = LoadControl(controlPath);
                    control.EnableViewState = true;
                    Panel_Modules.Controls.Add(control);
                }
                else
                {
                    divMsg.Visible = true;
                    lblMsg.Text = "User not have permission to access this page";
                }
            }
            else
            {
                string url = Utility.GetHTTPServer(Request);
                if (!url.Contains("sales.") && !url.Contains("test"))
                {
                    Session["CurrentURLRequest"] = HttpContext.Current.Request.Url.ToString();
                    Response.Redirect("~/login.aspx");
                }
                else
                {
                    Session["PermissionString"] = "11111111";


                    string controlPath = "~/Modules/" + smid + "/" + moduleController;
                    Control control = LoadControl(controlPath);
                    control.EnableViewState = true;
                    Panel_Modules.Controls.Add(control);
                }
            }       

        }

        private bool CheckAccessPage()
        {
            if (Request.Url.ToString().Contains("test."))
            {
                Session["PermissionString"] = "111111111";
                //Session["PermissionStringData"] = ent.PERMIS_DATA;
                return true;
            }
           

            if (Session["ROLES_ACTIONS"] != null && Request.QueryString["muid"] != null)
            {
                IList<Roles_Actions> listAction = (IList<Roles_Actions>)Session["ROLES_ACTIONS"];
                string uiID = Request.QueryString["muid"].ToString();
                foreach (Roles_Actions ent in listAction)
                {
                    string acl = ent.ACLTYPE.Replace("List", "");
                    acl = acl.Replace("Update", "");
                    acl = acl.Replace("Entry", "");

                    uiID = uiID.Replace("Update", "");
                    uiID = uiID.Replace("List", "");
                    uiID = uiID.Replace("Entry", "");
                    if (acl.ToLower() == uiID.ToLower())
                    {
                        Session["PermissionString"] = ent.PERMIS_STRING;
                        return ent.PERMIS_STRING[0] == '1';
                    }
                }
            }
            return false;
        }



    }
}
