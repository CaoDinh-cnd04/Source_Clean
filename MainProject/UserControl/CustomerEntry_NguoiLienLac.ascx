<%@ Control Language="C#" EnableViewState="true" AutoEventWireup="true" CodeBehind="CustomerEntry_NguoiLienLac.ascx.cs"
    Inherits="MainProject.UserControl.CustomerEntry_NguoiLienLac" %>
<%@ Register Src="Tab_Customer.ascx" TagName="Tab_Customer" TagPrefix="uc1" %>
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
                          <th class="setup01">Trạng thái
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_trang_thai" CssClass="select" Width="150px" runat="server">
                                <asp:ListItem Text="Đang làm" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Đã nghỉ" Value="2"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                       
                    </tr>
                    <tr>
                          <th width="80px" class="setup01">Di động
                        </th>
                        <td class="setup02" >
                            <asp:TextBox ID="txt_field_2" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                          <th width="80px" class="setup01">Điện thoại - Ext
                        </th>
                        <td class="setup02" >
                            <asp:TextBox ID="txt_field_7" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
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
                            <asp:TextBox ID="txt_field_8" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                      <th class="setup01">Chức vụ
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_chuc_vu" CssClass="select" Width="150px" runat="server"></asp:DropDownList>
                        </td>
                        <th class="setup01">Phòng ban
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_phong_ban" CssClass="select" Width="150px" runat="server"></asp:DropDownList>
                        </td>
                    </tr>
                     <tr>
                        <th class="setup01">Giới tính
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_gender" CssClass="select" Width="150px" runat="server">
                                <asp:ListItem Text="Nam" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Nữ" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Khác" Value="3"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <th class="setup01">Danh xưng
                        </th>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_danhxung" CssClass="select" Width="150px" runat="server">
                                <asp:ListItem Text="Anh" Value="Anh"></asp:ListItem>
                                <asp:ListItem Text="Chị" Value="Chị"></asp:ListItem>
                                <asp:ListItem Text="Em" Value="Em"></asp:ListItem>
                                <asp:ListItem Text="Mr" Value="Mr"></asp:ListItem>
                                <asp:ListItem Text="Ms" Value="Ms"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <th class="setup01">Mô tả
                        </th>
                        <td class="setup02" colspan="3">
                            <asp:TextBox ID="txt_field_5" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        <div class="box_bc">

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
                    <asp:TemplateField HeaderText="Danh xưng">
                        <ItemTemplate>
                            <%# Eval("TinhCach") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tên">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkLink" runat="server" Text='<%# Eval("Ten")%>' CommandArgument='<%# Eval("ID") %>' ></asp:LinkButton>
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
                     <asp:TemplateField HeaderText="Di động 2">
                        <ItemTemplate>
                            <%# Eval("Di_Dong2") %>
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
                    <asp:TemplateField HeaderText="Chức vụ">
                        <ItemTemplate>
                            <%# Get_BaseCode_Name(Eval("Chuc_Vu")) %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Mô tả">
                        <ItemTemplate>
                            <%# Eval("Mo_Ta") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    
                </Columns>
                <RowStyle HorizontalAlign="Center" />
                <HeaderStyle HorizontalAlign="Center" />
            </asp:GridView>
        </div>
    </div>
</div>
