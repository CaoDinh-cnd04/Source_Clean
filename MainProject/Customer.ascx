<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Customer.ascx.cs" Inherits="MainProject.UserControl.Customer" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    } 
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Customer list
        </h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export" OnClick="btnExport_Click"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>
        <a id="btnInsert" runat="Server" href="/RenderMain.aspx?muid=CustomerEntry&action=addnew"
            class="button small"><span>Insert</span></a>
    </div>
    <div class="clear">
    </div>
    <div class="search_box" style="height: 110px">
        <table class="floatLeft">
            <tr class="trLabelFilter">
                <td>
                    Customer Program
                </td>
                <td>
                    Distributor
                </td>
                <td rowspan="2" class="sepa">
                    &nbsp;
                </td>
                <td>
                    Region
                </td>
                <td>
                    Area
                </td>
                <td>
                    Territory
                </td>
                <td>
                    Sub Territory
                </td>
                <%--<td rowspan="2" class="sepa">
                    &nbsp;
                </td>
                <td>
                    Status
                </td>--%>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <asp:DropDownList ID="dllCusttomerProgramer" CssClass="select" Width="100px" runat="server">
                        <asp:ListItem Text="Sales" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Agent" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Tender" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="ddlDistributor" CssClass="select" Width="100px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_Region" CssClass="select" Width="100px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_Region_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_area" CssClass="select" Width="100px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_area_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_Ter" CssClass="select" Width="100px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_Ter_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_subterri" CssClass="select" Width="100px" runat="server">
                    </asp:DropDownList>
                </td>
                <%--<td>
                    <asp:DropDownList ID="ddlStatus" CssClass="select" Width="100px" runat="server">
                        <asp:ListItem Text="ALL" Value="-1"></asp:ListItem>
                        <asp:ListItem Text="ACTIVE" Value="1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="INACTIVE" Value="0"></asp:ListItem>
                        <asp:ListItem Text="INVALID" Value="2"></asp:ListItem>
                        <asp:ListItem Text="DELETE" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </td>--%>
            </tr>
        </table>
        <table class="floatRight" cellpadding="0" cellspacing="0">
            <tr class="trLabelFilter1">
                <td>
                    Page Size
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <asp:DropDownList ID="ddlPageSize" runat="server" CssClass="select" Width="80px">
                        <asp:ListItem Text="20" Value="20"></asp:ListItem>
                        <asp:ListItem Text="40" Value="40"></asp:ListItem>
                        <asp:ListItem Text="60" Value="60"></asp:ListItem>
                        <asp:ListItem Text="80" Value="80"></asp:ListItem>
                        <asp:ListItem Text="100" Value="100"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
        </table>
        <div class="clear">
        </div>
        <div class="line1">
        </div>
        <table>
            <tr class="trLabelFilter">
                <td>
                    Customer Type
                </td>
                <td>
                    <asp:DropDownList ID="dl_customer_type" Width="100px" CssClass="select" runat="server"
                        DataTextField="CustomerTypeName" DataValueField="CustomerTypeID">
                    </asp:DropDownList>
                </td>
                <td rowspan="1" class="sepa">
                    &nbsp;
                </td>
                <td>
                    Search By
                </td>
                <td>
                    <asp:DropDownList ID="dl_search_type" Width="100px" CssClass="select" runat="server">
                        <%--<asp:ListItem Text="All" Value="0"></asp:ListItem>--%>
                        <asp:ListItem Text="Customer Name" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Code" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    Search Text
                </td>
                <td>
                    <asp:TextBox ID="txtKeyword" CssClass="inputtext" Width="200px" runat="server"></asp:TextBox>
                </td>
                <td valign="top">
                    <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                        runat="server">
                        <span>Search</span>
                    </asp:LinkButton>
                </td>
            </tr>
        </table>
    </div>
    <div class="bcont">
        <asp:GridView ID="gv_Customer" runat="server" CssClass="infotable Fix_Column" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gv_Customer_RowCommand"
            OnRowDataBound="gv_Customer_RowDataBound">
            <Columns>
                <asp:TemplateField HeaderText="No." HeaderStyle-Width="20px">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField>
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtnDistributorCustomerID" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="13-1">
                          <%#GetName_Code_Distributor() %>
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="70px" />
                    <ItemTemplate>
                        <asp:Label ID="lblDistributorCustomerID" CssClass="text002" Text='<%# Eval("DistributorCustomerID") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="ZuelligCode">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtnZuelligCode" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="11-1">
                               Zuellig Code
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="70px" />
                    <ItemTemplate>
                        <asp:Label ID="lblZuelligCode" CssClass="text002" Text='<%# Eval("ZuelligCode") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="KimDoCode">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtnKimDocode" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="12-1">
                                KimDo Code
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="70px" />
                    <ItemTemplate>
                        <asp:Label ID="lblKimDoCode" CssClass="text002" Text='<%# Eval("KimDoCode") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Name">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton1" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="1-1">
                            Name &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label51" CssClass="text002" Text='<%# Eval("CustomerName") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton5" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="2-1">
                            Type &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="80px" />
                    <ItemTemplate>
                        <asp:Label ID="Label52" CssClass="text002" Text='<%# GetCustomerTypeName(Eval("CustomerTypeID"))%>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Address">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton7" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="4-1">
                            Address &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label60" CssClass="text002" Text='<%# Eval("Address")%>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Brick">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton6" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="3-1">
                            Brick &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="80px" />
                    <ItemTemplate>
                        <asp:Label ID="Label115" CssClass="text002" Text='<%# GetBrickIDName(Eval("BrickID")) %> '
                            runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle Width="50px" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Area">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton8" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="5-1">
                            Area &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="60px" />
                    <ItemTemplate>
                        <asp:Label ID="Label125" CssClass="text002" Text='<%# GetArea_region(Eval("AreaID"),1) %> '
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
             <Columns>
                <asp:TemplateField HeaderText="Region">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton2" CssClass="Link_Header" runat="server" CommandName="SortItem" CommandArgument="6-1">
                            Region &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="60px" />
                    <ItemTemplate>
                        <asp:Label ID="Label1" CssClass="text002" Text='<%# GetArea_region(Eval("AreaID"),2) %> ' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <%--<Columns>
                <asp:TemplateField HeaderText="Status">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton9" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="6-1">
                            Status &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label15" CssClass="text002" Text='<%# GetSTATUSName(Eval("STATUS")) %> '
                            runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" Width="80px" />
                </asp:TemplateField>
            </Columns>--%>
            <Columns>
                <asp:TemplateField HeaderText="Action" HeaderStyle-Width="60px">
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# String.Format("/RenderMain.aspx?muid=CustomerEntry&ID={0}", Eval("CustomerID"))  %>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" /></asp:HyperLink>
                        <asp:LinkButton ID="btnDelete" PostBackUrl='<%# String.Format("/RenderMain.aspx?muid=Customer&action={0}&ID={1}", "delete", Eval("CustomerID"))%>'
                            OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" /></asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <div class="pagination">
            <table border="0" cellspacing="0" cellpadding="0" width="100%">
                <tr>
                    <td>
                        <pqt:PQTPager ID="PQTPager1" runat="server" Width="410px" OnPageIndexChanged="PQTPager1_PageIndexChanged" />
                    </td>
                    <td>
                        <b>Total result: </b>
                        <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Text=""></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
        <!-- table, pagination [end] -->
        <div class=" clear">
        </div>
    </div>
</div>
