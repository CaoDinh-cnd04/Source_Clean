using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using UserManagement.BLC;
using UserManagement.DAC;
using PQT.API;
using PQT.API.Authentication;
using System.Collections.Generic;
using System.Security.Principal;
using System.Threading;
using MainProject.BLC;

namespace MainProject
{
    public partial class Login : CommonPage
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            #region

            //strUsername = cur.Name.ToString() + " _User=" + cur.User.Value;

            //System.Security.Principal.WindowsPrincipal p = System.Threading.Thread.CurrentPrincipal as System.Security.Principal.WindowsPrincipal;

            //WindowsPrincipal winPrincipal = (WindowsPrincipal)Thread.CurrentPrincipal;

            //strUsername += p.Identity.Name;

            //strUsername += "______" + winPrincipal.Identity.Name + "______";

            //strUsername += HttpContext.Current.User.Identity.Name.ToString();

            ////if(strUsername.Contains(@"\"))//get username, not get domain name.
            ////strUsername=strUsername.Split('\\')[1];

            //strUsername += HttpContext.Current.User.Identity.IsAuthenticated.ToString();

            //strUsername += Request.ServerVariables["AUTH_USER"];

            //strUsername += Request.LogonUserIdentity.Name;

            //strUsername += Environment.UserName;strUsername += " username1=" + Page.User.Identity.Name;

            //var User = System.Security.Principal.WindowsIdentity.GetCurrent().User;
            //strUsername += "______" + User.Translate(Type.GetType("System.Security.Principal.NTAccount", true)).Value;

            //strUsername += "______" + CurrentUserName; 

            //strUsername += "______CurrentDomain=" + CurrentDomain;

            #endregion

            LoginUserAD();


        }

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

        void checkRole(USER userEnt, string lang)
        {
            IList<ACL_ROLES_USERS> listRole = role_User_BLC.GetUserRole_byUserId(userEnt.ID);
            if (listRole.Count > 0)
            {
                UserMng_BLC_ACL_ROLES_ACTIONS role_Action_BLC = new UserMng_BLC_ACL_ROLES_ACTIONS();
                IList<Roles_Actions> listAction = role_Action_BLC.Get_Roles_Action_ByRoleID(listRole[0].ROLE_ID);

                Session["ROLES_ACTIONS"] = listAction;
                UserAuthType userType = UserAuthType.USER;
                if (userEnt.IS_ADMIN_DELEGATE == true)
                    userType = UserAuthType.DATAADMIN;
                if (userEnt.IS_ADMIN == true)
                    userType = UserAuthType.ADMIN;
                SiteIdentity identity = null;
                identity = new SiteIdentity(userEnt.ID, userEnt.USER_NAME, userEnt.FIRST_NAME + " " + userEnt.LAST_NAME, 1, userEnt.ADDRESS_CITY, userType);
                Session["LoginInfo"] = identity;
                Response.Redirect("~/Default.aspx?l=" + lang);
            }
            else if (userEnt.USER_NAME.ToLower() == "tienphamquyet")
            {
                UserMng_BLC_ACL_ROLES_ACTIONS role_Action_BLC = new UserMng_BLC_ACL_ROLES_ACTIONS();
                IList<Roles_Actions> listAction = role_Action_BLC.Get_Roles_Action_ByRoleID(21);

                Session["ROLES_ACTIONS"] = listAction;
                UserAuthType userType = UserAuthType.USER;
                if (userEnt.IS_ADMIN == true)
                    userType = UserAuthType.ADMIN;
                if (userEnt.IS_ADMIN_DELEGATE == true)
                    userType = UserAuthType.DATAADMIN;
                SiteIdentity identity = null;
                identity = new SiteIdentity(userEnt.ID, userEnt.USER_NAME, userEnt.FIRST_NAME + " " + userEnt.LAST_NAME, 1, string.Empty, userType);
                Session["LoginInfo"] = identity;
                Response.Redirect("~/Default.aspx?l=" + lang);
            }
            else
            {
                //Pass check role

                // UserAuthType userType = UserAuthType.USER;
                //if (userEnt.IS_ADMIN == true)
                //    userType = UserAuthType.ADMIN;
                //if (userEnt.IS_ADMIN_DELEGATE == true)
                //    userType = UserAuthType.DATAADMIN;

                //SiteIdentity identity = null;
                //identity = new SiteIdentity(userEnt.ID, userEnt.USER_NAME, userEnt.FIRST_NAME + " " + userEnt.LAST_NAME, 1, string.Empty, userType);
                //Session["LoginInfo"] = identity;
                //Response.Redirect("~/Default.aspx?l=" + lang);

                Session["LoginInfo"] = null;
                Label1.Text = "User not have permission to access this system";
            }
        }

        UserMng_BLC_ACL_ROLES_USERS role_User_BLC = new UserMng_BLC_ACL_ROLES_USERS();
        UserMng_BLC_Users blc = new UserMng_BLC_Users();
        private void LoginUser(string loginID, string pwd, string userValue)
        {
            DropDownList dl_language = Login1.FindControl("dl_language") as DropDownList;
            string lang = dl_language.SelectedValue;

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
                            Session["usermemberlogin"] = userEnt.ID;
                            Session["CuaHangID"] = userEnt.ADDRESS_CITY;
                            checkRole(userEnt, lang);
                        }
                        else
                        {
                            Session["LoginInfo"] = null;
                            Label1.Text = "Password Incorrect";
                        }
                    }
                    else //login authenticate
                    {
                        //if (userValue.Equals(userEnt.USER_HASH))//check user value is user hash
                        //{
                        if (string.IsNullOrEmpty(userEnt.USER_HASH))//Update user value
                            blc.Update_UserHASH(userEnt.ID, userValue);

                        checkRole(userEnt, lang);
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
                    Label1.Text = "User an active";
                }
            }
            else
            {
                Session["LoginInfo"] = null;
                Label1.Text = "LoginID Incorrect ";
            }
        }

        protected void Login1_LoggingIn(object sender, LoginCancelEventArgs e)
        {
            e.Cancel = true;
            string loginID = Login1.UserName.ToLower();
            string pwd = Login1.Password;



            LoginUser(loginID, pwd, "");
        }


        [System.Web.Services.WebMethod]
        public static string Update_Data_Category(int id, object p_name, object p_order, int type)
        {
            try
            {
                MainProject_BLC_Common blc = new MainProject_BLC_Common();
                string name = p_name.ToString();
                int order = Utilis.TryParseInt(p_order);
                return "1";
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static string Update_File()
        {
            try
            {
                HttpFileCollection files = HttpContext.Current.Request.Files;
                return files.Count.ToString();

                return "1";
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static string Save_Cust_Of_Order(long order_id, int cust_id)
        {
            try
            {
                MainProject_BLC_HopDong blc_hop_dong = new MainProject_BLC_HopDong();
                blc_hop_dong.Update_Customer_Of_HopDong(order_id, cust_id);
                return "1";
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static decimal Update_Value_Chi_Tiet_Don_Hang(long p_detail_id, int p_value, int p_type)
        {
            try
            {
                MainProject_BLC_HopDong_Detail blc = new MainProject_BLC_HopDong_Detail();
                return blc.Update_Value_Chi_Tiet_Don_Hang(p_detail_id, p_value, p_type);
            }
            catch (System.Exception ex)
            {
                return 0;
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static CommonEntity Get_Customer(object p_search_key)
        {
            try
            {
                MainProject_BLC_TCustomer blc = new MainProject_BLC_TCustomer();
                DataSet ds = blc.Rows_Customer(1, 1, -1, -1, 0, 0, -1, 0, p_search_key.ToString());
                if (ds.Tables[0].Rows.Count > 0)
                {
                    DataRow dr = ds.Tables[0].Rows[0];
                    CommonEntity ent = new CommonEntity();
                    ent.ID = Utilis.TryParseLong(dr["CustomerID"]);
                    ent.Name = dr["CustomerName"].ToString();
                    ent.Option2 = dr["Phone"].ToString();
                    ent.Option1 = dr["Email"].ToString();
                    return ent;
                }
                return null;
            }
            catch (System.Exception ex)
            {
                return null;
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static CommonEntity Get_Product(object p_search_key)
        {
            try
            {
                MainProject_BLC_TProduct blc = new MainProject_BLC_TProduct();
                DataSet ds = blc.Rows_Product(1, 1, 0, 0, p_search_key.ToString());
                if (ds.Tables[0].Rows.Count > 0)
                {
                    DataRow dr = ds.Tables[0].Rows[0];
                    CommonEntity ent = new CommonEntity();
                    ent.ID = Utilis.TryParseLong(dr["ProductID"]);
                    ent.Name = dr["Name"].ToString();
                    ent.Option2 = dr["Keyword"].ToString();
                    ent.Option1 = dr["Price"].ToString();
                    return ent;
                }
                return null;
            }
            catch (System.Exception ex)
            {
                return null;
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static string Update_Du_Tru_Kinh_Phi(long id, object p_value, int type)
        {
            try
            {
                MainProject_BLC_A_Khoa_Hoc_DuTruKinhPhi_Detail blc = new MainProject_BLC_A_Khoa_Hoc_DuTruKinhPhi_Detail();
                string value = p_value.ToString().Replace(",", "");
                return blc.Update(id, type, value);
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }

        [System.Web.Services.WebMethod]
        public static string Delete_Du_Tru_Kinh_Phi(long id)
        {
            try
            {
                MainProject_BLC_A_Khoa_Hoc_DuTruKinhPhi_Detail blc = new MainProject_BLC_A_Khoa_Hoc_DuTruKinhPhi_Detail();
                blc.Delete(id);
                return "1";
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }
    }
}
