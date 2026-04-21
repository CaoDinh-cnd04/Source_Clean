<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ChoosePopupCustomer.ascx.cs"
    Inherits="MainProject.UserControl.ChoosePopupCustomer" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    }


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

    function CheckValid() {
        var hdnSelectedValue = document.getElementById('<%=hdnSelectedValue.ClientID %>');
        if (hdnSelectedValue.value == '0') {
            alert('Chọn khách hàng');
            return false;
        }
        else {

            if (window.opener != null && !window.opener.closed) {
                window.opener.document.getElementById("MainContent_ctl00_hdnCusID").value = hdnSelectedValue.value.split('|')[0];
                window.opener.document.getElementById("MainContent_ctl00_lblCustomer").innerText = hdnSelectedValue.value.split('|')[1];
            }
            window.close();

            return true;
        }
    }

    function setValueSelected(p_value) {
        var hdnSelectedValue = document.getElementById('<%=hdnSelectedValue.ClientID %>');
        hdnSelectedValue.value = p_value;
    }


</script>
<asp:HiddenField ID="hdnSelectedValue" Value="0" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>Danh sách khách hàng
        </h3>
        <asp:LinkButton ID="btnChoose" runat="server" CssClass="button small" OnClientClick="return CheckValid();"
            OnClick="btnChoose_Click"><span>Chọn khách hàng</span></asp:LinkButton>
    </div>
    <div class="clear">
    </div>
    <div class="search_box">
        <table class="floatLeft">
            <tr class="trLabelFilter">
                <td>Nguồn KH
                </td>
                <td>Nhân viên
                </td>
                <td>Loại KH
                </td>
                <td>Từ ngày
                </td>
                <td>Đến ngày
                </td>
                <td>Khu vực
                </td>
                <td>Tình trạng
                </td>
                <td>Lĩnh vực
                </td>
                <td>Tìm theo
                </td>
                <td colspan="2">&nbsp;
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <asp:DropDownList CssClass="select" ID="dl_source" Width="80px" runat="server">
                    </asp:DropDownList>
                    <asp:DropDownList ID="dl_customer_type" Width="100px" Style="display: none;" CssClass="select" runat="server">
                        <asp:ListItem Text="Tất cả" Value="-1"></asp:ListItem>
                        <asp:ListItem Text="Công ty" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Cá nhân" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList CssClass="select" ID="dl_nhanvienchamsoc" Width="80px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList CssClass="select" ID="dl_tiem_nang" Width="80px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtFromDate" CssClass="datePicker" AllowEmpty="false" MinDate="2016-01-01"
                        runat="server" MaxDate="2199-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                            DateFormat="yyyy/MM/dd">
                        </DateInput>
                        <PopupButton Visible="false"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtToDate" CssClass="datePicker" AllowEmpty="false" MinDate="2011-08-01"
                        runat="server" MaxDate="2199-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                            DateFormat="yyyy/MM/dd">
                        </DateInput>
                        <PopupButton Visible="false"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <asp:DropDownList ID="dl_area" CssClass="select" Width="80px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_area_SelectedIndexChanged">
                    </asp:DropDownList>
                    <asp:DropDownList ID="dl_Ter" CssClass="select" Visible="false" Width="80px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_tinhtrang" CssClass="select" Width="80px" runat="server">
                        <asp:ListItem Text="All" Value="-1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Đã ký hợp đồng" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Đã đăng ký khóa học" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Cũ" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Mới" Value="4"></asp:ListItem>

                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_lichvuchoatdong" CssClass="select" Width="80px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_search_type" Width="100px" CssClass="select" runat="server">
                        
                        <asp:ListItem Text="Tên khách hàng" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Địa chỉ" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Mã KH" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Email" Value="4"></asp:ListItem>
                        <asp:ListItem Text="Số ĐT" Value="5"></asp:ListItem>
                        <asp:ListItem Text="Chương trình quan tâm" Value="7"></asp:ListItem>
						
                    </asp:DropDownList>
					<!--<asp:ListItem Text="Tất cả" Value="0"></asp:ListItem>-->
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
        <table class="floatRight hidden" cellpadding="0" cellspacing="0">
            <tr class="trLabelFilter1">
                <td>&nbsp;</td>
                <td>Hiển thị mỗi trang
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td class="C">Tổng số kết quả:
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
            AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gv_Customer_RowCommand"
            OnRowDataBound="gv_Customer_RowDataBound">
            <Columns>
                <asp:TemplateField HeaderText="STT" HeaderStyle-Width="20px">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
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
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        Số Điện thoại
                    </HeaderTemplate>
                    <HeaderStyle Width="80px" />
                    <ItemTemplate>
                        <%# Eval("Tel")%>
                        <br />
                        <%# Eval("Phone")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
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
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        Chương trình quan tâm
                    </HeaderTemplate>
                    <HeaderStyle Width="80px" />
                    <ItemTemplate>
                        <%# Eval("Chuong_Trinh_Quan_Tam")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        <div style='border-bottom: 1px dotted #000; padding-bottom: 3px;'>Hoạt động gần nhất</div>
                        <div style='padding-top: 5px;'>Kết quả</div>
                    </HeaderTemplate>
                    <HeaderStyle />
                    <ItemTemplate>
                        <div style='border-bottom: 1px dotted #000; padding-bottom: 3px;'><%# Eval("Hoat_Dong_Gan_Nhat")%></div>
                        <div style='padding-top: 5px;'><%# Eval("Ket_Qua")%></div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        <div>Kế hoạch</div>
                    </HeaderTemplate>
                    <HeaderStyle />
                    <ItemTemplate>
                        <%# Eval("Ke_Hoach")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Type">
                    <HeaderTemplate>
                        Nhân viên chăm sóc
                    </HeaderTemplate>
                    <HeaderStyle Width="80px" />
                    <ItemTemplate>
                        <%# Get_NhanVienChamSoc(Eval("Staff_ID"))%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField>
                    <HeaderTemplate>
                        Người sửa/<br />
                        Người sửa/<br />
                        Ngày sửa
                    </HeaderTemplate>
                    <HeaderStyle Width="90px" />
                    <ItemTemplate>
                        <span title='Người tạo: <%# Eval("Reg_User")%>'>
                            <%# Eval("Modify_User")%>
                        </span>
                        <br />
                        <span title='Ngày tạo: <%# Eval("RegDate", "{0:dd-MM-yyyy HH:mm}") %>'>
                            <%# Eval("Modify_Date", "{0:dd-MM-yyyy HH:mm}")%>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Chọn" ItemStyle-CssClass="C">
                    <ItemTemplate>
                        <input id="Radio1" type="radio" name="ABC" value='<%# Eval("CustomerID") + "|" + Eval("CustomerName")  %>' onclick="setValueSelected(this.value);" />
                    </ItemTemplate>
                    <HeaderStyle Width="60px" />
                    <ItemStyle Wrap="True" CssClass="C"></ItemStyle>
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
