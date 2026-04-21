<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TRegionEntry.ascx.cs"
    Inherits="MainProject.TRegionEntry" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<script type="text/javascript">
    function ShowPopupRegion() {
        var url = "/Renderpopup.aspx?muid=Region_FM_Detail_List&RegionID=<%=this.RegionID%>";
        window.open(url, "ChooseRegion", "menubar=no,width=900,height=500,scrollbars=yes");
        return false;
    }
    function ReloadRegionFM() {
        var btnRegionFM = document.getElementById('<%=btnRegionFM.ClientID %>');
        btnRegionFM.click();

    }
</script>
<asp:Button ID="btnRegionFM" Style="display: none;" runat="server" Text="" OnClick="btnRegionFM_Click" />
<div class="sb-box">
    <div class="header">
        <h3>
            TRegion info</h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <script type="text/javascript">
                function validateChooseDropList(oSrc, args) {
                    args.IsValid = (args.Value != '0');
                }
            </script>
            <asp:FormView ID="frmBlogCate" CellPadding="0" runat="server" DataSourceID="objBLC"
                OnItemInserted="frmBlogCate_ItemInserted"
                OnItemInserting="frmBlogCate_ItemInserting" OnItemDeleted="frmBlogCate_ItemDeleted"
                OnDataBound="frmBlogCate_DataBound" 
                onitemupdating="frmBlogCate_ItemUpdating">
                <ItemTemplate>
                    <table border="0">
                        <tr>
                            <td class="setup01">
                                Region ID:
                            </td>
                            <td class="setup02">
                                <asp:Label ID="Label1" runat="server" Text='<%# EvalRegionID() %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Region
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblRegionName" runat="server" Text='<%# Bind("RegionName") %>' />
                            </td>
                        </tr>
                        <%--<tr>
                            <td class="setup01">
                                Parent I D
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblParentID" runat="server" Text='<%# Bind("ParentID") %>' />
                            </td>
                        </tr>--%>
                        <tr>
                            <td class="setup01">
                                Field Sales Manager
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblFMID" runat="server" Text='<%#EvalFM(Eval("FMID")) %>' />
                            </td>
                        </tr>
                        <tr style="display:none;">
                            <td class="setup01">
                                Sort Order
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblSortOrder" runat="server" Text='<%# Bind("SortOrder") %>' />
                            </td>
                        </tr>
                        <tr  style="display:none;">
                            <td class="setup01">
                                Status
                            </td>
                            <td class="setup02">
                                <asp:Label ID="lblStatus" runat="server" Text='<%# Bind("Status") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit"
                                    Text="Edit" CssClass="button"><span>Edit</span></asp:LinkButton>
                                &nbsp;<asp:LinkButton ID="DeleteButton" OnClientClick='return confirm("Do you want delete this item?");'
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
                                Region ID
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtOldRegionID" MaxLength="9" CssClass="inputtext medium" runat="server"
                                    Text="" />
                                <ajaxtoolkit:filteredtextboxextender id="FilteredTextBoxExtender1"
                                    runat="server" targetcontrolid="txtOldRegionID" filtertype="Numbers">
                                </ajaxtoolkit:filteredtextboxextender>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtOldRegionID"
                                    SetFocusOnError="true" Display="None" ValidationGroup="Edit" runat="server"
                                    ErrorMessage='Please enter Region ID field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Region Name
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtRegionName" CssClass="inputtext medium" runat="server" Text='<%# Bind("RegionName") %>' />
                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtRegionName"
                                    SetFocusOnError="true" Display="None" ValidationGroup="Edit" runat="server"
                                    ErrorMessage='Please enter Region Name field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Field Sales Manager
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="ddl_employee" runat="server" Enabled="false">
                                </asp:DropDownList>
                                &nbsp;
                                <asp:LinkButton Width="100px" runat="server" CssClass="button small" ID="LinkButton1"
                                    OnClientClick='return ShowPopupRegion();'><span>Region FM Detail</span></asp:LinkButton>
                                <asp:CustomValidator ID="CustomValidator1" runat="server" ValidationGroup="Edit"
                                    ControlToValidate="ddl_employee" ErrorMessage="Choose Field Sales Manager" ClientValidationFunction="validateChooseDropList"></asp:CustomValidator>

                                
                            </td>
                        </tr>
                        <tr  style="display:none;">
                            <td class="setup01">
                                Sort Order
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtSortOrder" CssClass="inputtext medium" runat="server" Text='<%# Bind("SortOrder") %>' />
                            </td>
                        </tr>
                        <tr style="display:none;">
                            <td class="setup01">
                                Status
                            </td>
                            <td class="setup02">
                                <asp:DropDownList ID="ddlStatus" CssClass="select" Width="120px" runat="server" />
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
                                Region ID
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtOldRegionID" MaxLength="9" CssClass="inputtext medium" runat="server"
                                    Text="" />
                                <ajaxtoolkit:filteredtextboxextender id="FilteredTextBoxExtender1"
                                    runat="server" targetcontrolid="txtOldRegionID" filtertype="Numbers">
                                </ajaxtoolkit:filteredtextboxextender>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtOldRegionID"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGIS" runat="server"
                                    ErrorMessage='Please enter Region ID field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Region
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtRegionName" MaxLength="50" CssClass="inputtext medium" runat="server" Text='<%# Bind("RegionName") %>' />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtRegionName"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGIS" runat="server"
                                    ErrorMessage='Please enter Region Name field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <%--<tr>
                            <td class="setup01">
                                Parent I D
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtParentID" CssClass="inputtext medium" runat="server" Text='<%# Bind("ParentID") %>' />
                            </td>
                        </tr>--%>
                        <%--<tr>
                            <td class="setup01">
                                Field Sales Manager
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="ddl_employee" runat="server">
                                </asp:DropDownList>
                                <asp:CustomValidator ID="CustomValidator1" runat="server" ValidationGroup="REGIS"
                                    ControlToValidate="ddl_employee" ErrorMessage="Choose Field Sales Manager" ClientValidationFunction="validateChooseDropList"></asp:CustomValidator>
                            </td>
                        </tr>--%>
                        <tr style="display:none;">
                            <td class="setup01">
                                Sort Order
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="txtSortOrder" CssClass="inputtext medium" runat="server" MaxLength="9" Text='<%# Bind("SortOrder") %>' />
                                <%--<asp:filteredtextboxextender id="FilteredTextBoxExtendertxtCoID" runat="server"
                                    targetcontrolid="txtSortOrder" filtertype="Numbers">
                                </asp:filteredtextboxextender>--%>
                            </td>
                        </tr>
                        <tr style="display:none;">
                            <td class="setup01">
                                Status
                            </td>
                            <td class="setup02">
                                <asp:DropDownList ID="ddlStatus" CssClass="select" Width="120px" runat="server" />
                            </td>
                        </tr>
                        <tr>
                            <td class="C pdT10" colspan="2">
                                <asp:LinkButton ID="EditButton" runat="server" ValidationGroup="REGIS" CausesValidation="True"
                                    CommandName="Insert" Text="Edit" CssClass="button"><span>Insert</span></asp:LinkButton>
                                &nbsp; <a href="<%=this.ListLink %>" class="button"><span>Close</span></a>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REGIS"
                                    ID="ValidationSummary2" runat="server" />
                            </td>
                        </tr>
                    </table>
                </InsertItemTemplate>
            </asp:FormView>
            <asp:ObjectDataSource ID="objBLC" runat="server" DeleteMethod="Delete" InsertMethod="Create_CreateMapOld"
                SelectMethod="GetTRegion_byId" TypeName="MainProject.BLC.MainProject_BLC_TRegion"
                UpdateMethod="Update" OnInserting="objBLC_Inserting" 
                OnUpdating="objBLC_Updating">
                <DeleteParameters>
                    <asp:QueryStringParameter QueryStringField="RegionID" Name="RegionID" Type="Int32" />
                </DeleteParameters>
                <SelectParameters>
                    <asp:QueryStringParameter Name="RegionID" QueryStringField="RegionID" Type="Int32"
                        DefaultValue="1" />
                </SelectParameters>
                <InsertParameters>
                    <asp:Parameter Name="RegionName" Type="String" />
                    <asp:Parameter Name="FMID" Type="Int32" />
                    <asp:Parameter Name="SortOrder" Type="Int32" />
                    <asp:Parameter Name="ParentID" Type="Int32" />
                    <asp:Parameter Name="Status" Type="Int32" />
                    <asp:Parameter Name="OldRegionID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:QueryStringParameter Name="RegionID" QueryStringField="RegionID" Type="Int32"
                        DefaultValue="0" />
                    <asp:Parameter Name="RegionName" Type="String" />
                    <asp:Parameter Name="ParentID" Type="Int32" />
                    <asp:Parameter Name="FMID" Type="Int32" />
                    <asp:Parameter Name="SortOrder" Type="Int32" />
                    <asp:Parameter Name="Status" Type="Int32" />
                </UpdateParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
</div>
