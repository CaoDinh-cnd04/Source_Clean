<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TConfigEntry.ascx.cs"
    Inherits="UserMng.TConfigEntry" %>
<div class="sb-box">
    <div class="header">
        <h3>
            Config info</h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <asp:FormView ID="frmBlogCate" CellPadding="0" runat="server" DataSourceID="objBLC"
                onupdating="frmBlogCate_ItemUpdating" OnItemInserted="frmBlogCate_ItemInserted"
                OnItemInserting="frmBlogCate_ItemInserting" OnItemDeleted="frmBlogCate_ItemDeleted"
                OnDataBound="frmBlogCate_DataBound">
                <ItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Config Name:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblConfigName" runat="server" Text='<%# Bind("ConfigName") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Config Value:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblConfigValue" runat="server" Text='<%# Bind("ConfigValue") %>' />
                            </td>
                        </tr>
                        <tr style='<%# "display:"+Style_Admin() %>' >
                            <td class="setup01">
                                Config Type:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblConfigType" runat="server" Text='<%# Bind("ConfigType") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit"
                                    Text="Edit" CssClass="button"><span>Edit</span></asp:LinkButton>
                                &nbsp;<asp:LinkButton ID="DeleteButton" OnClientClick='return confirm("Do you want delete this item?");'
                                    runat="server" CausesValidation="False" style='<%# "display:"+Style_Admin() %>' CommandName="Delete" Text="Delete" CssClass="button"><span>Delete</span></asp:LinkButton>
                                &nbsp; <a href='<%=this.ListLink %>' class="button"><span>Close</span></a>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
                <EditItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Config Name:
                            </td>
                            <td class="setup02">
                                
                                <asp:Label ID="lblConfigName" runat="server" Text='<%# Bind("ConfigName") %>' />
                                 </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Config Value:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtConfigValue" MaxLength="550" CssClass="inputtext medium" runat="server"
                                    Text='<%# Bind("ConfigValue") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtConfigValue"
                                    SetFocusOnError="true" Display="None" ValidationGroup="Edit" runat="server" ErrorMessage='Please enter Config Value field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr style='<%# "display:"+Style_Admin() %>'>
                            <td class="setup01">
                                Config Type:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtConfigType" MaxLength="150" CssClass="inputtext medium" runat="server"
                                    Text='<%# Bind("ConfigType") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtConfigType"
                                    SetFocusOnError="true" Display="None" ValidationGroup="Edit" runat="server" ErrorMessage='Please enter Config Value Type'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" ValidationGroup="Edit" runat="server" CausesValidation="True"
                                    CommandName="Update" Text="Edit" CssClass="button"><span>Update</span></asp:LinkButton>
                                &nbsp; <a href='<%=this.ListLink %>' class="button"><span>Close</span></a>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="Edit"
                                    ID="ValidationSummary2" runat="server" />
                            </td>
                        </tr>
                    </table>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Config Name:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtConfigName" MaxLength="150" CssClass="inputtext medium" runat="server"
                                    Text='<%# Bind("ConfigName") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtConfigName"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REG" runat="server" ErrorMessage='Please enter Config Name field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Config Value:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtConfigValue" MaxLength="550" CssClass="inputtext medium" runat="server"
                                    Text='<%# Bind("ConfigValue") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtConfigValue"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REG" runat="server" ErrorMessage='Please enter Config Value field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Config Type:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtConfigType" MaxLength="150" CssClass="inputtext medium" runat="server"
                                    Text='<%# Bind("ConfigType") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtConfigType"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REG" runat="server" ErrorMessage='Please enter Config Value Type'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" runat="server" ValidationGroup="REG" CausesValidation="True"
                                    CommandName="Insert" Text="Edit" CssClass="button"><span>Insert</span></asp:LinkButton>
                                &nbsp;<a href="<%=this.ListLink %>" class="button"><span>Close</span></a>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REG"
                                    ID="ValidationSummary2" runat="server" />
                            </td>
                        </tr>
                    </table>
                </InsertItemTemplate>
            </asp:FormView>
            <asp:ObjectDataSource ID="objBLC" runat="server" DeleteMethod="Delete" InsertMethod="Create"
                SelectMethod="GetTConfig_byId" TypeName="UserManagement.BLC.UserMng_BLC_TConfig"
                UpdateMethod="Update" OnInserting="objBLC_Inserting" OnUpdating="objBLC_Updating">
                <DeleteParameters>
                    <asp:QueryStringParameter QueryStringField="ConfigID" Name="ConfigID" Type="Int32" />
                </DeleteParameters>
                <SelectParameters>
                    <asp:QueryStringParameter Name="ConfigID" QueryStringField="ConfigID" Type="Int32"
                        DefaultValue="1" />
                </SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="ConfigName" Type="String" />
                    <asp:Parameter Name="ConfigValue" Type="String" />
                    <asp:Parameter Name="ConfigType" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:QueryStringParameter Name="ConfigID" QueryStringField="ConfigID" Type="Int32"
                        DefaultValue="0" />
                    <asp:Parameter Name="ConfigName" Type="String" />
                    <asp:Parameter Name="ConfigValue" Type="String" />
                    <asp:Parameter Name="ConfigType" Type="String" />
                </UpdateParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
</div>
