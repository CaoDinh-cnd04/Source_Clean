<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="A_Vitri_O_List.ascx.cs"
    Inherits="MainProject.A_Vitri_O_List" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script language="JAVASCRIPT" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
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
</script>

<div class="sb-box">
    <div class="header">
        <h3>Quản lý Vị trí - Ô</h3>
        <a href="/RenderMain.aspx?muid=A_HocVienEntry&action=addnew"
            class="button small" style="display: none;"><span>Insert</span></a>

        <asp:LinkButton ID="btnExport_Customer" CssClass="button_export" OnClick="btnExport_Click" Visible="false"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box pdT10" align="center">
            <table cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td>
                        <table cellpadding="0" cellspacing="0">
                            <tr class="trLabelFilter">
                                <td>Tình trạng</td>
                                <td>Từ ngày
                                </td>
                                <td>Đến ngày
                                </td>
                                <td>Lầu - Khu vực</td>
                                <td>Tìm theo
                                </td>
                                <td colspan="2">&nbsp;
                                </td>
                            </tr>
                            <tr class="trLabelFilter1">
                                <td>
                                    <asp:DropDownList ID="dl_status" CssClass="select" Width="130px" runat="server">
                                        <asp:ListItem Text="Tất cả" Value="-1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Trống" Value="0"></asp:ListItem>
                                        <asp:ListItem Text="Đặt chỗ" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Có tro cốt" Value="2"></asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <radCln:RadDatePicker ID="txtFromDate" CssClass="datePicker" AllowEmpty="false" MinDate="2026-01-01"
                                        runat="server" MaxDate="2199-12-16">
                                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                                            DateFormat="yyyy/MM/dd">
                                        </DateInput>
                                        <PopupButton Visible="true"></PopupButton>
                                    </radCln:RadDatePicker>
                                </td>
                                <td>
                                    <radCln:RadDatePicker ID="txtToDate" CssClass="datePicker" AllowEmpty="false" MinDate="2026-01-01"
                                        runat="server" MaxDate="2199-12-16">
                                        <DateInput DisplayPromptChar="_" PromptChar=" " Width="80px" onclick="ToggleSecondPopup_1(this.id)"
                                            DateFormat="yyyy/MM/dd">
                                        </DateInput>
                                        <PopupButton Visible="true"></PopupButton>
                                    </radCln:RadDatePicker>
                                </td>
                                <td>
                                    <asp:DropDownList ID="dl_khuvuc_tang" Width="150px" CssClass="select" runat="server">
                                        <asp:ListItem Text="Chọn lầu - khu vực" Value=""></asp:ListItem>
                                        <asp:ListItem Text="Lầu 1" Value="L1"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 1 - Khu A" Value="L1_A"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 1 - Khu B" Value="L1_B"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 1 - Khu mặt trước" Value="L1_MT"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 1 - Khu mặt sau" Value="L1_MS"></asp:ListItem>

                                        <asp:ListItem Text="Lầu 2" Value="L2"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 2 - Khu A" Value="L2_A"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 2 - Khu B" Value="L2_B"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 2 - Khu mặt trước" Value="L2_MT"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 2 - Khu mặt sau" Value="L2_MS"></asp:ListItem>

                                        <asp:ListItem Text="Lầu 3" Value="L3"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 3 - Khu A" Value="L3_A"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 3 - Khu B" Value="L3_B"></asp:ListItem>
                                        <asp:ListItem Text="-> Lầu 3 - Khu mặt trước" Value="L3_MT"></asp:ListItem>


                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <asp:DropDownList CssClass="select" ID="dl_search_type" Width="120px" runat="server">
                                        <asp:ListItem Text="Mã ô" Value="1" Selected="True"></asp:ListItem>
                                        <asp:ListItem Text="Tên gia đình" Value="2"></asp:ListItem>
                                        <asp:ListItem Text="Tên người mất" Value="3"></asp:ListItem>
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
                    </td>
                    <td style="text-align:right;">
                        Total: <asp:Label ID="lbl_total" runat="server" Text="150"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
        <div class=" clear">
        </div>
        <div class=" guide">
            <div class="trangthai_small">
                <h4>Trạng thái</h4>
                : 
                <span class='trangthai_0'></span>Trống
                <span class='trangthai_1'></span>Đặt chỗ
                <span class='trangthai_2'></span>Có tro cốt
            </div>
        </div>
        <div class=" clear">
        </div>
        <div>
            <asp:GridView ID="gvList" runat="server" CssClass="infotable" AutoGenerateColumns="false" OnRowCommand="gvList_RowCommand"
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
                    <asp:TemplateField HeaderText="Mã ô">
                        <ItemTemplate>
                            <%# Eval("Ma_O") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Trạng thái">

                        <ItemTemplate>
                            <span class='trangthai trangthai_<%# Eval("TrangThai") %>' title="<%# Eval("TrangThai") %>"></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Lầu">
                        <ItemTemplate>
                            <%# Eval("Lau_ID") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Khu vực">
                        <ItemTemplate>
                            <%# Eval("KhuVuc_ID") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Tầng">
                        <ItemTemplate>
                            <%# Eval("Tang_ID") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <Columns>
                    <asp:TemplateField HeaderText="Ô số">
                        <ItemTemplate>
                            <%# Eval("O_So") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Gia đình">
                        <ItemTemplate>
                            <%# Eval("CustomerName") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <%--<Columns>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# BindURLAddParam("Hoc_Vien_ID", Eval("Hoc_Vien_ID"))%>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" /></asp:HyperLink>
                        <asp:LinkButton ID="btnDelete"  CommandArgument='<%# Eval("Hoc_Vien_ID")%>' CommandName="DeleteItem" 
                            OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" />
                        </asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle Width="60px" CssClass="C" />
                </asp:TemplateField>
            </Columns>--%>
            </asp:GridView>
        </div>
        <div class="pagination">
            <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="Pager_PageIndexChanged"
                Width="410px" />
        </div>
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block 'end' -->
<style>
    .guide {
        padding: 2px 10px;
        border: 1px solid #f9f9f9;
    }

    .trangthai, .trangthai_small span {
        display: block;
        width: 20px;
        height: 20px;
        border-radius: 50%;
        border: 1px solid #c0c0c0;
        border-color: cornflowerblue;
    }

    .trangthai_small {
        font-size: 7pt;
        padding-top: 10px;
    }

        .trangthai_small h4 {
            display: inline-block;
            font-size: 10pt;
            font-family: Arial;
            text-decoration: none;
            font-variant: normal;
        }


        .trangthai_small span {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            border: 1px solid #c0c0c0;
            margin-right: 5px;
            margin-left: 10px;
        }



    .trangthai_1 {
        border-color: #fbb50d;
        background: linear-gradient( to right, #fbb50d 0%, #fbb50d 50%, #ffffff 50%, #ffffff 100% );
    }

    .trangthai_2 {
        border-color: red;
        background-color: red;
    }
</style>
