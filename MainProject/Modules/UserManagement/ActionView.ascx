<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ActionView.ascx.cs" Inherits="UserManagement.ActionView" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
        return confirm(msg);
    } 
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Action info
        </h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
    <asp:FormView ID="fv_action" runat="server" DataSourceID="ODS_Actions" 
        DataKeyNames="ID" oniteminserted="fv_action_ItemInserted" 
                onitemdeleted="fv_action_ItemDeleted">
        <EditItemTemplate>
        <table>
            <tr>
                <td class="setup01">
                    Action Name:
                </td>
                <td class="setup02">
                    <asp:TextBox CssClass="inputtext" ID="NAMETextBox" runat="server" Text='<%# Bind("NAME") %>' />
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="NAMETextBox"
                        ErrorMessage="Action Name Is Not Null" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="setup01">
                    Category:
                </td>
                <td class="setup02">
                    <asp:TextBox CssClass="inputtext" ID="CATEGORYTextBox" runat="server" 
                    Text='<%# Bind("CATEGORY") %>' />
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="CATEGORYTextBox"
                        ErrorMessage="Category Is Not Null" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="setup01">
                    Acltype:
                </td>
                <td class="setup02">
                    <asp:TextBox CssClass="inputtext" ID="ACLTYPETextBox" runat="server" Text='<%# Bind("ACLTYPE") %>' />
                </td>
            </tr>
            <tr>
                <td class="setup01">
                    Created By:
                </td>
                <td class="setup02">
                    <asp:Label CssClass="inputtext" ID="CREATED_BYLabel" runat="server" Text='<%# UserManagement.UserUtility.BindUserName(Eval("CREATED_BY")) %>' />     
                </td>
            </tr>
            <%--<tr>
                <td class="setup01">
                    Date Entered:
                </td>
                <td class="setup02">
                    <asp:Label CssClass="inputtext" ID="DATE_ENTEREDLabel" runat="server" Text='<%# Bind("DATE_ENTERED","{0:dd/MM/yyyy}") %>' />
                </td>
            </tr>--%>
            <tr>
                <td class="setup01">
                    Modified User:
                </td>
                <td class="setup02">    
                    <asp:Label CssClass="inputtext" ID="MODIFIED_USER_IDLabel" runat="server" Text='<%# UserManagement.UserUtility.BindUserName(Eval("MODIFIED_USER_ID"))%>' />
                </td>
            </tr>
            <tr>
                <td class="setup01">
                    Date Modified:
                </td>
                <td class="setup02">
                    <asp:Label CssClass="inputtext" ID="DATE_MODIFIEDLabel" runat="server" Text='<%# DateTime.Now.ToString("dd/MM/yyyy")%>' />
                </td>
            </tr>
            <tr>
                <td class="setup01">
                    Date Modified UTC:
                </td>
                <td class="setup02">
                    <asp:Label CssClass="inputtext" ID="DATE_MODIFIED_UTCLabel" runat="server" Text='<%# DateTime.UtcNow.ToString("dd/MM/yyyy")%>'/>
                </td>
            </tr>
            <tr>
                <td colspan="2" class="pdT10 C">
                    <asp:LinkButton CssClass="button" ID="UpdateButton" runat="server" CausesValidation="True" 
                    CommandName="Update" Text="Update" ><span> Update</span></asp:LinkButton>
                &nbsp;<asp:LinkButton CssClass="button" ID="UpdateCancelButton" runat="server" 
                    CausesValidation="False" CommandName="Cancel" Text="Cancel" ><span> Cancel</span></asp:LinkButton>
                </td>
            </tr>
        </table>
        </EditItemTemplate>

        <InsertItemTemplate>
           <table>
                <tr>
                    <td class="setup01">
                        Action Name:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="NAMETextBox" runat="server" Text='<%# Bind("NAME") %>' />
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="NAMETextBox"
                        ErrorMessage="Action Name Is Not Null" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Category:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="CATEGORYTextBox" runat="server" Text='<%# Bind("CATEGORY") %>' />
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="CATEGORYTextBox"
                        ErrorMessage="Category Is Not Null" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Acltype:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="ACLTYPETextBox" runat="server" Text='<%# Bind("ACLTYPE") %>' />        
                    </td>
                </tr>
                <%--<tr>
                    <td class="setup01">
                        Created By:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="CREATED_BYLabel" runat="server" Text='<%# this.LoginID %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Date Entered:         
                    </td>
                    <td class="setup02">            
                        <asp:Label CssClass="inputtext" ID="DATE_ENTEREDTextBox" runat="server" Text='<%# DateTime.Now.ToString("dd/MM/yyyy")  %>' />
                    </td>
                </tr>--%>
                <%--<tr>
                    <td class="setup01">
                        Modified User:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="MODIFIED_USER_IDLabel" runat="server" Text='<%# Bind("MODIFIED_USER_ID") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Date Modified:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="DATE_MODIFIEDTextBox" runat="server" Text='<%# Bind("DATE_MODIFIED","{0:dd/MM/yyyy}") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Date Modified UTC:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" ID="DATE_MODIFIED_UTCTextBox" runat="server" Text='<%# Bind("DATE_MODIFIED_UTC","{0:dd/MM/yyyy}") %>' />
                    </td>
                </tr>--%>
                <tr>
                    <td colspan="2" class="pdT10 C">
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert"
                            CssClass="button"><span>Insert</span></asp:LinkButton>&nbsp;&nbsp;
                        <asp:HyperLink ID="DeleteButton" NavigateUrl='~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=ActionList' CssClass="button" runat="server" CausesValidation="False"><span>Cancel</span></asp:HyperLink>
                    </td>
                </tr>
           </table>
        </InsertItemTemplate>
        <ItemTemplate>
            <table>
                <tr>
                    <td class="setup01">
                        Action Name:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="NAMELabel" runat="server" Text='<%# Bind("NAME") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Category:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="CATEGORYLabel" runat="server" Text='<%# Bind("CATEGORY") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Acltype:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="ACLTYPELabel" runat="server" Text='<%# Bind("ACLTYPE") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Created By:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="CREATED_BYLabel" runat="server" Text='<%# UserManagement.UserUtility.BindUserName(Eval("CREATED_BY")) %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Date Entered:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="DATE_ENTEREDLabel" runat="server" Text='<%# Bind("DATE_ENTERED","{0:dd/MM/yyyy}") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Modified User:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="MODIFIED_USER_IDLabel" runat="server" Text='<%# UserManagement.UserUtility.BindUserName(Eval("MODIFIED_USER_ID"))%>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Date Modified:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="DATE_MODIFIEDLabel" runat="server" Text='<%# Bind("DATE_MODIFIED","{0:dd/MM/yyyy}") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">
                        Date Modified UTC:
                    </td>
                    <td class="setup02">
                        <asp:Label CssClass="inputtext" ID="DATE_MODIFIED_UTCLabel" runat="server" Text='<%# Bind("DATE_MODIFIED_UTC","{0:dd/MM/yyyy}") %>' />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="pdT10 C">
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit"
                            CssClass="button"><span>Edit</span></asp:LinkButton>&nbsp;&nbsp;
                         <asp:LinkButton ID="DeletetButton" runat="server" CausesValidation="True" CommandName="Delete"
                            CssClass="button" OnClientClick="return verify();"><span>Delete</span></asp:LinkButton>&nbsp;&nbsp;   

                       <%-- <asp:HyperLink ID="LinkButton1" CssClass="button"  
                        NavigateUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=ActionEntry&action={0}&ID={1}", "delete", Eval("ID"))%>' 
                        OnClientClick="return verify()" runat="server" >
                            <span>Delete</span>
                        </asp:HyperLink>&nbsp;&nbsp;--%>
                        <asp:HyperLink ID="HyperLink1" NavigateUrl='~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=ActionList' CssClass="button" runat="server" CausesValidation="False">
                            <span>Done</span>
                        </asp:HyperLink>
                    </td>
                </tr>
            </table>
        </ItemTemplate>
        
    </asp:FormView>
    <asp:ObjectDataSource ID="ODS_Actions" runat="server" 
        InsertMethod="Add" SelectMethod="GetActionId" 
        TypeName="UserManagement.BLC.UserMng_BLC_ACL_ACTIONS" 
        UpdateMethod="Update" OnInserting="ODS_Actions_Inserting" 
                onupdating="ODS_Actions_Updating" DeleteMethod="Delete">
        <DeleteParameters>
            <asp:Parameter Name="ID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="ACLACCESS" Type="Int32" />
            <asp:Parameter Name="ACLTYPE" Type="String" />
            <asp:Parameter Name="CATEGORY" Type="String" />
            <asp:Parameter Name="CREATED_BY" Type="Int32" />
            <asp:Parameter Name="DELETED" Type="Boolean" />
            <asp:Parameter Name="NAME" Type="String" />
        </InsertParameters>
        <SelectParameters>
            <asp:QueryStringParameter Name="ID" QueryStringField="ID" Type="Int32" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ID" Type="Int32" />
            <asp:Parameter Name="ACLTYPE" Type="String" />
            <asp:Parameter Name="CATEGORY" Type="String" />
            <asp:Parameter Name="MODIFIED_USER_ID" Type="Int32" />
            <asp:Parameter Name="NAME" Type="String" />
        </UpdateParameters>
    </asp:ObjectDataSource>
        </div>
    </div>
</div>
