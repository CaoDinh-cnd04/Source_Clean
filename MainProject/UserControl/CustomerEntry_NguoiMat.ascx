<%@ Control Language="C#" EnableViewState="true" AutoEventWireup="true" CodeBehind="CustomerEntry_NguoiMat.ascx.cs"
    Inherits="MainProject.UserControl.CustomerEntry_NguoiMat" %>
<%@ Register Src="Tab_Customer.ascx" TagName="Tab_Customer" TagPrefix="uc1" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script language="javascript" type="text/javascript">
    $(document).ready(function () {
        
        if (<%=this.CustomerLoginID%> != 0) {
            $('#btnList').remove();
            //$('#<%=btnDelete.ClientID%>').remove();
        }
    });
</script>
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
                <%--<asp:Button ID="btnReset" runat="server" Text="Tạo mới" CssClass="btn-2" OnClick="btnReset_Click" />--%>
                &nbsp;
                <a href='/RenderPopup.aspx?muid=ChoosePopupNguoiMat&CustID=<%=this.Customer_ID %>' class="fancybox btn-2">Tạo mới</a>
                            <asp:Button ID="btnSave" runat="server" Text="Lưu thông tin" CssClass="btn-2" OnClick="btnSave_Click" />
                &nbsp;
                            <asp:Button ID="btnDelete" runat="server" Text="Xóa" CssClass="btn-2"
                                OnClick="btnDelete_Click" OnClientClick="return confirm('Do you want delete it');" />
            </div>
            <div class="pdT20" style="width: 800px; display: none;" >
                <table width="100%" border="0" cellspacing="0" cellpadding="0" class="TboardBox">

                    <!-- TÊN -->
                    <tr>
                        <th class="setup01" width="120px">Họ tên</th>
                        <td class="setup02">
                            <asp:TextBox ID="txtTen" runat="server"
                                CssClass="inputtext" Width="80%" />
                        </td>

                        <th class="setup01">Giới tính</th>
                        <td class="setup02">
                            <asp:DropDownList ID="ddlGioiTinh" runat="server"
                                CssClass="select" Width="150px">
                                <asp:ListItem Value="1">Nam</asp:ListItem>
                                <asp:ListItem Value="2">Nữ</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <th class="setup01" width="120px">Pháp danh (Nếu có)</th>
                        <td class="setup02">
                            <asp:TextBox ID="TxtPhapDanh" runat="server"
                                CssClass="inputtext" Width="80%" />
                        </td>

                        <th class="setup01">Địa chỉ</th>
                        <td class="setup02">
                            <asp:TextBox ID="TxtDiaChi" runat="server"
                                CssClass="inputtext" Width="80%" />
                        </td>
                    </tr>

                    <!-- NGÀY SINH / NGÀY MẤT -->
                    <tr>
                        <th class="setup01">Ngày sinh</th>
                        <td class="setup02">
                            <radCln:RadDatePicker ID="rdNgaySinh" runat="server"
                                CssClass="datePicker"
                                MinDate="1910-01-01"
                                MaxDate="2099-12-31"
                                AllowEmpty="true"
                                Width="150px">
                                <DateInput DateFormat="dd/MM/yyyy" />
                            </radCln:RadDatePicker>
                        </td>

                        <th class="setup01">Ngày mất</th>
                        <td class="setup02">
                            <radCln:RadDatePicker ID="rdNgayMat" runat="server"
                                CssClass="datePicker"
                                AllowEmpty="true"
                                Width="150px">
                                <DateInput DateFormat="dd/MM/yyyy" />
                            </radCln:RadDatePicker>
                        </td>
                    </tr>

                    <!-- NGÀY ĐẶT / MÃ Ô -->
                    <tr>
                        <th class="setup01">Ngày đặt vị trí</th>
                        <td class="setup02">
                            <radCln:RadDatePicker ID="rdNgayDatViTri" runat="server"
                                CssClass="datePicker"
                                AllowEmpty="true"
                                Width="150px">
                                <DateInput DateFormat="dd/MM/yyyy" />
                            </radCln:RadDatePicker>
                        </td>

                        <th class="setup01">Mã ô</th>
                        <td class="setup02">
                            <asp:TextBox ID="txtMaO" runat="server" ReadOnly="true" Enabled="false"
                                CssClass="inputtext" Width="150px" />
                        </td>
                    </tr>
                    <!-- TRẠNG THÁI -->
                   <tr>
                        <th class="setup01">Trạng thái</th>
                        <td class="setup02">
                            <asp:DropDownList ID="ddlTrangThai" runat="server" Enabled="false" CssClass="select" Width="150px">
                            </asp:DropDownList>
                        </td>
                        <td colspan="2"></td>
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
                            <asp:LinkButton ID="lnkLink" runat="server" Text='<%# "- " + Eval("Ten")%>' CommandArgument='<%# Eval("NguoiMat_ID") %>'></asp:LinkButton>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Pháp danh">
                        <ItemTemplate>
                            <%# Eval("PhapDanh") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Giới tính">
                        <ItemTemplate>
                            <%# Eval("GioiTinh").ToString() == "1"? "Nam":"Nữ" %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ngày Sinh">
                        <ItemTemplate>
                            <%# Eval("Ngay_Sinh","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                      <asp:TemplateField HeaderText="Ngày Mất">
                        <ItemTemplate>
                            <%# Eval("Ngay_Mat","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="setup01" HorizontalAlign="center" />
                        <ItemStyle CssClass="setup01" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Ngày Tạo">
                        <ItemTemplate>
                            <%# Eval("Ngay_Tao","{0:dd-MM-yyyy}") %>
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
<script>
    $(document).ready(function () {
        $('.fancybox').fancybox({
            type: 'iframe',
            width: '1100px',
            afterClose: function () {
                parent.location.reload();
                //parent.location.href = "javascript:__doPostBack('ctl00$ContentPlaceHolder1$UCMaVanDon$btnSearch','')";
            }
        });



        //$('.btnEdit_Row').on('click', function () {

        //    var id = $(this).data('id');
        //    if (!id) return;

        //    console.log('1');
            //$.fancybox({
            //    type: 'iframe',
            //    width: 1200,
            //    height: 450,
            //    autoSize: true,
            //    href: "/RenderPopup.aspx?muid=ChoosePopupNguoiMat" + ids,
            //});



            //$.fancybox.open({
            //    type: 'iframe',
            //    href: '/ChoosePopupNguoiMat.ascx?id=' + id,
            //    width: 500,
            //    height: 150,
            //    autoSize: false,
            //    centerOnScroll: true,
            //    overlayOpacity: 0.8,
            //    onComplete: function () {
            //        $('#fancybox-frame').on('load', function () {
            //            // Auto resize nếu cần
            //            // var h = $(this).contents().find('body').height();
            //            // $('#fancybox-content').height(h + 30);
            //        });
            //    }
            //});

        //});

    });

</script>
