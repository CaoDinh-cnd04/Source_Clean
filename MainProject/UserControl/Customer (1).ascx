<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Customer.ascx.cs" Inherits="MainProject.UserControl.Customer" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    }
</script>
<script type="text/javascript">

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
    function ShowPopupCustomer(p_id) {
        var idHdn = p_id.replace('btnMerge', 'hdf_cusName');
        var custname = document.getElementById(idHdn).value
        var url = "/Renderpopup.aspx?muid=Mergecustomer&CustID=" + custname;

        window.open(url, "ChooseCustomers", "menubar=no,width=900,height=700,scrollbars=yes");
        return false;
    }

    function ReloadCustomer() {
        var btnSearch = document.getElementById('<%=btnSearch.ClientID %>');
        btnSearch.click();

    }

</script>
<div class="sb-box">
    <div class="header">
        <h3>Danh sách khách hàng
        </h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export" OnClick="btnExport_Click"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>
        <a id="btnInsert" runat="Server" href="/RenderMain.aspx?muid=CustomerEntry&action=addnew"
            class="button small"><span>Tạo mới</span></a>
        <a class="button small" id="btnList" href="RenderMain.aspx?muid=Product_HopDong_Entry&action=addnew"><span>Tạo hợp đồng</span></a>
    </div>
    <div class="clear">
    </div>
    <div class="search_box">
        <table class="floatLeft">
            <tr class="trLabelFilter">
                <td>Nguồn KH
                </td>
                <td>Loại KH
                </td>
                <td>Khu vực
                </td>
                <td>Quận/huyện
                </td>
                <td>Tìm theo
                </td>
                <td colspan="2">&nbsp;
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <asp:DropDownList CssClass="select" ID="dl_source" Width="120px" runat="server">
                    </asp:DropDownList>
                    <asp:DropDownList ID="dl_customer_type" Width="100px" Style="display: none;" CssClass="select" runat="server">
                        <asp:ListItem Text="Tất cả" Value="-1"></asp:ListItem>
                        <asp:ListItem Text="Công ty" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Cá nhân" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList CssClass="select" ID="dl_tiem_nang" Width="120px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_area" CssClass="select" Width="140px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_area_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_Ter" CssClass="select" Width="140px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_search_type" Width="140px" CssClass="select" runat="server">
                        <asp:ListItem Text="Tất cả" Value="0"></asp:ListItem>
                        <asp:ListItem Text="Tên khách hàng" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Địa chỉ" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Mã KH" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Email" Value="4"></asp:ListItem>
                        <asp:ListItem Text="Số ĐT" Value="5"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:TextBox ID="txtKeyword" CssClass="inputtext" onkeydown="return SetFocus(event);"
                        Width="200px" runat="server"></asp:TextBox>
                </td>
                <td valign="top">
                    <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                        runat="server">
                        <span>Tìm kiếm</span>
                    </asp:LinkButton>
                </td>
            </tr>
        </table>
        <table class="floatRight" cellpadding="0" cellspacing="0">

            <tr class="trLabelFilter1">
                <td>&nbsp;</td>
                <td>Page Size
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td class="C">Total result:
                    <asp:Label ID="lblTotal_1" runat="server" Font-Bold="true" Text="0"></asp:Label></td>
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
    </div>
    <div class="bcont">
        <asp:GridView ID="gv_Customer" runat="server" CssClass="infotable Fix_Column" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gv_Customer_RowCommand">
            <Columns>
                <asp:TemplateField HeaderText="STT" HeaderStyle-Width="20px">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtncode" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="2-1">
                                Mã KH
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="70px" />
                    <ItemTemplate>
                        <asp:Label ID="lblCode" CssClass="text002" Text='<%# "XC_"+Eval("CustomerID") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Name">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton1" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="1-1">
                            Tên khách hàng &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <a href='/RenderMain.aspx?muid=CustomerEntry&ID=<%#Eval("CustomerID") %>'>
                            <%# Eval("CustomerName") %></a>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        Loại KH
                    </HeaderTemplate>
                    <HeaderStyle Width="80px" />
                    <ItemTemplate>
                        <%# Eval("CustomerType")%><br />
                        <%# Eval("Tiem_Nang")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Address">
                    <HeaderTemplate>
                        Địa chỉ
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label60" CssClass="text002" Text='<%# Eval("Address1")%>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <%--  <Columns>
                <asp:TemplateField HeaderText="Ter">
                    <HeaderTemplate>
                        Quận/huyện
                    </HeaderTemplate>
                    <HeaderStyle Width="90px" />
                    <ItemTemplate>
                        <asp:Label ID="Label125_1" CssClass="text002" Text='<%# GetTerName(Eval("TerID")) %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>--%>
            <Columns>
                <asp:TemplateField HeaderText="Area">
                    <HeaderTemplate>
                        Khu vực
                    </HeaderTemplate>
                    <HeaderStyle Width="100px" />
                    <ItemTemplate>
                        <asp:Label ID="Label125" CssClass="text002" Text='<%# GetArea_region(Eval("AreaID"),1) %> '
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField>
                    <HeaderTemplate>
                        Người sửa
                    </HeaderTemplate>
                    <HeaderStyle Width="90px" />
                    <ItemTemplate>
                        <span title='Người tạo: <%# Eval("Reg_User")%>'>
                            <%# Eval("Modify_User")%>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Area">
                    <HeaderTemplate>
                        Ngày sửa
                    </HeaderTemplate>
                    <HeaderStyle Width="110px" />
                    <ItemTemplate>
                        <span title='Ngày tạo: <%# Eval("RegDate", "{0:dd-MM-yyyy HH:mm}") %>'>
                            <%# Eval("Modify_Date", "{0:dd-MM-yyyy HH:mm}")%>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="" HeaderStyle-Width="60px">
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# String.Format("/RenderMain.aspx?muid=CustomerEntry&ID={0}", Eval("CustomerID"))  %>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" />
                        </asp:HyperLink>
                        <asp:LinkButton ID="btnDelete" CommandArgument='<%#Eval("CustomerID")%>' CommandName="DeleteItem"
                            OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" />
                        </asp:LinkButton>
                        <asp:HiddenField ID="hdf_cusName" Value='<%#Eval("CustomerID")%>' runat="server" />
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
