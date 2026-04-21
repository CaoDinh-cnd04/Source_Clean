<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Customer.ascx.cs" Inherits="MainProject.UserControl.Customer" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    }
</script>
<script type="text/javascript">

    $(document).ready(function () {
        var p_search_key = '<%=PQT.API.Utility.ValidateParam("p_search_key", "")%>'
        if (p_search_key != '') {
            $('.search_box').remove();
            $('.header a').remove();
            $('.div_action').remove();
            $('.link_name').attr('href', '#');

        }
    });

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

    function CheckAllItem(objcheckAll) {
        var obj = document.getElementsByName('chkItem');
        for (var i = 0; i < obj.length; i++) {
            var chkItem = obj[i];
            chkItem.checked = objcheckAll.checked;
        }
    }

    function CheckAndConfirm_ChangeStaff() {
        var check = Get_Selected_Items();
        if (check)
            return confirm('Bạn có chắc chuyển các khách hàng này không?');
        return false;
    }

    function CheckAndConfirmDelete() {
        var check = Get_Selected_Items();
        if (check)
            return confirm('Bạn có chắc xóa các khách hàng này không?');
        return false;
    }

    function Get_Selected_Items() {

        var strValueIDChecked = '';
        var arrChkItem = document.getElementsByName('chkItem');
        for (var i = 0; i < arrChkItem.length; i++) {
            var chkItem = arrChkItem[i];
            if (chkItem.checked == true) {
                strValueIDChecked += chkItem.value + '|';
            }
        }

        if (strValueIDChecked == '') {
            alert("Vui lòng chọn khách hàng");
            return false;
        }
        else {
            var hdnIDs = document.getElementById('<%=hdnIDs.ClientID %>');
            hdnIDs.value = strValueIDChecked;
            return true;
        }

    }

</script>
<asp:HiddenField ID="hdnIDs" Value="" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>Danh sách khách hàng
        </h3>

        <asp:LinkButton ID="btnDelete" CssClass="button small" OnClientClick="return CheckAndConfirmDelete();" OnClick="btnDelete_Click"
            runat="server">
                <span>Xoá</span>
        </asp:LinkButton>


        <a id="btnInsert" runat="Server" href="/RenderMain.aspx?muid=CustomerEntry&action=addnew"
            class="button small"><span>Tạo mới</span></a>

    </div>
    <div class="clear">
    </div>
    <div class="search_box">
        <table class="floatLeft">
            <tr class="trLabelFilter">
                <td>Từ ngày
                </td>
                <td>Đến ngày
                </td>
                <td>Tìm theo
                </td>
                <td colspan="2">&nbsp;
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <div style="display: none;">
                        <asp:DropDownList CssClass="select" ID="dl_nhanvienchamsoc" Width="80px" runat="server">
                        </asp:DropDownList>
                        <asp:DropDownList ID="dl_area" CssClass="select" Width="80px" runat="server"
                            OnSelectedIndexChanged="dl_area_SelectedIndexChanged">
                        </asp:DropDownList>
                        <asp:DropDownList ID="dl_Ter" CssClass="select" Width="80px" runat="server">
                        </asp:DropDownList>
                        <asp:DropDownList ID="dl_tinhtrang" CssClass="select" Width="80px" runat="server">
                            <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Đã ký hợp đồng" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Đã đăng ký khóa học" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Cũ" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Mới" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <radCln:RadDatePicker ID="txtFromDate" CssClass="datePicker" AllowEmpty="false" MinDate="2016-01-01"
                        runat="server" MaxDate="2199-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                            DateFormat="yyyy/MM/dd">
                        </DateInput>
                        <PopupButton Visible="true"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtToDate" CssClass="datePicker" AllowEmpty="false" MinDate="2011-08-01"
                        runat="server" MaxDate="2199-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                            DateFormat="yyyy/MM/dd">
                        </DateInput>
                        <PopupButton Visible="true"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <asp:DropDownList ID="dl_search_type" Width="150px" CssClass="select" runat="server">
                        <asp:ListItem Text="Tên khách hàng" Selected="True" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Địa chỉ" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Username" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Số ĐT" Value="5"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:TextBox ID="txtKeyword" CssClass="inputtext" onkeydown="return SetFocus(event);"
                        Width="150px" runat="server"></asp:TextBox>
                </td>
                <td valign="top">
                    <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                        runat="server">
                        <span>Tìm kiếm</span>
                    </asp:LinkButton>
                </td>
            </tr>
        </table>
        <table class="floatRight hidden1" cellpadding="0" cellspacing="0">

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
                        <asp:ListItem Text="1000" Value="1000"></asp:ListItem>
                        <asp:ListItem Text="Full" Value="20000"></asp:ListItem>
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
                <asp:TemplateField HeaderText="#">
                    <HeaderTemplate>
                        <input id="chkAll" type="checkbox" onclick="CheckAllItem(this);" />
                    </HeaderTemplate>
                    <ItemTemplate>
                        <input id="chkItem" type="checkbox" name="chkItem" value='<%# Eval("CustomerID")%>' />
                    </ItemTemplate>
                    <HeaderStyle Width="30px" HorizontalAlign="center" />
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="STT" HeaderStyle-Width="20px">
                    <ItemTemplate>
                        <%# Eval("Num") %>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>

            <Columns>
                <asp:TemplateField HeaderText="Tên gia đình">
                    <ItemTemplate>
                        <a href='/RenderMain.aspx?muid=CustomerEntry&ID=<%#Eval("CustomerID") %>' class="link_name">
                            <%# Eval("CustomerName") %></a>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        Địa chỉ
                    </HeaderTemplate>
                    <ItemTemplate>
                        <%# Eval("Address1")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        Số Điện thoại
                    </HeaderTemplate>
                    <HeaderStyle Width="100px" />
                    <ItemTemplate>
                        <%# Eval("Tel")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Username">
                    <HeaderStyle Width="100px" />
                    <ItemTemplate>
                        <%# Eval("Login_UserName") %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Password">
                    <HeaderStyle Width="100px" />
                    <ItemTemplate>
                        <%# Eval("Login_Password") %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField>
                    <HeaderTemplate>
                        Ngày tạo
                    </HeaderTemplate>
                    <HeaderStyle Width="120px" />
                    <ItemTemplate>
                        <span title='Ngày tạo: <%# Eval("RegDate", "{0:dd-MM-yyyy HH:mm}") %>'>
                            <%# Eval("RegDate", "{0:dd-MM-yyyy HH:mm}")%>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="" HeaderStyle-Width="150px">
                    <ItemTemplate>
                        <div class="div_action">
                            <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# String.Format("/RenderMain.aspx?muid=CustomerEntry&ID={0}", Eval("CustomerID"))  %>'
                                runat="server">
                                <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" />
                            </asp:HyperLink>
                            &nbsp;
                            &nbsp;
                            <asp:LinkButton ID="btnDelete" CommandArgument='<%#Eval("CustomerID")%>' CommandName="DeleteItem"
                                OnClientClick="return verify()" runat="server">
                                <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" />
                            </asp:LinkButton>
                            <asp:HiddenField ID="hdf_cusName" Value='<%#Eval("CustomerID")%>' runat="server" />
                        </div>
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
