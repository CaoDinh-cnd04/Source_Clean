<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TRegionList.ascx.cs"
    Inherits="MainProject.TRegionList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script type="text/javascript" language="javascript">
    function SetFocus(e) {
        var keynum;
        if (window.event) // IE
            keynum = e.keyCode;
        else if (e.which) // Netscape/Firefox/Opera
            keynum = e.which;
        if (keynum == 13) {

            var obj = document.getElementById('<%=btnSearch.ClientID %>');

            window.location.href = obj.href

            return false;
        }

    }
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Region list</h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export" OnClick="btnExport_Click"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>
        <a href="RenderMain.aspx?muid=TRegionEntry&action=addnew" class="button small"><span>
            Insert</span></a>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box">
            <table cellpadding="0" cellspacing="0">
                <tr class="trLabelFilter1">
                    <td>
                        Region Name
                    </td>
                    <td>
                        <asp:TextBox ID="txtSearch" CssClass="inputtext" onkeydown="return SetFocus(event);" Width="100px" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:LinkButton ID="btnSearch" CssClass="button small" runat="server" OnClick="btnSearch_Click">
                                            <span>Search</span>
                        </asp:LinkButton>
                    </td>
                </tr>
            </table>
        </div>
        <div class=" clear">
        </div>
        <div>
            <asp:GridView ID="gvList" runat="server" CssClass="infotable" AutoGenerateColumns="false"
                AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gvList_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="No.">
                        <ItemTemplate>
                            <%# Container.DisplayIndex + 1%>
                        </ItemTemplate>
                        <ItemStyle Width="30px" CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Region ID">
                        <ItemTemplate>
                            <asp:Label ID="lblRegionID" CssClass="text002" Text='<%#Eval("RegionID")%>'
                                runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Region">
                        <ItemTemplate>
                            <asp:Label ID="lblRegionName" CssClass="text002" Text='<%# Eval("RegionName") %>'
                                runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <%--<Columns>
                <asp:TemplateField HeaderText="Parent I D">
                    <ItemTemplate>
                        <asp:Label ID="lblParentID" CssClass="text002" Text='<%# Eval("ParentID") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>--%>
                <Columns>
                    <asp:TemplateField HeaderText="FM ID">
                        <ItemTemplate>
                            <asp:Label ID="lblFMID" CssClass="text002" Text='<%# Eval("OldEmployeeID") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Field Sales Manager">
                        <ItemTemplate>
                            <asp:Label ID="lblFMName" CssClass="text002" Text='<%# Eval("EmployeeName") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <%--<Columns>
                    <asp:TemplateField HeaderText="Sort Order">
                        <ItemTemplate>
                            <asp:Label ID="lblSortOrder" CssClass="text002" Text='<%# Eval("SortOrder") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>--%>
                <%--<Columns>
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblStatus" CssClass="text002" Text='<%# (MainProject.CommonStatus)Eval("Status") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>--%>
                <Columns>
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:HyperLink ID="Label6" CssClass="text002" NavigateUrl='<%# BindURLAddParam("RegionID", Eval("RegionID"))%>'
                                runat="server">
                                <asp:Image ID="Image1" ImageUrl="~/images/ico_detail.png" runat="server" /></asp:HyperLink>
                            <asp:LinkButton ID="LinkButton1" CommandName="DeleteItem" CommandArgument='<%#Eval("RegionID") %>'
                                OnClientClick='return confirm("Do you want delete this item?");' runat="server">
                                <asp:Image ID="Image2" ImageUrl="~/images/ico_delete.png" runat="server" />
                            </asp:LinkButton>
                        </ItemTemplate>
                        <ItemStyle Width="60px" CssClass="C" />
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
        <%--<div class="pagination">
            <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="Pager_PageIndexChanged"
                Width="410px" />
        </div>--%>
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block 'end' -->
<script type="text/javascript" src="js/jquery-latest.js"></script>
<script type="text/javascript" src="js/jquery.tablesorter.js"></script>
<script type="text/javascript">
    $(document).ready(function () {
        $("#<%=gvList.ClientID%>").tablesorter();

    }
); 

</script>
