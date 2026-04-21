<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="A_NguoiMat_List.ascx.cs"
    Inherits="MainProject.A_NguoiMat_List" %>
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
        <h3>Danh sách người mất</h3>
        <a id="btn_Create" runat="server" visible="false" href="/RenderPopup.aspx?muid=ChoosePopupNguoiMat&action=addnew" class="fancybox button small"><span>Tạo mới</span></a>

        <%--<asp:LinkButton ID="btnExport_Customer" CssClass="button_export" OnClick="btnExport_Click"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>--%>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box pdT10" align="center">
            <table cellpadding="0" cellspacing="0">
                <tr class="trLabelFilter">

                    <td>Tình Trạng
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
                        <asp:DropDownList ID="dl_staff" Visible="false" CssClass="select" Width="130px" runat="server">
                        </asp:DropDownList>
                        <asp:DropDownList ID="dl_status" CssClass="select" Width="130px" runat="server">
                            <asp:ListItem Text="Tất cả" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Gửi thông tin" Value="0"></asp:ListItem>
                            <asp:ListItem Text="Tiếp nhận" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Đã an táng" Value="2"></asp:ListItem>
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
                            <asp:ListItem Text="Tên người mất" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Tên khách hàng" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Mã ô" Value="3"></asp:ListItem>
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
                    <asp:TemplateField HeaderText="Tên">
                        <ItemTemplate>
                            <asp:Label ID="lblTen" CssClass="text002" Text='<%# Eval("Ten") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Pháp Danh">
                        <ItemTemplate>
                            <asp:Label ID="lblChuc_Vu" CssClass="text002" Text='<%#Eval("PhapDanh") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Địa chỉ">
                        <ItemTemplate>
                            <asp:Label ID="lblDi_Dong" CssClass="text002" Text='<%# Eval("DiaChi") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Thân Nhân">
                        <ItemTemplate>
                            <asp:Label ID="lblCustomerID" CssClass="text002" Text='<%# Get_KhachHang(Eval("CustomerID")) %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Ngày Sinh">
                        <ItemTemplate>
                            <%# Eval("Ngay_Sinh","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Ngày Mất">
                        <ItemTemplate>
                            <%# Eval("Ngay_Mat","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Ngày tạo">
                        <ItemTemplate>
                            <asp:Label ID="lblCreate_Date" CssClass="text002" Text='<%# Eval("Ngay_Tao","{0:dd-MM-yyyy}") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>


                <Columns>
                    <asp:TemplateField HeaderText="Vị trí">
                        <ItemTemplate>
                            <%# Eval("Ma_O") %>
                        </ItemTemplate>
                        <ItemStyle Width="150px" CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Tình trạng">
                        <ItemTemplate>
                            <%# Eval("BaseCode_Name") %>
                        </ItemTemplate>
                        <ItemStyle Width="150px" CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            
                            <%--<a href='javascript:' class="btnSaveRow" data-id="<%# Eval("NguoiMat_ID") %>"><img src="/images/ico_save.png" width="20px" /></a>--%>
                            <a href='/RenderPopup.aspx?muid=ChoosePopupNguoiMat&id=<%# Eval("NguoiMat_ID") %>' class="btnEdit_Row fancybox" title="Sửa">
                                <img src="/images/ico_detail.png" width="15px" /></a>&nbsp;
                            <a href='<%# !string.IsNullOrEmpty(Eval("Ma_O") as string) ? string.Format("/Export_Word.aspx&id={0}", Eval("NguoiMat_ID")) : "#" %>'
                                title="Xuất file Word">
                                <img src="/images/word.png" width="15" />
                            </a>
                            &nbsp;
                            <asp:LinkButton ID="btnDelete" CommandArgument='<%# Eval("NguoiMat_ID")%>' CommandName="DeleteItem"
                                OnClientClick="return verify()" runat="server">
                                <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" />
                            </asp:LinkButton>
                        </ItemTemplate>
                        <ItemStyle Width="100px" CssClass="C" />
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

        //    $.fancybox.open({
        //        type: 'iframe',
        //        href: '/ChoosePopupNguoiMat.ascx?id=' + id,
        //        width: 500,
        //        height: 150,
        //        autoSize: false,
        //        centerOnScroll: true,
        //        overlayOpacity: 0.8,
        //        onComplete: function () {
        //            $('#fancybox-frame').on('load', function () {
        //                // Auto resize nếu cần
        //                // var h = $(this).contents().find('body').height();
        //                // $('#fancybox-content').height(h + 30);
        //            });
        //        }
        //    });

        //});

    });

</script>




<!-- Table block 'end' -->
