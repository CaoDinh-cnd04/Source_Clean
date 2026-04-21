<%@ Control Language="C#" EnableViewState="true" AutoEventWireup="true" CodeBehind="CustomerEntry_NhatKyLamViec.ascx.cs"
    Inherits="MainProject.UserControl.CustomerEntry_NhatKyLamViec" %>
<%@ Register Src="Tab_Customer.ascx" TagName="Tab_Customer" TagPrefix="uc1" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<link rel="stylesheet" href="//code.jquery.com/ui/1.11.4/themes/smoothness/jquery-ui.css">
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<%--<script src="//code.jquery.com/jquery-1.10.2.js"></script>
<script src="//code.jquery.com/ui/1.11.4/jquery-ui.js"></script>
<script>
    $(document).ready(function () {
        $(function () {
            $("#<%=txt_field_1.ClientID %>").datepicker();
        });
    })
</script>
--%>
<div class="sb-box">
    <div class="header">
        <h3>Thông tin khách hàng
        </h3>
        <a class="button small" id="btnList" href="/RenderMain.aspx?muid=Customer"><span>Về danh sách</span></a>
    </div>
    <div class="clear">
    </div>
    <uc1:Tab_Customer ID="Tab_Customer1" runat="server" />
    <div class="bcont1">
        <div class="selection">
            <div class="R">
                <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-2" OnClick="btnReset_Click" />
                &nbsp;
                            <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn-2" OnClick="btnSave_Click" />
                &nbsp;
                            <asp:Button ID="btnDelete" runat="server" Text="Xóa" CssClass="btn-2"
                                OnClick="btnDelete_Click" OnClientClick="return confirm('Do you want delete it');" />
            </div>
            <div class="pdT20">
                <table width="100%" border="0" cellspacing="0" class="TboardBox" cellpadding="0">
                    <tr>
                        <th class="setup01">Ngày làm việc
                        </th>
                        <td class="setup02">
                            <radCln:RadDatePicker ID="txt_field_1" MinDate="1999-01-01" CssClass="datePicker"
                                Width="120px" AllowEmpty="false" runat="server" MaxDate="2099-12-16">
                                <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ShowPopupCalendar(this.id)"
                                    DateFormat="yyyy/MM/dd" Width="170px">
                                </DateInput>
                                <PopupButton Visible="true"></PopupButton>
                            </radCln:RadDatePicker>
                        </td>
                        <th class="setup01">Chương trình quan tâm</th>
                        <td class="setup02" style="width: 40%">
                            <asp:TextBox ID="txt_field_5" runat="server" CssClass="inputtext" Width="78%"></asp:TextBox>
                        </td>
                    </tr>

                    <tr>
                        <th class="setup01">Nội dung
                        </th>
                        <td class="setup02" colspan="3">
                            <asp:TextBox ID="txt_field_2" TextMode="MultiLine" Height="100px" runat="server" CssClass="inputtext" Width="91%"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <th style="width: 80px" class="setup01">Kết quả
                        </th>
                        <td class="setup02" style="width: 40%">
                            <asp:TextBox ID="txt_field_3" TextMode="MultiLine" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                        <th style="width: 80px" class="setup01">Kế hoạch
                        </th>
                        <td class="setup02" style="width: 40%">
                            <asp:TextBox ID="txt_field_4" TextMode="MultiLine" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <th style="width: 80px" class="setup01">Loại khách hàng
                        </th>
                        <td class="setup02" colspan="3">
                            <asp:DropDownList ID="dl_loai_kh" runat="server"></asp:DropDownList>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <div class="box_bc" style="height: auto">
            <table class="table infotable" style="width: 100%;">
                <thead>
                    <tr>
                        <th>STT</th>
                        <th>Ngày</th>
                        <th>Chương trình quan tâm</th>
                        <th>Nội dung</th>
                        <th>Kết quả</th>
                        <th>Loại khách hàng</th>
                        <th>Kế hoạch</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater runat="server" ID="rpt_list" OnItemCommand="rpt_list_ItemCommand">
                        <ItemTemplate>
                            <tr class="<%# Container.ItemIndex % 2 == 1 ? "bg":"" %>">
                                <td style="vertical-align: top; text-align: center;">
                                    <p><%# (this.CurrentPage - 1) * 5 + Container.ItemIndex + 1  %></p>
                                </td>
                                <td style="vertical-align: top; text-align: center">
                                    <asp:Button runat="server" CssClass="table_date" CommandArgument='<%# Eval("ID") %>' Text='<%# Eval("Ngay", "{0:dd/MM/yyyy}") %>' />
                                </td>
                                <td style="vertical-align: top; text-align: center;">
                                    <p><%#Eval("ChuongTrinhQuanTam")%></p>
                                </td>
                                <td style="vertical-align: top; text-align: center;">
                                    <p><%#Eval("Noi_Dung_Trao_Doi")%></p>
                                </td>
                                <td style="vertical-align: top; text-align: center;">
                                    <p><%#Eval("Ket_Qua")%></p>
                                </td>
                                <td>
                                    <p><%#Get_BaseCode_Name(Eval("Loai_KH"))%></p>
                                </td>
                                <td style="vertical-align: top; text-align: center;">
                                    <p><%#Eval("Ke_Hoach")%></p>
                                </td>
                            </tr>

                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
            <div class="pagination">
                <table border="0" cellspacing="0" cellpadding="0" width="100%">
                    <tr>
                        <td>
                            <pqt:PQTPager ID="PQTPager1" runat="server" Width="410px" OnPageIndexChanged="PQTPager1_PageIndexChanged" />
                        </td>
                        <td>
                            <b>Tổng: </b>
                            <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Text=""></asp:Label>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </div>
</div>
