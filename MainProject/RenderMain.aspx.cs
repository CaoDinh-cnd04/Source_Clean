using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.API;
using PQT.API.Authentication;
using UserManagement.BLC;
using UserManagement.DAC;
using System.Threading;
using System.Globalization;
using System.Security.Principal;
using PQT.Common;
using MainProject.BLC;

namespace MainProject
{
    public partial class RenderMain : CommonPage
    {
        MainProject_BLC_Common blc_common = new MainProject_BLC_Common();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                Log_Visit();
        }

        private void Log_Visit() {
            string report_key = Helper.ValidateParam("muid", "");
            if (report_key != "" && this.User_ID_Admin != 0)
            {
                blc_common.Log_Visit_Create(report_key, this.User_ID_Admin);
            }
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
            if (Session["LoginInfo"] == null)
                LoginUserAD();
            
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

                    string controlPath = "~/UserControl/" + "/" + LoadPage;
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
                if (!url.Contains("local"))
                {
                    //Session["CurrentURLRequest"] = HttpContext.Current.Request.Url.ToString();
                    Response.Redirect("~/login.aspx");
                }
                else
                {
                    Session["PermissionString"] = "11111111";

                    string controlPath = "~/UserControl/" + "/" + LoadPage;
                    Control control = LoadControl(controlPath);
                    control.EnableViewState = true;
                    Panel_Modules.Controls.Add(control);
                }
            }
            //}
            //catch (Exception ex)
            //{
            //    MessageBox.Show(ex.Message, true);
            //}
        }

        private bool CheckAccessPage()
        {
            if (Session["ROLES_ACTIONS"] != null && Request.QueryString["muid"] != null)
            {
                if (Request.Url.ToString().Contains("local."))
                {
                    Session["PermissionString"] = "111111111";
                    //Session["PermissionStringData"] = ent.PERMIS_DATA;
                    return true;
                }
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
                        Session["PermissionStringData"] = ent.PERMIS_DATA;
                        return ent.PERMIS_STRING[0] == '1';
                    }
                }
            }
            return false;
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

        #region Login User AD

        #region get authenticate and Login

        private void LoginUserAD()
        {
            try
            {
                if (Page.User.Identity.IsAuthenticated)
                {

                    //Get current user login in computer
                    var cur = WindowsIdentity.GetCurrent();
                    string strUsername = "";

                    strUsername = CurrentUserName;

                    string strUserValue = cur.User.Value.ToString();

                    //string strName = Request.ServerVariables["AUTH_USER"];

                    //Response.Write("strName:" + strName + "</br>");
                    //Response.Write("strUsername:" + strUsername + "</br>");
                    //Response.Write("strUserValue:" + strUserValue + "</br>");

                    LoginUser(strUsername, "", strUserValue);
                }
            }
            catch (System.Exception ex)
            {
                //Response.Write("strUsername:" + ex.Message + "</br>");

            }
        }

        public static string CurrentUserName
        {
            get
            {
                System.Security.Principal.IPrincipal _User;
                _User = System.Web.HttpContext.Current.User;
                System.Security.Principal.IIdentity _Identity;
                _Identity = _User.Identity;
                string _Value;
                _Value = _Identity.Name.Substring(_Identity.Name.IndexOf(@"\") + 1);
                return _Value;
            }
        }

        public static string CurrentDomain
        {
            get
            {
                System.Security.Principal.IPrincipal _User;
                _User = System.Web.HttpContext.Current.User;
                System.Security.Principal.IIdentity _Identity;
                _Identity = _User.Identity;
                string _Value;
                _Value = _Identity.Name.Substring(0, _Identity.Name.IndexOf(@"\"));
                return _Value;
            }
        }

        #endregion

        void checkRole(USER userEnt)
        {
            IList<ACL_ROLES_USERS> listRole = role_User_BLC.GetUserRole_byUserId(userEnt.ID);
            if (listRole.Count > 0)
            {
                UserMng_BLC_ACL_ROLES_ACTIONS role_Action_BLC = new UserMng_BLC_ACL_ROLES_ACTIONS();
                IList<Roles_Actions> listAction = role_Action_BLC.Get_Roles_Action_ByRoleID(listRole[0].ROLE_ID);

                Session["ROLES_ACTIONS"] = listAction;
                UserAuthType userType = UserAuthType.USER;
                if (userEnt.IS_ADMIN == true)
                    userType = UserAuthType.ADMIN;
                if (userEnt.IS_ADMIN_DELEGATE == true)
                    userType = UserAuthType.DATAADMIN;
                SiteIdentity identity = null;
                identity = new SiteIdentity(userEnt.ID, userEnt.USER_NAME, userEnt.FIRST_NAME + " " + userEnt.LAST_NAME, 1, string.Empty, userType);
                Session["LoginInfo"] = identity;
                Session["usermemberlogin"] = userEnt.ID;
            }
            else
            {
                Session["LoginInfo"] = null;
                //Label1.Text = "User not have permission to access this system";
            }
        }

        UserMng_BLC_ACL_ROLES_USERS role_User_BLC = new UserMng_BLC_ACL_ROLES_USERS();
        UserMng_BLC_Users blc = new UserMng_BLC_Users();
        private void LoginUser(string loginID, string pwd, string userValue)
        {
            USER userEnt = blc.GetUserByUserName(loginID);
            if (userEnt != null)
            {
                string active = "ACTIVE";
                if (userEnt.STATUS.Trim().ToUpper().Equals(active.Trim().ToUpper()))
                {
                    if (!pwd.Equals(""))//login normal
                    {
                        if (Utility.Md5AddSecret(pwd) == userEnt.USER_PASSWORD)// check pass word
                        {
                            checkRole(userEnt);
                        }
                        else
                        {
                            Session["LoginInfo"] = null;
                            //Label1.Text = "Password Incorrect";
                        }
                    }
                    else //login authenticate
                    {
                        //if (userValue.Equals(userEnt.USER_HASH))//check user value is user hash
                        //{
                        if (string.IsNullOrEmpty(userEnt.USER_HASH))//Update user value
                            blc.Update_UserHASH(userEnt.ID, userValue);

                        checkRole(userEnt);
                        //}
                        //else
                        //{
                        //    Session["LoginInfo"] = null;
                        //    Label1.Text = "User an active";
                        //} 
                    }
                }

                else
                {
                    Session["LoginInfo"] = null;
                    //Label1.Text = "User an active";
                }
            }
            else
            {
                Session["LoginInfo"] = null;
                //Label1.Text = "LoginID Incorrect ";
            }
        }

        #endregion

    }
}
