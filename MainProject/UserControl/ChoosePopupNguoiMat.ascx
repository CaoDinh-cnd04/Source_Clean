<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ChoosePopupNguoiMat.ascx.cs"
    Inherits="MainProject.UserControl.ChoosePopupNguoiMat" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    }


  <%--  function SetFocus(e) {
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

    }--%>
    function CheckValid() {
        var _MaO = document.getElementById('<%=txtMaO.ClientID %>').value;
        var _TrangThaiO = document.getElementById('<%=ddlTrangThaiO.ClientID %>').value;
        console.log(_TrangThaiO);
        if (_MaO && _TrangThaiO == 0) {
            alert("Vui lòng chọn trạng thái ô đặt !");
            return false;
        }
    }
</script>
<style type="text/css">
    input[type="text"], input[type="password"], textarea, select {
        border: 1px solid #ccc;
        padding: 6px 10px;
        margin-bottom:10px !important;
        font-size: 14px;
        border-radius: 4px;
        box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
        transition: border-color 0.3s, box-shadow 0.3s;
    }
    input[type="file"] {
        margin-bottom: 10px !important;
    }

    .col2_main{display:flex;}

        .col2_main .itm {
            flex: 1;
            padding-right: 20px;
        }
        .anhtho_box img{margin-bottom:10px;}
        .btn_anhtho_Del{
            position: absolute;
    top: 0;
        }
</style>
<div class="sb-box">
    <div class="header">
        <h3>Thông tin người mất
        </h3>
        <asp:LinkButton ID="btnChoose" runat="server" CssClass="button small" OnClick="btnSave_Click" OnClientClick="return CheckValid();"><span>Lưu thông tin</span></asp:LinkButton>
    </div>
    <div class="clear">
    </div>

    <div class="bcont">
            <div class="col2_main">
                <div class="itm">
                    <fieldset>
                        <legend>Thông tin người mất</legend>
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" class="TboardBox">
                            <tr>
                                <th class="setup01" width="120px">Ảnh thờ</th>
                                <td class="setup02">
                                    <div class="anhtho_box" id="div_AnhTho" runat="server" visible="false" style="position: relative;">
                                        <asp:Image ID="img_AnhTho" Height="103px" runat="server" />
                                        <asp:LinkButton ID="btn_XoaAnhTho" Visible="false" runat="server" CssClass="btn_anhtho_Del" OnClick="btn_XoaAnhTho_Click" OnClientClick="return verify();"><img src="/images/ico_delete.png" width="20" alt="Xóa Ảnh" /></asp:LinkButton>
                                        <br />
                                    </div>
                                    <asp:FileUpload ID="file_AnhTho" runat="server" Visible="false" />
                                  
                                </td>
                            </tr>
                            <!-- TÊN -->
                            <tr>
                                <th class="setup01" width="120px">Họ tên</th>
                                <td class="setup02">
                                    <asp:TextBox ID="txtTen" runat="server" CssClass="inputtext" Width="80%" ReadOnly="true" />
                                </td>


                            </tr>
                            <tr>
                                <th class="setup01" width="120px">Pháp danh (Nếu có)</th>
                                <td class="setup02">
                                    <asp:TextBox ID="TxtPhapDanh" runat="server" CssClass="inputtext" Width="80%" ReadOnly="true" />
                                </td>
                            </tr>
                            <tr>
                                <th class="setup01">Địa chỉ</th>
                                <td class="setup02">
                                    <asp:TextBox ID="TxtDiaChi" runat="server" CssClass="inputtext" Width="80%" ReadOnly="true" />
                                </td>
                            </tr>
                            <tr>
                                <th class="setup01">Giới tính</th>
                                <td class="setup02">
                                    <asp:DropDownList ID="ddlGioiTinh" runat="server" CssClass="select" Width="150px" Enabled="false">
                                        <asp:ListItem Value="1">Nam</asp:ListItem>
                                        <asp:ListItem Value="2">Nữ</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>


                            <tr>
                                <th class="setup01">Ngày sinh</th>
                                <td class="setup02">
                                    <radCln:RadDatePicker ID="rdNgaySinh" runat="server" Enabled="false"
                                        CssClass="datePicker"
                                        MinDate="1910-01-01"
                                        MaxDate="2099-12-31"
                                        AllowEmpty="true"
                                        Width="150px">
                                        <DateInput DateFormat="dd/MM/yyyy" />
                                    </radCln:RadDatePicker>
                                </td>
                            </tr>
                            <!-- NGÀY SINH / NGÀY MẤT -->
                            <tr>


                                <th class="setup01">Ngày mất</th>
                                <td class="setup02">
                                    <radCln:RadDatePicker ID="rdNgayMat" runat="server" Enabled="false"
                                        CssClass="datePicker"
                                        AllowEmpty="true"
                                        Width="150px">
                                        <DateInput DateFormat="dd/MM/yyyy" />
                                    </radCln:RadDatePicker>
                                </td>
                            </tr>
                            <!-- TRẠNG THÁI -->
                            <tr>
                                <th class="setup01">Trạng thái</th>
                                <td class="setup02">
                                    <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="select" Width="150px">
                                      <%--  <asp:ListItem Value="0">Mới</asp:ListItem>
                                        <asp:ListItem Value="1">Xử lý</asp:ListItem>
                                        <asp:ListItem Value="2">Đã có vị trí</asp:ListItem>
                                        <asp:ListItem Value="3">Đã đặt tro</asp:ListItem>
                                        <asp:ListItem Value="4">Hủy</asp:ListItem>--%>
                                    </asp:DropDownList>
                                </td>

                            </tr>
                        </table>
                    </fieldset>
                </div>
                
                <div class="itm">
                    <fieldset>
                        <legend>Thông tin vị trí ô đặt</legend>
                        <table width="100%" border="0" cellspacing="0" cellpadding="0" class="TboardBox">
                            <tr>
                                <th class="setup01" width="120px">Mã ô</th>
                                <td class="setup02">
                                    <asp:TextBox ID="txtMaO" runat="server" CssClass="inputtext txt_position" Width="150px" autocomplete="false" />
                                </td>
                            </tr>
                            <!-- TRẠNG THÁI -->
                            <tr>
                                <th class="setup01" width="120px">Trạng thái ô</th>
                                <td class="setup02">
                                    <asp:DropDownList ID="ddlTrangThaiO" runat="server" CssClass="select" Width="150px">
                                        <asp:ListItem Value="0">Chưa có</asp:ListItem>
                                        <asp:ListItem Value="1">Đặt cọc</asp:ListItem>
                                        <asp:ListItem Value="2">Đã sử dụng</asp:ListItem>

                                    </asp:DropDownList>
                                </td>
                                <td colspan="2"></td>
                            </tr>
                            <tr>
                                <th class="setup01" width="120px">Ngày đặt vị trí</th>
                                <td class="setup02">
                                    <radCln:RadDatePicker ID="rdNgayDatViTri" runat="server"
                                        CssClass="datePicker"
                                        AllowEmpty="true"
                                        Width="150px">
                                        <DateInput DateFormat="dd/MM/yyyy" />
                                    </radCln:RadDatePicker>
                                </td>
                            </tr>
                            <!-- NGÀY ĐẶT / MÃ Ô -->



                        </table>
                    </fieldset>
                </div>
               
            </div>
        <!-- table, pagination [end] -->
        <div class=" clear">
        </div>
    </div>
</div>
<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.3/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.3/jquery-ui.min.js"></script>

<style>
.ui-autocomplete {
    max-height: 220px;
    overflow-y: auto;
    overflow-x: hidden;
    border-radius: 6px;
    box-shadow: 0 5px 15px rgba(0,0,0,.15);
}

.ui-menu-item-wrapper {
    padding: 8px 12px;
    font-size: 14px;
}

.ui-state-active {
    background: #0d6efd !important;
    color: #fff !important;
    border-radius: 4px;
}
</style>
<script>
    $(document).ready(function () {

        $(document).on('focus', '.txt_position', function () {

            if ($(this).data('ui-autocomplete')) return;

            $(this).autocomplete({
                minLength: 2,
                delay: 300,
                source: function (request, response) {

                    $.ajax({
                        url: '/Login.aspx/GetPosition',
                        type: 'POST',
                        contentType: 'application/json; charset=utf-8',
                        dataType: 'json',
                        data: JSON.stringify({ p_key: request.term }),
                        success: function (res) {

                            if (!res || !Array.isArray(res.d)) {
                                response([]);
                                return;
                            }

                            response(res.d.map(function (item) {
                                return {
                                    label: item.Name,
                                    value: item.Name,
                                    id: item.ID
                                };
                            }));
                        }
                    });
                },
                select: function (event, ui) {
                    $(this).val(ui.item.value);
                    $(this).data('pos-id', ui.item.id);
                    return false;
                }
            });

        });

    });
</script>
