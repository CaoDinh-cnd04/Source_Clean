
<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Khoa_Hoc_Entry_HocVien.ascx.cs" Inherits="MainProject.UserControl.Khoa_Hoc_Entry_HocVien" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<%@ Register Src="Tab_KhoaHoc.ascx" TagName="Tab_KhoaHoc" TagPrefix="uc1" %>


<script type="text/javascript">
    function Update_Khoa_Hoc_Hoc_Vien(p_id, p_obj, p_type) {
        var p_value = $(p_obj).val();
        $.ajax({
            type: "POST",
            url: "/Login.aspx/Update_Khoa_Hoc_Hoc_Vien",
            data: "{id:" + p_id
                    + ",p_value:'" + p_value
                    + "',type:" + p_type
                    + "}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                $(p_obj).val(response.d);
            },
            error: function (XMLHttpRequest, textStatus, errorThrown, response) {
                alert('Update_Khoa_Hoc_Hoc_Vien: ' + textStatus + " : " + errorThrown);
                console.log(response.d);
            }
        });
    }

    function ChoosePopupHocVien() {
        window.open("/Renderpopup.aspx?muid=ChoosePopupHocVien", "ChoosePopupHocVien", "menubar=no,width=1200,height=600,scrollbars=yes");
        return false;
    }

</script>
<asp:HiddenField ID="hdn_hocvien_id" Value="0" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>Học viên khóa học
        </h3>
        <a class="button small" id="btnList" href="/RenderMain.aspx?muid=Khoa_Hoc_<%=this.KhoaHocType %>"><span>Về danh sách</span></a>
    </div>
    <div class="clear">
    </div>
    <uc1:Tab_KhoaHoc ID="Tab_KhoaHoc1" Loai="<%=this.KhoaHocType %>" runat="server" />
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
                <table border="0" cellspacing="0" cellpadding="0">
                    <tr>
                        <td class="setup01">Học Viên
                        </td>
                        <td class="setup02 pdB5">
                            <asp:Label ID="lblHocVien" runat="server" Text=""></asp:Label>
                            &nbsp;
                        <asp:LinkButton ID="btnChoose_Cus" OnClientClick='return ChoosePopupHocVien();' runat="server"
                            CssClass="button small"><span>Chọn học viên</span></asp:LinkButton>
                            <%--<asp:DropDownList ID="dl_hocvien" CssClass="select" onchange='Get_Staff(this.value)' runat="server"></asp:DropDownList>--%>
                        </td>

                    </tr>
                    <tr class="<%= this.KhoaHocType == "Public"?"":"hidden" %>">
                        <td class="setup01">Loại phí
                        </td>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_loai_phi" CssClass="select" runat="server">
                            </asp:DropDownList>
                        </td>

                    </tr>
                    <tr class="<%= this.KhoaHocType == "Public"?"":"hidden" %>">
                        <td class="setup01">Trạng thái đóng phí
                        </td>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_trang_thai_dong_phi" CssClass="select" runat="server">
                                <asp:ListItem Text="Đã đóng" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Chưa đóng" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Hoàn phí" Value="3"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr class="<%= this.KhoaHocType == "Public"?"":"hidden" %>">
                        <td class="setup01" width="120px">Ngày đóng
                        </td>
                        <td class="setup02">
                            <%--  <asp:TextBox ID=""  runat="server" CssClass="inputtext" ></asp:TextBox>--%>
                            <radCln:RadDatePicker ID="txtNgay_Dong" MinDate="1999-01-01" CssClass="datePicker"
                                Width="120px" AllowEmpty="false" runat="server" MaxDate="2099-12-16">
                                <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ShowPopupCalendar(this.id)"
                                    DateFormat="yyyy/MM/dd" Width="170px">
                                </DateInput>
                                <PopupButton Visible="true"></PopupButton>
                            </radCln:RadDatePicker>
                        </td>
                    </tr>
                    <tr class="<%= this.KhoaHocType == "Public"?"":"hidden" %>">
                        <td class="setup01" width="120px">Hình thức đóng
                        </td>
                        <td class="setup02">
                            <asp:TextBox ID="txtHinh_Thuc_Dong" runat="server" CssClass="inputtext"></asp:TextBox>
                        </td>
                    </tr>

                    <tr class="<%= this.KhoaHocType == "Public"?"":"hidden" %>">
                        <td class="setup01" width="120px">Số hóa đơn
                        </td>
                        <td class="setup02">
                            <asp:TextBox ID="txtSo_Hoa_Don" runat="server" CssClass="inputtext"></asp:TextBox>
                        </td>
                    </tr>
                    <tr class="<%= this.KhoaHocType == "Public"?"":"hidden" %>">
                        <td class="setup01" width="120px">Ngày Xuất
                        </td>
                        <td class="setup02">
                            <%--<asp:TextBox ID="" runat="server" CssClass="inputtext" ></asp:TextBox>--%>
                            <radCln:RadDatePicker ID="txtNgay_Xuat" MinDate="1999-01-01" CssClass="datePicker"
                                Width="120px" AllowEmpty="false" runat="server" MaxDate="2099-12-16">
                                <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ShowPopupCalendar(this.id)"
                                    DateFormat="yyyy/MM/dd" Width="170px">
                                </DateInput>
                                <PopupButton Visible="true"></PopupButton>
                            </radCln:RadDatePicker>
                        </td>
                    </tr>
                    <tr>
                        <td class="setup01">Tình trạng học
                        </td>
                        <td class="setup02">
                            <asp:DropDownList ID="dl_tinh_trang_hoc" CssClass="select" runat="server">
                                <asp:ListItem Text="Chưa học" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Đã học" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Chuyển khóa" Value="3"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>

                    <%--<tr>
                        <td class="setup01" width="120px">Nhân viên tư vấn
                        </td>
                        <td class="setup02">
                            <asp:TextBox ID="txt_field_1" ReadOnly="true" runat="server" CssClass="inputtext"></asp:TextBox>
                        </td>
                    </tr>--%>
                </table>
            </div>
        </div>
        <div>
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
                    <asp:TemplateField HeaderText="Học viên">
                        <ItemTemplate>
                            <div>
                                <asp:LinkButton ID="lnkLink" runat="server" Text='<%# Eval("Ten")%>' CommandArgument='<%# Eval("ID") %>'></asp:LinkButton>
                            </div>
                            <div style="padding-top: 5px;">
                                <table class="tbl_none">
                                    <tr>
                                        <td>Giới tính</td>
                                        <td>: <%#Eval("Gender").ToString()=="1"?"Nam":"Nữ" %></td>
                                    </tr>
                                    <tr>
                                        <td>Ngày sinh</td>
                                        <td>: <%#Eval("Birthday","{0:yyy-MM-dd}") %></td>
                                    </tr>
                                    <tr>
                                        <td>Điện thoại</td>
                                        <td>: <%#Eval("Di_Dong") %></td>
                                    </tr>
                                    <tr>
                                        <td>Email</td>
                                        <td>: <a href="mailto:<%#Eval("Email") %>"><%#Eval("Email") %></a></td>
                                    </tr>
                                    <tr>
                                        <td>Chức vụ</td>
                                        <td>: <%#Eval("Chuc_Vu") %>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Công ty">
                        <ItemTemplate>
                            <%# Eval("CustomerName") %><br />
                            <a target="_blank" href='/RenderMain.aspx?muid=CustomerEntry&ID=<%#Eval("CustomerID") %>'>(Xem thêm)</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Loại phí">
                        <ItemTemplate>
                            <%# Eval("Phi_Hoc_P","{0:N0}") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Đóng phí & Hoá đơn">
                        <ItemTemplate>
                            <div>
                                <%# this.KhoaHocType == "Public"?Eval("Trinh_Trang_Dong_Phi_P").ToString() == "1"? "Đã đóng" : Eval("Trinh_Trang_Dong_Phi_P").ToString() == "2"? "Chưa đóng" : "Hoàn phí":"" %>
                            </div>
                            <div style='display: <%#Eval("Trinh_Trang_Dong_Phi_P").ToString() == "1"?"":"none"%>'>
                                Ngày: <%# Eval("Ngay_Dong_Phi","{0:yyy-MM-dd}") %><br />
                                Hình thức: <%# Eval("Hinh_Thuc_Dong") %><br />
                                <input type='text' class="txt_edit hidden" onchange="Update_Khoa_Hoc_Hoc_Vien(<%#Eval("ID")%>, this, 2)" value=' <%# Eval("Hinh_Thuc_Dong") %>' />
                                <div style="padding-top: 5px">
                                    <input type='text' class="txt_edit hidden" onchange="Update_Khoa_Hoc_Hoc_Vien(<%#Eval("ID")%>, this, 4)" value=' <%# Eval("So_Hoa_Don") %>' />
                                    Số hoá đơn: <%# Eval("So_Hoa_Don") %><br />
                                    Ngày xuất: <%# Eval("Ngay_Xuat","{0:yyy-MM-dd}") %>
                                </div>
                            </div>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Left" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Tình trạng học">
                        <ItemTemplate>
                            <%# Eval("Tinh_Trang_Hoc").ToString() == "1"? "Chưa học" : Eval("Tinh_Trang_Hoc").ToString() == "2"? "Đã học" : "Chuyển khóa" %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <%-- <asp:TemplateField HeaderText="Nhân viên chăm sóc">
                        <ItemTemplate>
                            <%# Eval("USER_NAME")%>
                        </ItemTemplate>
                    </asp:TemplateField>--%>
                </Columns>
                <RowStyle HorizontalAlign="Center" />
                <HeaderStyle HorizontalAlign="Center" />
            </asp:GridView>

        </div>
    </div>
</div>
<script type="text/javascript">
    function Get_Staff(p_search_key) {
        $.ajax({
            type: "POST",
            url: "/Login.aspx/Get_Staff",
            data: "{p_search_key:'" + p_search_key + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                if (response.d != null) {
                   <%-- $('#<%=txt_field_1.ClientID%>').val(response.d.Name);--%>
                    <%--$('#<%=dl_hocvien.ClientID%>').val(response.d.ID);--%>
                    //console.log(response.d.Name);
                }
                else {
                    <%--$('#<%=txt_field_1.ClientID%>').val("Null");--%>
                   <%-- $('#<%=dl_hocvien.ClientID%>').val('0');--%>
                }
            },
            error: function (XMLHttpRequest, textStatus, errorThrown) {
            }
        });
    }
</script>

