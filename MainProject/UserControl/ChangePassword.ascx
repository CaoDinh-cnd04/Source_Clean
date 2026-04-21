<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ChangePassword.ascx.cs"
    Inherits="MainProject.UserControl.ChangePassword" %>

<SCRIPT LANGUAGE=JAVASCRIPT type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn đỗi Password không?";
        return confirm(msg);
    }
</SCRIPT>
<div class="sb-box">
    <div class="header">
        <h3>
            ChangePassword
        </h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <table>
                <tr>
                    <td class="setup01">
                        Old Password:<span class="red">*</span>
                    </td>
                    <td>
                        <asp:TextBox CssClass="inputtext" ID="txt_oldP" runat="server" 
                            TextMode="Password"></asp:TextBox>
                    </td>
                    <td>
                        &nbsp;<asp:Label CssClass="red" ID="Lb_masseger_old" runat="server" Text=""></asp:Label>
                       
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        New Password:<span class="red">*</span>
                    </td>
                    <td>
                        <asp:TextBox CssClass="inputtext" ID="txt_newP" runat="server" 
                            TextMode="Password"></asp:TextBox>
                    </td>
                    <td>
                        &nbsp;<asp:Label CssClass="red" ID="Lb_masseger_new" runat="server" Text=""></asp:Label>
                       
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Password confirm:<span class="red">*</span>
                    </td>
                    <td>
                        <asp:TextBox CssClass="inputtext" ID="txt_confP" runat="server" 
                            TextMode="Password"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label CssClass="red" ID="Lb_masseger_conf" runat="server" Text=""></asp:Label>
                       
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="pdT10 C">
                        <asp:LinkButton CssClass="button" ID="btnSubmit" runat="server" 
                            onclick="btnSubmit_Click" OnClientClick="return verify()" 
                            ValidationGroup="REGISTER">
                            <span>Submit</span>
                        </asp:LinkButton>

                        &nbsp;
                         <asp:LinkButton CssClass="button" ID="btnCancel" runat="server" 
                            onclick="btnCancel_Click">
                            <span>Cancel</span>
                        </asp:LinkButton>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REGISTER"
                                    ID="ValidationSummary2" runat="server" />
                            </td>
                </tr>
            </table>
        </div>
    </div>
</div>
