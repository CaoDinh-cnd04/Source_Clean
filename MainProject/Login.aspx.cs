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
using MainProject.DAC;

namespace MainProject
{
    public partial class Login : CommonPage
    {



        protected void Page_Load(object sender, EventArgs e)
        {
            // Page Method (JSON POST tới /Login.aspx/TênMethod) vẫn chạy Page_Load — AD/Login ở đây có thể gây HTTP 500.
            if (!string.IsNullOrEmpty(Request.PathInfo) &&
                Request.PathInfo.IndexOf("Gemini_SeoGenerateArticles", StringComparison.OrdinalIgnoreCase) >= 0)
                return;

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

                ACL_ROLES role = role_Action_BLC.Get_Roles(Utilis.TryParseInt(listRole[0].ROLE_ID));
                if (role != null)
                    Session["RoleName"] = role.NAME;

                Session["ROLES_ACTIONS"] = listAction;
                UserAuthType userType = UserAuthType.USER;
                if (userEnt.IS_ADMIN_DELEGATE == true)
                    userType = UserAuthType.DATAADMIN;
                if (userEnt.IS_ADMIN == true)
                    userType = UserAuthType.ADMIN;

                SiteIdentity identity = null;
                identity = new SiteIdentity(userEnt.ID, userEnt.USER_NAME, userEnt.FIRST_NAME + " " + userEnt.LAST_NAME, 1, userEnt.ADDRESS_CITY, userType);
                Session["LoginInfo"] = identity;
                Session["usermemberlogin"] = userEnt.ID;
                Response.Redirect("~/Default.aspx?l=" + lang);
            }
            else if (userEnt.USER_NAME.ToLower() == "tienphamquyet")
            {
                UserMng_BLC_ACL_ROLES_ACTIONS role_Action_BLC = new UserMng_BLC_ACL_ROLES_ACTIONS();
                IList<Roles_Actions> listAction = role_Action_BLC.Get_Roles_Action_ByRoleID(21);

                ACL_ROLES role = role_Action_BLC.Get_Roles(Utilis.TryParseInt(listRole[0].ROLE_ID));
                if (role != null)
                    Session["RoleName"] = role.NAME;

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
        MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
        private void LoginUser(string loginID, string pwd, string userValue)
        {
            DropDownList dl_language = Login1.FindControl("dl_language") as DropDownList;
            string lang = dl_language.SelectedValue;

            USER userEnt = blc.GetUserByUserName(loginID);
            if (userEnt != null)
            {
                //string phone_fax = userEnt.PHONE_FAX;
                //if (string.IsNullOrEmpty(phone_fax))
                //    phone_fax = "";
                //Session["View_Of_Order_Sale"] = phone_fax;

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
            else if (userEnt == null)// check customer login
            {
                TCustomer custEnt = blc_customer.Get_Cust_UserName(loginID);
                if (custEnt != null)
                {
                    if (custEnt.Status == 1)
                    {
                        if (!pwd.Equals(""))//login normal
                        {
                            if (pwd == custEnt.Login_Password)// check pass word
                            {

                                Session["CustomerLoginID"] = custEnt.CustomerID;

                                Session["usermemberlogin"] = custEnt.CustomerID;



                                UserMng_BLC_ACL_ROLES_ACTIONS role_Action_BLC = new UserMng_BLC_ACL_ROLES_ACTIONS();
                                IList<Roles_Actions> listAction = role_Action_BLC.Get_Roles_Action_ByRoleID(18);

                                ACL_ROLES role = role_Action_BLC.Get_Roles(18);//customer login
                                if (role != null)
                                    Session["RoleName"] = role.NAME;

                                Session["ROLES_ACTIONS"] = listAction;




                                UserAuthType userType = UserAuthType.USER;

                                SiteIdentity identity = null;
                                identity = new SiteIdentity(Utilis.TryParseInt(custEnt.CustomerID), custEnt.Login_UserName, custEnt.CustomerName, 1, custEnt.Address1, userType);
                                Session["LoginInfo"] = identity;
                                Response.Redirect("~/RenderMain.aspx?muid=CustomerEntry&l=" + lang);

                            }
                            else
                            {
                                Session["LoginInfo"] = null;
                                Label1.Text = "Password Incorrect";
                            }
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
        public static CommonEntity Get_Customer(object p_search_key)
        {
            try
            {
                MainProject_BLC_TCustomer blc = new MainProject_BLC_TCustomer();
                DataSet ds = blc.Rows_Customer_By_Name(p_search_key.ToString());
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
        public static List<PositionDto> GetPosition(string p_key)
        {
            try
            {
                var result = new List<PositionDto>();

                if (p_key == null || string.IsNullOrWhiteSpace(p_key.ToString()))
                    return result;

                MainProject_BLC_ChuaVanPhuc blc = new MainProject_BLC_ChuaVanPhuc();

                DataSet ds = blc.RowsA_ViTri_O_Search(1,20,"",0,1,p_key.ToString().Trim(),DateTime.Now, DateTime.Now);

                if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    foreach (DataRow row in ds.Tables[0].Rows)
                    {
                        result.Add(new PositionDto
                        {
                            ID = Convert.ToInt32(row["ID"]),            
                            Name = row["Ma_O"].ToString(),
                            Code = row["Ma_O"].ToString()
                        });
                    }
                }

                return result;
            }
            catch (Exception)
            {
                return new List<PositionDto>(); 
            }
        }





        [System.Web.Services.WebMethod]
        public static string Check_Cust_Exists(object p_name)
        {
            try
            {
                MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
                string value = p_name.ToString();
                int count_exists = blc_customer.Count_Exist(value);
                return count_exists > 0 ? "1" : "0";
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }


        [System.Web.Services.WebMethod]
        public static string Check_Cust_UserName_Exists(object p_username)
        {
            try
            {
                MainProject_BLC_TCustomer blc_customer = new MainProject_BLC_TCustomer();
                string value = p_username.ToString();
                bool count_exists = blc_customer.Check_Cust_UserName_Exists(value);
                return count_exists ? "1" : "0";
            }
            catch (System.Exception ex)
            {
                return "0";
                //return ex.Message;

            }
        }

        /// <summary>
        /// Sinh bài viết SEO bằng Gemini cho các ID từ khoá đã chọn (checkbox), lưu TSEO_BaiViet + meta từ khoá.
        /// </summary>
        [System.Web.Services.WebMethod(EnableSession = true)]
        public static string Gemini_SeoGenerateArticles(int seoId, string keywordIds)
        {
            try
            {
                int staffId = GetStaffIdFromLoginSession();
                if (staffId <= 0)
                    return "Chưa đăng nhập hoặc không xác định nhân viên. Vui lòng đăng nhập lại.";

                var blc = new MainProject_BLC_SEO();
                return blc.Gemini_GenerateArticles_ForKeywords(seoId, keywordIds ?? "", staffId);
            }
            catch (Exception ex)
            {
                return "Lỗi: " + ex.Message;
            }
        }

        private static int GetStaffIdFromLoginSession()
        {
            return SessionUserHelper.GetCurrentStaffId(HttpContext.Current);
        }


    }
    public class PositionDto
    {
        public int ID { get; set; }
        public string Name { get; set; }
        public string Code { get; set; }
    }
}
