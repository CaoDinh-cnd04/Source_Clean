<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CustomerTypeEntry.ascx.cs" Inherits="MainProject.UserControl.CustomerTypeEntry" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    } 
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Customer Type Info
        </h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <asp:FormView ID="fv_customer" runat="server" DataSourceID="ODS_CustomerType" 
                onitemdeleted="fv_customer_ItemDeleted" 
                oniteminserted="fv_customer_ItemInserted" DataKeyNames="CustomerTypeID" 
                ondatabound="fv_customer_DataBound" >
                <EditItemTemplate>
                    <table>
                        <tr>
                            <td class="setup01">
                                Customer Type Name:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="CustomerTypeNameTextBox" runat="server"  CssClass="inputtext"
                                Text='<%# Bind("CustomerTypeName") %>' MaxLength="50" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="CustomerTypeNameTextBox"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                    ErrorMessage='Please enter Customer Type Name field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Parent Customer Type:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList ID="ddlParenttCusType" CssClass="select" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Zuellig Code:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtZuelligCode" runat="server"  CssClass="inputtext"
                                Text='<%# Bind("ZuelligCode") %>' MaxLength="50" />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                KimDo Code:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtKimDoCode" runat="server"  CssClass="inputtext"
                                Text='<%# Bind("KimDoCode") %>' MaxLength="50" />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Servier Code:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtServierCode" runat="server"  CssClass="inputtext"
                                Text='<%# Bind("ServierCode") %>' MaxLength="1028" />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:LinkButton CssClass="button" ID="UpdateButton" runat="server" CausesValidation="True" 
                                    CommandName="Update" Text="Update" ValidationGroup="REGISTER"><span> Update</span></asp:LinkButton>
                            &nbsp;<asp:LinkButton CssClass="button" ID="UpdateCancelButton" runat="server" 
                                CausesValidation="False" CommandName="Cancel" Text="Cancel" ><span> Close</span></asp:LinkButton>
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
                            <td class="setup01">
                                Customer Type Name:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="CustomerTypeNameTextBox" runat="server" 
                                Text='<%# Bind("CustomerTypeName") %>' MaxLength="50" CssClass="inputtext" Width="200px" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="CustomerTypeNameTextBox"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                    ErrorMessage='Please enter Customer Type Name field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Zuellig Code:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtZuelligCode" runat="server" Width="200px"  CssClass="inputtext"
                                Text='<%# Bind("ZuelligCode") %>' MaxLength="50" />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                KimDo Code:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtKimDoCode" runat="server" Width="200px" CssClass="inputtext"
                                Text='<%# Bind("KimDoCode") %>' MaxLength="50" />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Servier Code:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtServierCode" runat="server" Width="200px"  CssClass="inputtext"
                                Text='<%# Bind("ServierCode") %>' MaxLength="1028" />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert"
                                    CssClass="button" ValidationGroup="REGISTER"><span>Insert</span></asp:LinkButton>&nbsp;&nbsp;
                                <asp:HyperLink ID="InsertCancelButton" NavigateUrl='/RenderMain.aspx?muid=CustomerType' CssClass="button" runat="server"
                                 CausesValidation="False"><span>Close</span></asp:HyperLink>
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
                <ItemTemplate>
                    <table>
                        <tr>
                            <td class="setup01">
                                Customer Type Name:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="CustomerTypeNameLabel" runat="server" 
                                            Text='<%# Bind("CustomerTypeName") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Zuellig Code:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblzue" runat="server" 
                                Text='<%# Bind("ZuelligCode") %>'  />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                KimDo Code:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblkimdi" runat="server" 
                                Text='<%# Bind("KimDoCode") %>'  />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Servier Code:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblservier" runat="server" 
                                Text='<%# Bind("ServierCode") %>'/>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C pdL10">
                                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit"
                                    CssClass="button"><span>Edit</span></asp:LinkButton>&nbsp;&nbsp;
                                 <asp:LinkButton ID="DeletetButton" runat="server" CausesValidation="True" CommandName="Delete"
                                    CssClass="button" OnClientClick="return verify();"><span>Delete</span></asp:LinkButton>&nbsp;&nbsp;   
                                <asp:HyperLink ID="HyperLink1" NavigateUrl='/RenderMain.aspx?muid=CustomerType' CssClass="button" runat="server" CausesValidation="False">
                                    <span>Close</span>
                                </asp:HyperLink>
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>

            </asp:FormView>
            <asp:ObjectDataSource ID="ODS_CustomerType" runat="server" 
                DeleteMethod="Delete" InsertMethod="Create" SelectMethod="GetTCustomerType_byId" 
                TypeName="MainProject.BLC.MainProject_BLC_TCustomerType" UpdateMethod="Update" 
                ondeleting="ODS_CustomerType_Deleting" 
                onupdating="ODS_CustomerType_Updating">
                <DeleteParameters>
                    <asp:Parameter Name="CustomerTypeID" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="CustomerTypeName" Type="String" />
                    <asp:Parameter Name="ZuelligCode" Type="String" />
                    <asp:Parameter Name="KimDoCode" Type="String" />
                    <asp:Parameter Name="ServierCode" Type="String" />
                </InsertParameters>
                <SelectParameters>
                    <asp:QueryStringParameter Name="CustomerTypeID" QueryStringField="ID" 
                        Type="Int32" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="CustomerTypeName" Type="String" />
                    <asp:Parameter Name="ParentID" Type="Int32" />
                    <asp:QueryStringParameter Name="CustomerTypeID" QueryStringField="ID" Type="Int32" />
                    <asp:Parameter Name="ZuelligCode" Type="String" />
                    <asp:Parameter Name="KimDoCode" Type="String" />
                    <asp:Parameter Name="ServierCode" Type="String" />
                </UpdateParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
</div>