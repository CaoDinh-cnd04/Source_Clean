using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Globalization;
using System.Data;
using PQT.API;
using UserManagement.BLC;
using UserManagement.DAC;

namespace MainProject.UserControl
{

    public partial class ForgetPassword : System.Web.UI.UserControl
    {
        UserMng_BLC_Users blc = new UserMng_BLC_Users();
        private Random random = new Random();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                this.Session["CaptchaImageText"] = GenerateRandomCode();
            }
        }
        private string GenerateRandomCode()
        {
            string s = "";
            for (int i = 0; i < 6; i++)
                s = String.Concat(s, this.random.Next(10).ToString());
            return s;
        }

        private bool CheckValidateSecurityCode()
        {
            if (this.txt_image.Text.Trim() == this.Session["CaptchaImageText"].ToString())
            {
                return true;
            }
            else
            {
                this.Session["CaptchaImageText"] = GenerateRandomCode();
                return false;
            }
        }

        protected void tbn_submit_Click(object sender, EventArgs e)
        {
            if (CheckValidateSecurityCode() == true)
            {
                string UserName = txt_username.Text.Trim();
                USER ent = blc.GetUserByUserName(UserName);
                if (ent == null)
                {
                    MessageBox.Show("UserName không đúng", false);
                }
                else
                {
                    if (string.IsNullOrEmpty(ent.EMAIL1))
                    {
                        MessageBox.Show("Email không tồn tại", false);
                    }
                    else
                    {
                        string email = txt_email.Text.Trim().ToLower();
                        if (ent.EMAIL1.ToLower().Equals(email))
                        {
                            string pass = "123456";
                            blc.ChangePassword(ent.ID, pass.Trim());
                            sendEmail(email, pass);
                            MessageBox.Show("Mật khẩu của bạn đã được gửi vào email của bạn, vui lòng kiểm tra mail");
                        }
                        else
                            MessageBox.Show("Email không đúng hoặc không tồn tại");
                    }
                }
                Response.Redirect("~/login.aspx");
            }
            else
            {
                MessageBox.Show("Mã Image không đúng", false);
            }
            this.Session["CaptchaImageText"] = GenerateRandomCode();
        }
        void sendEmail(string strTo, string pass)
        {
            String toaddress = strTo;
            String subject = @"SEVIER - Quên mật khẩu";
            String fbody = @"Xin chào bạn,<br/><br/>";
            fbody = fbody + @"Đây là thông tin mật khẩu đã được reset của bạn<br/><br/>";
            fbody = fbody + @"" + pass + @"<br/><br/>";
            fbody = fbody + @"Thân mến, chúc bạn vui vẻ.<br/><br/>";

            System.Net.Mail.SmtpClient mail = new System.Net.Mail.SmtpClient();
            System.Net.Mail.MailMessage msg = new System.Net.Mail.MailMessage();
            msg.To.Add(toaddress);
            msg.BodyEncoding = System.Text.Encoding.UTF8;
            msg.IsBodyHtml = true;
            msg.Subject = subject;
            msg.Body = fbody;
            mail.Send(msg);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/login.aspx");
        }
    }
}