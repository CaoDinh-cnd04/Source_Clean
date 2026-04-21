<%@ Control Language="C#" EnableViewState="true" AutoEventWireup="true" CodeBehind="CustomerEntry_HocVien.ascx.cs"
    Inherits="MainProject.UserControl.CustomerEntry_HocVien" %>
<%@ Register Src="Tab_Customer.ascx" TagName="Tab_Customer" TagPrefix="uc1" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>

<asp:HiddenField runat="server" ID="pagesize" Value="50" />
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
                        <th width="80px" class="setup01">Tên
                        </th>
                        <td class="setup02">
                            <asp:TextBox ID="txt_field_1" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                        <th width="80px" class="setup01">Điện thoại
                        </th>
                        <td class="setup02" >
                            <asp:TextBox ID="txt_field_2" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                       
                    </tr>
                    <tr>
                        <th class="setup01">Email
                        </th>
                        <td class="setup02">
                            <asp:TextBox ID="txt_field_3" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                        <th class="setup01">Email2
                        </th>
                        <td class="setup02">
                            <asp:TextBox ID="txt_field_email2" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                    </tr>

                    <tr>
                        <th class="setup01">Ngày sinh
                        </th>
                        <td class="setup02">
                            <asp:TextBox ID="txt_day" runat="server" CssClass="inputtext" placeholder="dd" Width="30px"></asp:TextBox>/
                            <asp:TextBox ID="txt_month" runat="server" CssClass="inputtext" placeholder="MM" Width="30px"></asp:TextBox>/
                            <asp:TextBox ID="txt_year" runat="server" CssClass="inputtext" placeholder="yyyy" Width="30px"></asp:TextBox>
                            
                            <radCln:RadDatePicker ID="txt_field_sn" Visible="false" MinDate="1910-01-01" CssClass="datePicker"
                                Width="120px" AllowEmpty="false" runat="server" MaxDate="2099-12-16">
                                <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ShowPopupCalendar(this.id)"
                                    DateFormat="yyyy/MM/dd" Width="170px">
                                </DateInput>
                                <PopupButton Visible="true"></PopupButton>
                            </radCln:RadDatePicker>
                        </td>
                         <th class="setup01">Chức vụ
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_chuc_vu" CssClass="select" Width="150px" runat="server"></asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <th class="setup01">Giới tính
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_gioitinh" CssClass="select" Width="150px" runat="server">
                                <asp:ListItem Value="1" Text="Nam"></asp:ListItem>
                                <asp:ListItem Value="2" Text="Nữ"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
              
                    <tr class="hidden">
                        <th class="setup01">Mô tả
                        </th>
                        <td class="setup02" colspan="3">
                            <asp:TextBox ID="txt_field_5" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <div class="box_bc-bk">

            <asp:GridView ID="gvList" runat="server" Width="100%" AutoGenerateColumns="False" CssClass="infotable"
                CellSpacing="1" CellPadding="0" OnRowCommand="gvList_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="STT">
                        <ItemTemplate>
                            <%# Container.DisplayIndex + 1 %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tên">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkLink" runat="server" Text='<%# "- " + Eval("Ten")%>' CommandArgument='<%# Eval("Hoc_Vien_ID") %>' ></asp:LinkButton>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Di động">
                        <ItemTemplate>
                            <%# Eval("Di_Dong") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Email">
                        <ItemTemplate>
                            <%# Eval("Email") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                      <asp:TemplateField HeaderText="Email2">
                        <ItemTemplate>
                            <%# Eval("Email2") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Giới tính">
                        <ItemTemplate>
                            <%# Eval("Gender").ToString() == "1"? "Nam":"Nữ" %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                      <asp:TemplateField HeaderText="Ngày sinh">
                        <ItemTemplate>
                            <%# Eval("Birthday_Day") %>/<%# Eval("Birthday_Month") %>/<%# Eval("Birthday_Year") %>
                        <%--    <%# Eval("Birthday").ToString() %>--%>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Chức vụ">
                        <ItemTemplate>
                            <%# Get_ChucVu( Eval("Chuc_Vu")) %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Khóa học | Tình trạng">
                        <ItemTemplate>
                            <%# Get_KhoaHoc( Eval("Hoc_Vien_ID")) %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                </Columns>
                <RowStyle HorizontalAlign="Center" />
                <HeaderStyle HorizontalAlign="Center" />
            </asp:GridView>

        </div>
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
    </div>
</div>
