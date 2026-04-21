<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgetPassword.aspx.cs"
    Inherits="MainProject.ForgetPassword" %>

<%@ Register Src="UserControl/ForgetPassword.ascx" TagName="ForgetPassword" TagPrefix="uc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>PhuocMinh :: CMS Web Admin</title>
    <link href="Styles/site.css" rel="stylesheet" type="text/css" />
    <link href="Styles/main.css" rel="stylesheet" type="text/css" />
</head>
<body style="background-color: #05355a">
    <form id="form1" runat="server">
    <div align="center" style="padding-top: 20px">
        <table border="0" style="border-collapse: collapse" width="100%" bordercolor="#C0C0C0"
            id="table2" height="520px">
            <tr>
                <td class="C">
                    <table id="Table1" border="0" bordercolor="#000000" style="border-collapse: collapse"
                        width="100%">
                        <tr>
                            <td>
                            </td>
                            <td valign="bottom" width="400px">
                                <table border="0" cellpadding="0" cellspacing="0" width="100%" class="VIEW_table pd5">
                                    <tr>
                                        <td class="VIEW_table2 pd5">
                                            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                <tr>
                                                    <td class="BoxLogin" height="220px">
                                                        <uc1:ForgetPassword ID="ForgetPassword1" runat="server" />
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td>
                            </td>
                        </tr>
                    </table>
                    <span style="font-family: Arial"><span style="font-size: 9pt"><span style="font-size: 9pt;
                        color: steelblue; font-family: Arial"><span style="font-size: 10pt">
                            <br />
                            CMS Web Admin v1.0 <span style="color: steelblue; font-family: Arial">Copyright © 2010
                            </span></span></span></span></span>
                </td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
