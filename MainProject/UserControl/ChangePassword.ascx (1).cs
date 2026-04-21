using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PQT.API;
using UserManagement.BLC;
using UserManagement.DAC;

namespace MainProject.UserControl
{
    public partial class ChangePassword : CommonUserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        UserMng_BLC_Users blc = new UserMng_BLC_Users();
        private void Password(string Old_Pass, string New_Pass)
        {
            if (this.UserID != 0)
            {
                if (Utility.Md5AddSecret(Old_Pass) == blc.GetUser_byId(Convert.ToInt32(this.UserID)).USER_PASSWORD)
                {
                    blc.ChangePassword(Convert.ToInt32(this.UserID), New_Pass);
                    Response.Write("<script>alert('Change Sussefull')</script>");
                }
                else
                {
                    Lb_masseger_old.Text = "Old Password is error !!";
                }
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (this.txt_newP.Text == this.txt_confP.Text)
            {
                Password(this.txt_oldP.Text.Trim(), this.txt_newP.Text.Trim());
            }
            else
            {
                Lb_masseger_conf.Text = "New Password diffirent Password Confirm ";
            }
            
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserEntry&action=View&ID=" + this.UserID);
        }
    }
}