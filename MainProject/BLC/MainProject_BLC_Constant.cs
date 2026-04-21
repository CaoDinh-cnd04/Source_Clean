using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Globalization;

/// <summary>
/// Summary description for Constant
/// </summary>
namespace MainProject.BLC
{
    public class MainProject_BLC_Constant
    {
        public const string COMPAIGN_TYPE_DIRECT = "DIRECT";

        public const Int32 PAGE_SIZE_DISTRIBUTOR = 16;
        public const int PASSWORD_MIN = 4;
        public const int PASSWORD_MAX = 10;

        public const string STATUS_ACTIVE = "ACTIVE";
        public const string STATUS_INACTIVE = "INACTIVE";
        public const string STATUS_DELETE = "DELETE";
        public const string STATUS_INVALID = "INVALID";
        public const Int32 TYPE_BLOG = 1;
        public const Int32 TYPE_LIFESTYLE = 2;
        public const String QUERYSTRING_LIFESTYLE = "lifestyle";
        public const String ACTION_ADDNEW = "addnew";
        public const String ACTION_EDIT = "edit";
        public const String ACTION_VIEW = "view";
        public const String ACTION_DELETE = "delete";
        public const String URL_USERCONTROL = "~/RenderModule.aspx?smid=Mainproject&md=UserControl.ascx&muid=";
        public const String URL_MAINPROJECT = "~/RenderMain.aspx?muid=";

        public const string CACHE_LIST_SALLING = "DataSalling";
        public const string CACHE_LIST_IMPORTPRODUCT = "IMPORTPRODUCT";
        public const string CACHE_LIST_IMPORT_NWTARGET = "IMPORT_NWTARGET";
        public const string CACHE_LIST_TENDER_DETAIL = "DataTenderDetail";
        public const string CACHE_LIST_TENDER_CUSTOMER = "DataTenderCustomer";
        public const string CACHE_LIST_TENDER_IncludeHosp = "DataTenderIncludeHosp";
        public const string CACHE_LIST_TENDER_Product = "DataTenderProduct";

        public const string SESSION_LIST_TENDER_DETAIL = "DataTenderDetail";
        public const string SESSION_MEMBERID_CURRENT = "MEMBERID";
        public const string SESSION_USERNAME_CURRENT = "USERNAME";
        public const string SESSION_FULLNAME_CURRENT = "FULLNAME";
        public const string SESSION_ROLEID_CURRENT = "ROLEID";
        public const string SESSION_CURRENT_PAGE = "CURRENTPAGE";
        public const string SESSION_ADMIN_CURRENT_PAGE = "ADMINCURRENTPAGE";
        public const string SESSION_MEMBEREMAIL_CURRENT_REGISTER = "MEMBEREMAILREGISTER";
        public const string SESSION_MEMBERID_CURRENT_REGISTER = "MEMBERIDREGISTER";
        public const string SESSION_VIDEOID_CURRENT_REGISTER = "VIDEOIDREGISTER";

        public const string IMAGE_MEMBER_DEFAULT = "~/App_Themes/Default/images/ico23.png";
        public const string IMAGE_Topic_DEFAULT = "~/App_Themes/Default/images/ico30.png";
        public const string IMAGE_SUBFORUM_DEFAULT = "~/App_Themes/Default/images/ico26.png";

        public const string PAGE_REDIRECT_TIMEOUT_SESSION = "~/default.aspx#/login";
        public const string PAGE_REDIRECT_LOGIN = "~/default.aspx#/login";
        public const string TOTAL_ONLINE_USERS = "TotalOnlineUsers";
        public const string ONLINE_USERS_COLLECTION = "UserOnlineHashTable";

        public const string URL_SERVER_NAME = "http://catchthewave.com.vn";

        public bool IsNumeric(object obj)
        {
            try
            {
                decimal a = Convert.ToDecimal(obj);
                return true;
            }
            catch
            {
                return false;
            }
        }

        public bool IsDatetime(object obj)
        {
            try
            {
                DateTime a = Convert.ToDateTime(obj);
                return true;
            }
            catch
            {
                return false;
            }
        }

        public bool IsDatetime(object obj, bool p_is_VN_DateTime)
        {
            try
            {
                if (obj.ToString().Length > 7)
                {
                    System.Globalization.CultureInfo _cultureInfo = new System.Globalization.CultureInfo(p_is_VN_DateTime ? "vi-vn" : "en-us");
                    DateTime a = Convert.ToDateTime(obj, _cultureInfo);
                    return true;
                }
                return false;

            }
            catch
            {
                return false;
            }
        }


        public static bool IsDate(object obj)
        {
            try
            {
                DateTime a = Convert.ToDateTime(obj);
                return true;
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// ConvertToDatime_fromDatimeExcel
        /// </summary>
        /// <param name="datetime">format date in excel "yyMMdd"</param>
        public static DateTime ConvertToDatime_fromDatimeExcel(string datetime)
        {
            if (IsDate(datetime))
                return Convert.ToDateTime(datetime);

            //fomat datime string :yyyy/MM/dd to MM/dd/yyyy
            if (datetime.Length == 8)
                return Convert.ToDateTime(datetime.Substring(4, 2) + "/" + datetime.Substring(6, 2) + "/" + datetime.Substring(0, 4));

            //format datetime string: yy/MM/dd to to MM/dd/yy
            datetime = datetime.Substring(2, 2) + "/" + datetime.Substring(4, 2) + "/" + datetime.Substring(0, 2);

            return Convert.ToDateTime(datetime);
        }

        /// <summary>
        /// Convert To Datime String from DatimeExcel
        /// </summary>
        /// <param name="datetime">format date string in excel "yyMMdd"</param>
        public static string ConvertToDatimeString_fromDatimeExcel(string datetime)
        {
            if (IsDate(datetime))
                return Convert.ToDateTime(datetime).ToShortDateString();

            //fomat datime string :yyyyMMdd to dd/MM/yyyy
            if (datetime.Length == 8)
                return datetime.Substring(6, 2) + "/" + datetime.Substring(4, 2) + "/" + datetime.Substring(0, 4);

            //format datetime string: yyMMdd to to dd/MM/yy
            datetime = datetime.Substring(4, 2) + "/" + //date
                       datetime.Substring(2, 2) + "/" + //Month
                       DateTime.Now.Year.ToString().Substring(0, 2) + datetime.Substring(0, 2);        //year

            return datetime;
        }

        /// <summary>
        /// Convert To Datime Excel String from Datime
        /// </summary>
        /// <param name="datetime">format date string in excel "MM/dd/yyyy"</param>
        public static string ConvertToDatimeExcel_fromDatimeString(string datetime)
        {
            var arr = datetime.Split('/');
            datetime = arr[2] +//Year
                       (arr[1].Length == 1 ? "0" + arr[1] : arr[1]) +//Month
                       (arr[0].Length == 1 ? "0" + arr[0] : arr[0]); //Date

            return datetime;
        }

        /// <summary>
        /// Convert string dd/mm/yy|| dd/mm/yyyy to datetime
        /// </summary>
        /// <param name="datetime">dd/mm/yy|| dd/mm/yyyy</param>
        public DateTime ConvertToDatime2(string datetime)
        {
            var arr = datetime.Split('/');
            datetime = ((arr[2].Length <= 2 ? DateTime.Now.Year.ToString().Substring(0, 2) + arr[2] : arr[2]) + "/" +//Year
                       (arr[1].Length == 1 ? "0" + arr[1] : arr[1]) + "/" +//Month
                       (arr[0].Length == 1 ? "0" + arr[0] : arr[0])); //Date

            return Convert.ToDateTime(datetime);
        }

        /// <summary>
        /// Convert string dd/mm/yy|| dd/mm/yyyy to yyyy/mm/dd
        /// </summary>
        /// <param name="datetime">dd/mm/yy|| dd/mm/yyyy</param>
        public string ConvertToDatime3(string datetime)
        {
            try
            {
                var arr = datetime.Split('/');
                datetime = ((arr[2].Length <= 2 ? DateTime.Now.Year.ToString().Substring(0, 2) + arr[2] : arr[2]) + "/" +//Year
                           (arr[1].Length == 1 ? "0" + arr[1] : arr[1]) + "/" +//Month
                           (arr[0].Length == 1 ? "0" + arr[0] : arr[0])); //Date

            }
            catch (System.Exception ex)
            {

            }

            return datetime;
        }

        /// <summary>
        /// ConvertToDatime_fromDatimeExcel
        /// </summary>
        /// <param name="datetime">format date in excel "yyMMdd"</param>
        public static string ConvertToStringDatetime_fromDatimeExcel(string datetime)
        {
            //if (datetime.Length < 6)
            //    return DateTime.Now;

            //fomat datime string :yyyy/MM/dd to MM/dd/yyyy
            if (datetime.Length == 8)
                return datetime.Substring(4, 2) + "/" + datetime.Substring(6, 2) + "/" + datetime.Substring(0, 4);

            //format datetime string: yy/MM/dd to to MM/dd/yy
            datetime = datetime.Substring(2, 2) + "/" + datetime.Substring(4, 2) + "/" + datetime.Substring(0, 2);

            return datetime;
        }

        public static bool CheckDatetime_fromDatimeExcel(string datetime)
        {
            if (IsDate(datetime))
                return true;

            try
            {
                //fomat datime string :yyyy/MM/dd to MM/dd/yyyy
                if (datetime.Length == 8)
                    datetime = datetime.Substring(4, 2) + "/" + datetime.Substring(6, 2) + "/" + datetime.Substring(0, 4);
                else
                    //format datetime string: yy/MM/dd to to MM/dd/yy
                    datetime = datetime.Substring(2, 2) + "/" + datetime.Substring(4, 2) + "/" + datetime.Substring(0, 2);

                if (IsDate(datetime))
                    return true;
            }
            catch
            {
                return false;
            }

            return false;
        }

        /// <summary>
        /// Format string Datetime dd/MM/yyyy to yyyy/MM/dd
        /// </summary>
        /// <param name="datetime">dd/MM/yyyy</param>
        /// <returns>yyyy/MM/dd</returns>
        public static string FormatDatetime(string datetime)
        {
            if (datetime.Length < 6)
                return "1990/01/01";
            datetime = datetime.Substring(6, 4) + "/" + datetime.Substring(3, 2) + "/" + datetime.Substring(0, 2);

            return datetime;
        }

        public static string BindRegion(object obj)
        {
            string str = (String)obj;
            //var arr = str.Split(';');
            //str = "";
            //for (int i = 0; i < arr.Length; i++)
            //{
            //    str += (i + 1).ToString() + ". " + arr[i] + "<br />";
            //}
            //int i = 0;
            //str = str.Replace(";","<br />"+ (i+=1).ToString() + ". ");
            str = ";" + str;
            str = str.Replace(";", "<br />*");

            return str;
        }
    }
}
