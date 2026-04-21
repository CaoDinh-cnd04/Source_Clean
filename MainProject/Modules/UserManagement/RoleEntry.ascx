<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="RoleEntry.ascx.cs" Inherits="UserManagement.RoleEntry" %>

<div class="sb-box">
    <div class="header">
        <h3>
            Role info</h3>
        <asp:HyperLink CssClass="button small" ID="lnkLinkRoleAction"  runat="server">
        <span>Set Action</span></asp:HyperLink>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <asp:FormView ID="frmBlogCate" CellPadding="0" runat="server" DataSourceID="objBLC"
                onupdating="frmBlogCate_ItemUpdating" OnItemInserted="frmBlogCate_ItemInserted"
                OnItemInserting="frmBlogCate_ItemInserting" OnItemDeleted="frmBlogCate_ItemDeleted">
                <ItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Name
                            </td>
                            <td class="setup02">
                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("Name") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Create by
                            </td>
                            <td class="setup02">
                                <asp:Label ID="CREATED_BYLabel" runat="server" Text='<%# UserManagement.UserUtility.BindUserName(Eval("CREATED_BY")) %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Modified by
                            </td>
                            <td class="setup02">
                                <asp:Label ID="Label1" runat="server" Text='<%# UserManagement.UserUtility.BindUserName(Eval("MODIFIED_USER_ID")) %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Date modified
                            </td>
                            <td class="setup02">
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("DATE_MODIFIED") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Description
                            </td>
                            <td class="setup02">
                                <asp:Label ID="Label4" runat="server" Text='<%# Bind("DESCRIPTION") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit"
                                    Text="Edit" CssClass="button"><span>Edit</span></asp:LinkButton>
                                &nbsp;<asp:LinkButton ID="DeleteButton" OnClientClick="return confirm('Do you want delete this item?');"
                                    runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" CssClass="button"><span>Delete</span></asp:LinkButton>
                                &nbsp; <a href='<%=this.ListLink %>' class="button"><span>Cancel</span></a>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
                <EditItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Name
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtTitle" CssClass="inputtext medium" runat="server" Text='<%# Bind("NAME") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ValidationGroup="Edit" runat="server"
                                    ErrorMessage="Input name" ControlToValidate="txtTitle">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Description
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="TextBox2" CssClass="input_textarea medium" TextMode="MultiLine"
                                    runat="server" Text='<%# Bind("DESCRIPTION") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" ValidationGroup="Edit" runat="server" CausesValidation="True"
                                    CommandName="Update" Text="Edit" CssClass="button"><span>Update</span></asp:LinkButton>
                                &nbsp;<asp:LinkButton ID="DeleteButton" OnClientClick="return confirm('Do you want delete this item?');"
                                    runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="button"><span>Delete</span></asp:LinkButton>
                                &nbsp; <a href='<%=this.ListLink %>' class="button"><span>Cancel</span></a>
                            </td>
                        </tr>
                    </table>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Name
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="NAMETextBox" CssClass="inputtext medium" runat="server" Text='<%# Bind("NAME") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ValidationGroup="REGIS"
                                    runat="server" ErrorMessage="Input name" ControlToValidate="NAMETextBox">
                                </asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Description
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="DESCRIPTIONTextBox" TextMode="MultiLine" CssClass="input_textarea medium"
                                    runat="server" Text='<%# Bind("DESCRIPTION") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" runat="server" ValidationGroup="REGIS" CausesValidation="True"
                                    CommandName="Insert" Text="Edit" CssClass="button"><span>Insert</span></asp:LinkButton>
                                &nbsp; <a href='<%=this.ListLink %>' class="button"><span>Cancel</span></a>
                            </td>
                        </tr>
                    </table>
                </InsertItemTemplate>
            </asp:FormView>
            <asp:ObjectDataSource ID="objBLC" runat="server" DeleteMethod="Delete" InsertMethod="Add"
                SelectMethod="GetRoles_byId" TypeName="UserManagement.BLC.UserMng_BLC_ACL_ROLES"
                UpdateMethod="Update" OnInserting="objBLC_Inserting" OnUpdating="objBLC_Updating">
                <DeleteParameters>
                    <asp:QueryStringParameter QueryStringField="ID" Name="ID" Type="Int32" />
                </DeleteParameters>
                <SelectParameters>
                    <asp:QueryStringParameter Name="ID" QueryStringField="ID" Type="Int32" DefaultValue="1" />
                </SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="CREATED_BY" Type="Int32" />
                    <asp:Parameter Name="DESCRIPTION" Type="String" />
                    <asp:Parameter Name="NAME" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:QueryStringParameter Name="ID" QueryStringField="ID" Type="Int32" DefaultValue="0" />
                    <asp:Parameter Name="DESCRIPTION" Type="String" />
                    <asp:Parameter Name="MODIFIED_USER_ID" Type="Int32" />
                    <asp:Parameter Name="NAME" Type="String" />
                </UpdateParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
</div>
