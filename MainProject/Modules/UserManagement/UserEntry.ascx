<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="UserEntry.ascx.cs" Inherits="UserManagement.UserEntry" %>

<script language="JAVASCRIPT" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
        //all we have to do is return the return value of the confirm() method
        return confirm(msg);
    }
</script>

<div class="sb-box">
    <div class="header">
        <h3>Thông tin User</h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <asp:FormView ID="frmBlogCate" CellPadding="0" runat="server" DataSourceID="objBLC"
                OnItemInserting="frmBlogCate_ItemInserting"
                OnItemInserted="frmBlogCate_ItemInserted"
                OnItemUpdating="frmBlogCate_ItemUpdating1"
                OnItemUpdated="frmBlogCate_ItemUpdated"
                OnItemDeleted="frmBlogCate_ItemDeleted"
                OnDataBound="frmBlogCate_DataBound">
                <ItemTemplate>
                    <table>
                        <tr>
                            <td class="setup01">Tên đăng nhập
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="USER_NAMETextBox" runat="server" Text='<%# Bind("USER_NAME") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Tên
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="FIRST_NAMETextBox" runat="server" Text='<%# Bind("FIRST_NAME") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Họ
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="LAST_NAMETextBox" runat="server" Text='<%# Bind("LAST_NAME") %>' />
                            </td>
                        </tr>
                          <tr class="hidden">
                            <td class="setup01">
                                Loại
                            </td>
                            <td class="setup02">
                                <%--<asp:DropDownList CssClass="select" ID="dl_loai" runat="server">
                                </asp:DropDownList>--%>
                                 <asp:Label CssClass="inputtext" ID="USER_PREFERENCESTextBox" runat="server" Text='' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">CMND
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="CMNDTextBox" runat="server" Text='<%# Bind("PHONE_OTHER") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Mật khẩu
                            </td>
                            <td class="setup02">
                                <a href='ChangePassword.aspx?id=<%# Eval("ID") %>'>Đổi mật khẩu </a>.
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Điện thoại
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="PHONE_HOMETextBox" runat="server" Text='<%# Bind("PHONE_HOME") %>' />
                            </td>
                        </tr>
                         <tr>
                            <td class="setup01">Ngày sinh
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="PHONE_MOBILETextBox" runat="server" Text='<%# Bind("PHONE_MOBILE") %>' />
                            </td>
                        </tr>
                           <tr>
                            <td class="setup01">Địa chỉ
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="ADDRESS_STATETextBox" runat="server" Text='<%# Bind("ADDRESS_STATE") %>' />
                            </td>
                        </tr>
                         <tr class="hidden">
                            <td class="setup01">Ngày vào làm
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="PHONE_WORKTextBox" runat="server" Text='<%# Bind("PHONE_WORK") %>' />
                            </td>
                        </tr>
                         <tr class="hidden">
                            <td class="setup01">Ngày nghỉ
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="EMPLOYEE_STATUSTextBox" runat="server" Text='<%# Bind("EMPLOYEE_STATUS") %>' />
                            </td>
                        </tr>
                          <tr  class="hidden">
                            <td class="setup01">
                               Trạng thái làm việc
                            </td>
                            <td class="setup02">
                               <%--<asp:DropDownList CssClass="select" ID="dl_trangthai" runat="server">
                                      <asp:ListItem Text="Đang làm" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Đã nghỉ" Value="2"></asp:ListItem>
                                </asp:DropDownList>--%>
                                 <asp:Label CssClass="inputtext" ID="DEFAULT_TEAMTextBox" runat="server" Text='' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Fax
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="PHONE_FAXTextBox" runat="server" Text='<%# Bind("PHONE_FAX") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Email
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="EMAIL1TextBox" runat="server" Text='<%# Bind("EMAIL1") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Mail User
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="MAIL_SMTPUSERTextBox" runat="server" Text='<%# Bind("MAIL_SMTPUSER") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Street
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="Label1" runat="server" Text='<%# Bind("ADDRESS_STREET") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Country
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="Label2" runat="server" Text='<%# Bind("ADDRESS_COUNTRY") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="False" CommandName="Edit"
                                    CssClass="button"><span>Sửa</span></asp:LinkButton>&nbsp;&nbsp;
                                <asp:LinkButton ID="btnDelete" CssClass="button"
                                    CausesValidation="True" CommandName="Delete"
                                    OnClientClick="return verify()" runat="server"><span>Xoá</span></asp:LinkButton>&nbsp;&nbsp;
                                <asp:HyperLink ID="btnDone" NavigateUrl='~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserList'
                                    CssClass="button" runat="server" CausesValidation="False"><span>Về danh sách</span></asp:HyperLink>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
                <EditItemTemplate>
                    <table>
                        <tr>
                            <td class="setup01">Tên đăng nhập
                            </td>
                            <td class="setup02">
                                <asp:Label CssClass="inputtext" ID="USER_NAMETextBox" runat="server" Text='<%# Eval("USER_NAME") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Tên
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="FIRST_NAMETextBox" runat="server" Text='<%# Bind("FIRST_NAME") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Họ
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="LAST_NAMETextBox" runat="server" Text='<%# Bind("LAST_NAME") %>' />
                            </td>
                        </tr>
                         <tr>
                            <td class="setup01">Loại
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_loai" runat="server">
                                      <asp:ListItem Text="Chính thức" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Partime" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Thực tập" Value="3"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">CMND
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="CMNDTextBox" runat="server" Text='<%# Bind("PHONE_OTHER") %>' />
                            </td>
                        </tr>

                          <tr>
                            <td class="setup01">Ngày sinh
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_MOBILETextBox" runat="server" Text='<%# Bind("PHONE_MOBILE") %>' />
                            </td>
                        </tr>
                           <tr>
                            <td class="setup01">Địa chỉ thường trú
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="ADDRESS_STATETextBox" runat="server" Text='<%# Bind("ADDRESS_STATE") %>' />
                            </td>
                        </tr>
                         <tr>
                            <td class="setup01">Ngày vào làm
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_WORKTextBox" runat="server" Text='<%# Bind("PHONE_WORK") %>' />
                            </td>
                        </tr>
                         <tr>
                            <td class="setup01">Ngày nghỉ
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="EMPLOYEE_STATUSTextBox" runat="server" Text='<%# Bind("EMPLOYEE_STATUS") %>' />
                            </td>
                        </tr>
                          <tr >
                            <td class="setup01">
                               Trạng thái làm việc
                            </td>
                            <td class="setup02">
                               <asp:DropDownList CssClass="select" ID="dl_trangthai" runat="server">
                                      <asp:ListItem Text="Đang làm" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Đã nghỉ" Value="2"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Điện thoại
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_HOMETextBox" runat="server" Text='<%# Bind("PHONE_HOME") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Fax
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_FAXTextBox" runat="server" Text='<%# Bind("PHONE_FAX") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Email
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="EMAIL1TextBox" runat="server" Text='<%# Bind("EMAIL1") %>' />
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="EMAIL1TextBox"
                                    ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" runat="server"
                                    Display="None" SetFocusOnError="true" ValidationGroup="REGISTER" ErrorMessage='Format Email incorect'></asp:RegularExpressionValidator>
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Street
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="ADDRESS_STREETTextBox" runat="server" Text='<%# Bind("ADDRESS_STREET") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Country
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="ADDRESS_COUNTRYTextBox" runat="server" Text='<%# Bind("ADDRESS_COUNTRY") %>' />
                            </td>
                        </tr>

                        <tr style='<%#roleAdmin()%>'>
                            <td class="setup01" id="role_isAdmin1" runat="Server">Is Admin
                            </td>
                            <td class="setup02" id="role_isAdmin2" runat="Server">
                                <asp:CheckBox ID="CB_IsAdmin" runat="server" />
                            </td>
                        </tr>
                        <tr class="hidden1">
                            <td class="setup01" id="role_isAdminDelegate1" runat="Server">Kế toán
                            </td>
                            <td class="setup02" id="role_isAdminDelegate2" runat="Server">
                                <asp:CheckBox ID="CB_IsAdminDelegate" runat="server" />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Trạng thái
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_Edit_Status" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr style="display:none">
                            <td class="setup01">Cửa hàng
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_cua_hang" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:LinkButton ID="UpdateButton" runat="server" ValidationGroup="REGISTER" CausesValidation="True" CommandName="Update"
                                    CssClass="button"><span> Lưu</span></asp:LinkButton>&nbsp;&nbsp;
                                <asp:HyperLink ID="btnCancel" NavigateUrl='~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserList'
                                    CssClass="button" runat="server" CausesValidation="False"><span>Về danh sách</span></asp:HyperLink>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REGISTER"
                                    ID="ValidationSummary2" runat="server" />
                            </td>
                        </tr>
                    </table>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <table>
                        <tr>
                            <td class="setup01">Tên đăng nhập<span class="red">*</span>
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="USER_NAMETextBox" runat="server" Text='<%# Bind("USER_NAME") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="USER_NAMETextBox"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                    ErrorMessage='Please enter username field'></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="USER_NAMETextBox"
                                    ValidationExpression="^[a-zA-Z0-9_.]{5,20}$" runat="server" Display="None" SetFocusOnError="true"
                                    ValidationGroup="REGISTER" ErrorMessage='Please type username field again, can not use spectial char and length must in 5 to 20 character'></asp:RegularExpressionValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Mật khẩu<span class="red">*</span>
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" TextMode="Password" ID="USER_PASSWORDTextBox" runat="server"
                                    Text='<%# Bind("USER_PASSWORD") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="USER_PASSWORDTextBox"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                    ErrorMessage='Please enter password field'></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator5" ControlToValidate="USER_PASSWORDTextBox"
                                    ValidationExpression="^[a-zA-Z0-9_]{6,20}$" runat="server" Display="None" SetFocusOnError="true"
                                    ValidationGroup="REGISTER" ErrorMessage='Please type password field again, can not use spectial char and length must in 6 to 20 character'></asp:RegularExpressionValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Tên
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="FIRST_NAMETextBox" runat="server" Text='<%# Bind("FIRST_NAME") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Họ
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="LAST_NAMETextBox" runat="server" Text='<%# Bind("LAST_NAME") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Loại
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_loai" runat="server">
                                    <asp:ListItem Text="Chính thức" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Partime" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Thực tập" Value="3"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">CMND
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="CMNDTextBox" runat="server" Text='<%# Bind("PHONE_OTHER") %>' />
                            </td>
                        </tr>
                          <tr>
                            <td class="setup01">Ngày sinh
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_MOBILETextBox" runat="server" Text='<%# Bind("PHONE_MOBILE") %>' />
                            </td>
                        </tr>
                         <tr>
                            <td class="setup01">Địa chỉ thường trú
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="ADDRESS_STATETextBox" runat="server" Text='<%# Bind("ADDRESS_STATE") %>' />
                            </td>
                        </tr>
                         <tr>
                            <td class="setup01">Ngày vào làm
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_WORKTextBox" runat="server" Text='<%# Bind("PHONE_WORK") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Ngày nghỉ
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="EMPLOYEE_STATUSTextBox" runat="server" Text='<%# Bind("EMPLOYEE_STATUS") %>' />
                            </td>
                        </tr>
                          <tr >
                            <td class="setup01">
                                Trạng thái làm việc
                            </td>
                            <td class="setup02">
                               <asp:DropDownList CssClass="select" ID="dl_trangthai" runat="server">
                                      <asp:ListItem Text="Đang làm" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Đã nghỉ" Value="2"></asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Điện thoại
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_HOMETextBox" runat="server" Text='<%# Bind("PHONE_HOME") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Fax
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="PHONE_FAXTextBox" runat="server" Text='<%# Bind("PHONE_FAX") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">Email
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="EMAIL1TextBox" runat="server" Text='<%# Bind("EMAIL1") %>' />
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="EMAIL1TextBox"
                                    ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" runat="server"
                                    Display="None" SetFocusOnError="true" ValidationGroup="REGISTER" ErrorMessage='Format Email incorect'></asp:RegularExpressionValidator>
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Street
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="ADDRESS_STREETTextBox" runat="server" Text='<%# Bind("ADDRESS_STREET") %>' />
                            </td>
                        </tr>
                        <tr class="hidden">
                            <td class="setup01">Country
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" ID="ADDRESS_COUNTRYTextBox" runat="server" Text='<%# Bind("ADDRESS_COUNTRY") %>' />
                            </td>
                        </tr>
                        <tr style="display:none">
                            <td class="setup01">Cửa hàng
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_cua_hang" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:LinkButton ID="InsertButton" ValidationGroup="REGISTER" runat="server" CausesValidation="True"
                                    CommandName="Insert" CssClass="button"><span>Tạo mới</span></asp:LinkButton>&nbsp;&nbsp;
                                <asp:HyperLink ID="DeleteButton" NavigateUrl='~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserList'
                                    CssClass="button" runat="server" CausesValidation="False"><span>Về danh sách</span></asp:HyperLink>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REGISTER"
                                    ID="ValidationSummary2" runat="server" />
                            </td>
                        </tr>
                    </table>
                </InsertItemTemplate>
            </asp:FormView>
            <asp:ObjectDataSource ID="objBLC" runat="server" DeleteMethod="Delete" InsertMethod="Add"
                SelectMethod="GetUser_byId"
                TypeName="UserManagement.BLC.UserMng_BLC_Users" UpdateMethod="Update"
                OnInserting="objBLC_Inserting" OnUpdating="objBLC_Updating">
                <DeleteParameters>
                    <asp:QueryStringParameter QueryStringField="ID" Name="ID" Type="Int32" />
                </DeleteParameters>
                <SelectParameters>
                    <asp:QueryStringParameter Name="ID" QueryStringField="ID" Type="Int32" DefaultValue="1" />
                </SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="USER_NAME" Type="String" />
                    <asp:Parameter Name="USER_PASSWORD" Type="String" />
                    <asp:Parameter Name="STATUS" Type="String" />
                    <asp:Parameter Name="PHONE_HOME" Type="String" />
                    <asp:Parameter Name="PHONE_FAX" Type="String" />
                    <asp:Parameter Name="LAST_NAME" Type="String" />
                    <asp:Parameter Name="FIRST_NAME" Type="String" />
                    <asp:Parameter Name="ADDRESS_CITY" Type="String" />
                    <asp:Parameter Name="ADDRESS_COUNTRY" Type="String" />
                    <asp:Parameter Name="ADDRESS_STREET" Type="String" />
                    <asp:Parameter Name="CREATED_BY" Type="Int32" />
                    <asp:Parameter Name="EMAIL1" Type="String" />
                    <asp:Parameter Name="USER_PREFERENCES" Type="Int32" />
                    <asp:Parameter Name="PHONE_OTHER" Type="String" />
                    <asp:Parameter Name="PHONE_MOBILE" Type="String" />
                    <asp:Parameter Name=ADDRESS_STATE Type="String" />
                    <asp:Parameter Name="PHONE_WORK" Type="String" />
                    <asp:Parameter Name="EMPLOYEE_STATUS" Type="String" />
                    <asp:Parameter Name="DEFAULT_TEAM" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:QueryStringParameter Name="ID" QueryStringField="ID" Type="Int32" />
                    <asp:Parameter Name="STATUS" Type="String" />
                    <asp:Parameter Name="PHONE_HOME" Type="String" />
                    <asp:Parameter Name="PHONE_FAX" Type="String" />
                    <asp:Parameter Name="LAST_NAME" Type="String" />
                    <asp:Parameter Name="FIRST_NAME" Type="String" />
                    <asp:Parameter Name="ADDRESS_CITY" Type="String" />
                    <asp:Parameter Name="ADDRESS_COUNTRY" Type="String" />
                    <asp:Parameter Name="ADDRESS_STREET" Type="String" />
                    <asp:Parameter Name="CREATED_BY" Type="Int32" />
                    <asp:Parameter Name="EMAIL1" Type="String" />
                    <asp:Parameter Name="IS_ADMIN_DELEGATE" Type="Boolean" />
                    <asp:Parameter Name="IS_ADMIN" Type="Boolean" />
                    <asp:Parameter Name="MODIFIED_USER_ID" Type="Int32" />
                    <asp:Parameter Name="USER_PREFERENCES" Type="Int32" />
                    <asp:Parameter Name="PHONE_OTHER" Type="String" />
                    <asp:Parameter Name="PHONE_MOBILE" Type="String" />
                    <asp:Parameter Name=ADDRESS_STATE Type="String" />
                    <asp:Parameter Name="PHONE_WORK" Type="String" />
                    <asp:Parameter Name="EMPLOYEE_STATUS" Type="String" />
                    <asp:Parameter Name="DEFAULT_TEAM" Type="Int32" />
                </UpdateParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
</div>
<asp:Label ID="lblMessage" ForeColor="Transparent" runat="server" Text="Label"></asp:Label>
