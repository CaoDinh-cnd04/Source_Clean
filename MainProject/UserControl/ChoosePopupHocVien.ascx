<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ChoosePopupHocVien.ascx.cs"
    Inherits="MainProject.UserControl.ChoosePopupHocVien" %>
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
                window.opener.document.getElementById("MainContent_ctl00_hdn_hocvien_id").value = hdnSelectedValue.value.split('|')[0];
                window.opener.document.getElementById("MainContent_ctl00_lblHocVien").innerText = hdnSelectedValue.value.split('|')[1];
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
        <h3>Danh sách học viên
        </h3>
        <asp:LinkButton ID="btnChoose" runat="server" CssClass="button small" OnClientClick="return CheckValid();"
            OnClick="btnChoose_Click"><span>Chọn học viên</span></asp:LinkButton>
    </div>
    <div class="clear">
    </div>
    <div class="search_box pdT10" align="center">
        <table cellpadding="0" cellspacing="0">
            <tr class="trLabelFilter">
                <td>Public hay Inhouse
                </td>
                <td>Tình Trạng học
                </td>
                <td id="td_staff_1" runat="server">Nhân viên tư vấn
                </td>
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
                    <asp:DropDownList ID="dl_customer_type" Width="100px" CssClass="select" runat="server">
                        <asp:ListItem Text="Tất cả" Value="-1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Public" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Inhouse" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                </td>

                <td>
                    <asp:DropDownList ID="dl_status" CssClass="select" Width="130px" runat="server">
                        <asp:ListItem Text="Tất cả" Value="-1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Chưa học" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Đã học" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Chuyển khóa" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td id="td_staff_2" runat="server">
                    <asp:DropDownList ID="dl_staff" CssClass="select" Width="130px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtFromDate" CssClass="datePicker" AllowEmpty="false" MinDate="2016-01-01"
                        runat="server" MaxDate="2199-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                            DateFormat="yyyy/MM/dd">
                        </DateInput>
                        <PopupButton Visible="true"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtToDate" CssClass="datePicker" AllowEmpty="false" MinDate="2016-01-01"
                        runat="server" MaxDate="2199-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                            DateFormat="yyyy/MM/dd">
                        </DateInput>
                        <PopupButton Visible="true"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <asp:DropDownList CssClass="select" ID="dl_search_type" Width="120px" runat="server">
                        <asp:ListItem Text="Tên học viên" Value="1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Tên công ty" Value="4"></asp:ListItem>
                        <asp:ListItem Text="Di động" Value="5"></asp:ListItem>
                        <asp:ListItem Text="Email" Value="6"></asp:ListItem>
                        <asp:ListItem Text="Mã khoá học" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Tên chương trình" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:TextBox ID="txtSearch" CssClass="inputtext" Width="200px" runat="server" onkeydown="return SetFocus(event);"></asp:TextBox>
                </td>
                <td>
                    <asp:LinkButton ID="btnSearch" CssClass="button small" runat="server" OnClick="btnSearch_Click">
                                            <span>Search</span>
                    </asp:LinkButton>
                </td>
            </tr>
        </table>
    </div>
    <div class="bcont">
        <asp:GridView ID="gvList" runat="server" CssClass="infotable" AutoGenerateColumns="false" 
            AlternatingRowStyle-CssClass="bg" Width="100%">
            <Columns>
                <asp:TemplateField HeaderText="STT">
                    <ItemTemplate>
                            <%# Eval("NUM") %>
                    </ItemTemplate>
                    <ItemStyle Width="30px" CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Học viên">
                    <ItemTemplate>
                        <asp:Label ID="lblTen" CssClass="text002" Text='<%# Eval("Ten") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Chức vụ">
                    <ItemTemplate>
                        <asp:Label ID="lblChuc_Vu" CssClass="text002" Text='<%# GetChucVu(Eval("Chuc_Vu")) %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Di động">
                    <ItemTemplate>
                        <asp:Label ID="lblDi_Dong" CssClass="text002" Text='<%# Eval("Di_Dong") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Email">
                    <ItemTemplate>
                        <asp:Label ID="lblEmail" CssClass="text002" Text='<%# Eval("Email") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Người tạo">
                    <ItemTemplate>
                        <asp:Label ID="lblNguoi_Tao" CssClass="text002" Text='<%# Get_NguoiTao(Eval("Nguoi_Tao")) %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Công ty/Khách hàng">
                    <ItemTemplate>
                        <asp:Label ID="lblCustomerID" CssClass="text002" Text='<%# Get_KhachHang(Eval("CustomerID")) %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Ngày tạo">
                    <ItemTemplate>
                        <asp:Label ID="lblCreate_Date" CssClass="text002" Text='<%# Eval("Create_Date","{0:dd-MM-yyyy}") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Chọn" ItemStyle-CssClass="C">
                    <ItemTemplate>
                        <input id="Radio1" type="radio" name="ABC" value='<%# Eval("Hoc_Vien_ID") + "|" + Eval("Ten")  %>' onclick="setValueSelected(this.value);" />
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
