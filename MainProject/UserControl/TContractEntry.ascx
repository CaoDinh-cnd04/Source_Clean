<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TContractEntry.ascx.cs"
    Inherits="MainProject.UserControl.TContractEntry" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script type="text/javascript">
    function ShowPopupCustomer() {
        window.open("/Renderpopup.aspx?muid=ChoosePopupCustomer", "ChoosePopupCustomer", "menubar=no,width=1200,height=600,scrollbars=yes");
        return false;
    }

    function ReloadCustomer(p_id) {
        var _id = p_id.split('|')[0];
        var hdnAdvetiser = document.getElementById('<%=hdnCusID.ClientID %>');
        hdnAdvetiser.value = _id;
        $('#<%=lblCustomer.ClientID %>').html(p_id.split('|')[1])
    }

    function Check_Regis() {
        if ($('#<%=dl_ContractType.ClientID %>').val() == '0') {
            alert('Chọn loại hợp đồng');
            return false;
        }
        if ($('#<%=hdnCusID.ClientID %>').val() == '0') {
            alert('Chọn khách hàng');
            return false;
        }

        return true;
    }

</script>
<asp:HiddenField ID="hdn_domain" Value="-" runat="server" />
<asp:HiddenField ID="hdnCusID" Value="0" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>Cập nhật hợp đồng</h3>
        <div class="header">
            <a class="button small" id="btnList" href="/RenderMain.aspx?muid=TContractList"><span>Về danh sách</span></a>
        </div>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <table border="0">
                <tr>
                    <td class="setup01">Loại dịch vụ
                    </td>
                    <td class="setup02">
                        <asp:DropDownList ID="dl_ContractType" CssClass="select" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Khách hàng
                    </td>
                    <td class="setup02">
                        <asp:Label ID="lblCustomer" runat="server" Text=""></asp:Label>
                        &nbsp;
                        <asp:LinkButton ID="btnChoose_Cus" OnClientClick='return ShowPopupCustomer();' runat="server"
                            CssClass="button small"><span>Chọn khách hàng</span></asp:LinkButton>
                    </td>
                </tr>

                <tr>
                    <td class="setup01">Số hợp đồng
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txtContractCode" CssClass="inputtext" Width="188px" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Ngày ký
                    </td>
                    <td class="setup02">
                        <radCln:RadDatePicker ID="txtSignDate" CssClass="datePicker" AllowEmpty="false" MinDate="1911-01-01"
                            runat="server" MaxDate="2199-12-16">
                            <DateInput DisplayPromptChar="_" PromptChar=" " Width="188px" onclick="ToggleSecondPopup_1(this.id)"
                                DateFormat="yyyy/MM/dd">
                            </DateInput>
                            <PopupButton Visible="true"></PopupButton>
                        </radCln:RadDatePicker>
                    </td>
                </tr>
                 <tr>
                    <td class="setup01">Số ngày
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txt_days" type="number"  CssClass="inputtext" Width="188px" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Ngày bắt đầu
                    </td>
                    <td class="setup02">
                        <radCln:RadDatePicker ID="txtBeginDate" CssClass="datePicker" AllowEmpty="false" MinDate="1911-01-01"
                            runat="server" MaxDate="2199-12-16">
                            <DateInput DisplayPromptChar="_" PromptChar=" " Width="188px" onclick="ToggleSecondPopup_1(this.id)"
                                DateFormat="yyyy/MM/dd">
                            </DateInput>
                            <PopupButton Visible="true"></PopupButton>
                        </radCln:RadDatePicker>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Ngày kết thúc
                    </td>
                    <td class="setup02">
                        <radCln:RadDatePicker ID="txtEndDate" CssClass="datePicker" AllowEmpty="false" MinDate="1911-01-01"
                            runat="server" MaxDate="2199-12-16">
                            <DateInput DisplayPromptChar="_" PromptChar=" " Width="188px" onclick="ToggleSecondPopup_1(this.id)"
                                DateFormat="yyyy/MM/dd">
                            </DateInput>
                            <PopupButton Visible="true"></PopupButton>
                        </radCln:RadDatePicker>
                    </td>
                </tr>
                <tr>
                    <td class="setup01" valign="top">Giá trị Tổng
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txtValueBefTax" CssClass="inputtext medium" Width="188px" runat="server"
                             Text='0' />
                    </td>
                </tr>
                 <tr>
                    <td class="setup01">Đợt thanh toán
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txt_PaymentPersen" CssClass="inputtext" Width="188px" runat="server" />
                    </td>
                </tr>
                 <tr>
                    <td class="setup01 ">Nhân viên
                    </td>
                    <td class="setup02 ">
                        <asp:DropDownList CssClass="select" ID="dl_nhanvienchamsoc" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Trạng thái
                    </td>
                    <td class="setup02">
                        <asp:DropDownList ID="ddlStatus" CssClass="select" Width="200px" runat="server">
                            <asp:ListItem Text="Sắp ký" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Đang triển khai" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Hoàn thành" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Hủy" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Trạng thái thanh toán
                    </td>
                    <td class="setup02">
                        <asp:DropDownList ID="dl_status_payment" CssClass="select" Width="200px" runat="server">
                            <asp:ListItem Text="Chưa thanh toán" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Đã thanh toán đợt 1" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Đã thanh toán đợt 2" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Đã thanh toán đợt 3" Value="4"></asp:ListItem>
                            <asp:ListItem Text="Đã thanh toán 100%" Value="5"></asp:ListItem>
                            <asp:ListItem Text="Ngưng thanh toán" Value="6"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr class="hidden">
                    <td class="setup01 hidden">Có thu VAT
                    </td>
                    <td class="setup02 hidden">
                        <asp:CheckBox ID="chkHasVAT" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Ghi chú
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txtNote" TextMode="MultiLine" Height="60px"
                            Width="720px" MaxLength="250" CssClass="inputtext medium"
                            runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="C pdT10" colspan="2">
                        <asp:LinkButton ID="btnCreate" OnClick="btnCreate_Click" runat="server" OnClientClick="return Check_Regis();"
                            Text="Edit" CssClass="button"><span style="width:60px; text-align:center;" >Cập nhật</span></asp:LinkButton>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</div>
<script type="text/javascript">
    $(document).ready(function () {
    });
</script>
