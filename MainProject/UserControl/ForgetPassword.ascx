<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ForgetPassword.ascx.cs" Inherits="MainProject.UserControl.ForgetPassword" %>
<div class="sb-box">
    <div class="header">
        <h3>
            Forget Password
        </h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <table>
                <tr>
                    <td class="setup01">
                        UserName:<span class="red">*</span>
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="txt_username" runat="server" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txt_username"
                            SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                            ErrorMessage='Please enter username field'></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="txt_username"
                            ValidationExpression="^[a-zA-Z0-9_]{5,20}$" runat="server" Display="None" SetFocusOnError="true"
                            ValidationGroup="REGISTER" 
                            ErrorMessage='Please type username field again, can not use spectial char and length must in 5 to 20 character'></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Email:<span class="red">*</span>
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="txt_email" runat="server" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator10" ControlToValidate="txt_email"
                                SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                ErrorMessage="Email is not null"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="txt_email"
                            ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" runat="server"
                            Display="None" SetFocusOnError="true" ValidationGroup="REGISTER" 
                            ErrorMessage='Format Email incorect'></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Image:
                    </td>
                    <td class="setup02">
                        <img src="JpegImage.aspx" />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Verify code:<span class="red">*</span>
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="txt_image" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txt_image"
                                SetFocusOnError="true" Display="None" ValidationGroup="FPASSWORD" runat="server"
                                ErrorMessage="Test Image Error"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="pdT10 C">
                        <asp:LinkButton CssClass="button" ID="tbn_submit" ValidationGroup="REGISTER" 
                            runat="server" onclick="tbn_submit_Click">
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
