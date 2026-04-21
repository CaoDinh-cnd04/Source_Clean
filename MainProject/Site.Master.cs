using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.API;
using MainProject.DAC;
using MainProject.BLC;
using UserManagement.DAC;
using UserManagement.BLC;

namespace MainProject
{
    public partial class SiteMaster : CommonMasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            form1.Action = Request.RawUrl;
            //if (Session["LoginInfo"] == null)
            //    Response.Redirect("~/login.aspx");
            if (!IsPostBack)
            {
                Bind_Info();
              
            }

            Bind_Count_New();
            
           
            
        }

        public String IsDisplayRoleAdmin()
        {
            if (Session["ROLES_ACTIONS"] != null)
            {
                IList<Roles_Actions> listAction = (IList<Roles_Actions>)Session["ROLES_ACTIONS"];
                UserMng_BLC_ACL_ACTIONS ml_actionlist = new UserMng_BLC_ACL_ACTIONS();
                IList<ACL_ACTIONS> list = ml_actionlist.AllActions();
                if (list.Count - 5 < listAction.Count)
                    return "display:block;list-style:none; padding:0; background:url(../images/bg-navi.jpg) repeat-x top;  height:29px; position:absolute;top:37px;right:20px;";
                else
                    return "display:none";
            }
            return "";
            
        }

        public String IsDisplayRoleNotAdmin()
        {
            if (Session["ROLES_ACTIONS"] != null)
            {
                IList<Roles_Actions> listAction = (IList<Roles_Actions>)Session["ROLES_ACTIONS"];
                UserMng_BLC_ACL_ACTIONS ml_actionlist = new UserMng_BLC_ACL_ACTIONS();
                IList<ACL_ACTIONS> list = ml_actionlist.AllActions();
                if (list.Count - 5 < listAction.Count)
                    return "display:none";
                else
                    return "display:block ; list-style:none; width:180px; padding:0; background:url(../images/bg-navi.jpg) repeat-x top;   height:29px; position:absolute;top:37px;right:100px;";
            }
            return "";
            
        }

        private void Bind_Info()
        {
            lblUserName.Text = this.LoginID;
            linkMyProfile.NavigateUrl = "RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserEntry&action=View&ID=" + this.UserID;

            

        }

        private void Bind_Count_New() {
            string sql = "select count(*) from TActivity where DATEDIFF(DAY, GETDATE(), Create_Date) = 0";
            this.Count_New = (new ConnectSQL()).ConnectAndExculeScala(sql);
        }

        protected int Count_New
        {
            get;
            set;
        }
        protected long CustomerLoginID
        {
            get
            {
                return Session["CustomerLoginID"] != null
                    ? Convert.ToInt64(Session["CustomerLoginID"])
                    : 0;
            }
        }
    }
}
