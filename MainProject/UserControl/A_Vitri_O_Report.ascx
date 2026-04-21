<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="A_Vitri_O_Report.ascx.cs"
    Inherits="MainProject.A_Vitri_O_Report" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>



<div class="sb-box">
    <div class="header">
        <h3>Sơ đồ trực quan</h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box pdT10" align="center">
            <table cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td>
                        <table cellpadding="0" cellspacing="0">
                            <tr class="trLabelFilter1">
                                <td>
                                    <asp:DropDownList ID="dl_khuvuc_tang" Width="150px" CssClass="select" runat="server">
                                        <asp:ListItem Text="Lầu 1" Value="L1"></asp:ListItem>
                                        <asp:ListItem Text="Lầu 2" Value="L2"></asp:ListItem>
                                        <asp:ListItem Text="Lầu 3" Value="L3"></asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnSearch" CssClass="button small" runat="server" OnClick="btnSearch_Click">
                                            <span>Xem sơ đồ</span>
                                    </asp:LinkButton>
                                </td>

                            </tr>
                        </table>
                    </td>

                    <td style="text-align: right;">
                        <div class="trangthai_small">
                            <h4>Trạng thái</h4>
                            : 
                            <span class='trangthai_0'></span>Trống
                            <span class='trangthai_1'></span>Đặt chỗ
                            <span class='trangthai_2'></span>Có tro cốt
                        </div>
                    </td>
                </tr>
            </table>
        </div>
        <div class=" clear">
        </div>
        <div>

            <!-- KHU A -->
            <div class="zone-container">
                <div class="zone-title">Khu A (192 ô - 4 tầng)</div>
                <div id="khu-a" class="grid-wrapper grid-large">
                    <asp:Repeater ID="rpt_A" runat="server">
                        <ItemTemplate>
                            <div class='cell trangthai_<%# Eval("TrangThai") %>' title='<%# Eval("Ten") %> - <%# Eval("Ma_O") %>' data-id='<%# Eval("NguoiMat_ID") %>'>
                                <%# Eval("Tang_ID") %><%# Eval("O_So","{0:00}") %>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <!-- KHU B -->
            <div class="zone-container">
                <div class="zone-title">Khu B (192 ô - 4 tầng)</div>
                <div id="khu-b" class="grid-wrapper grid-large">
                    <asp:Repeater ID="rpt_B" runat="server">
                        <ItemTemplate>
                            <div class='cell trangthai_<%# Eval("TrangThai") %>' title='<%# Eval("Ten") %> - <%# Eval("Ma_O") %>' data-id='<%# Eval("NguoiMat_ID") %>'>
                                <%# Eval("Tang_ID") %><%# Eval("O_So","{0:00}") %>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <!-- Container ghép 2 khu nhỏ nằm cạnh nhau (trên PC) -->
            <div style="display: flex; gap: 20px; flex-wrap: wrap;">

                <!-- KHU MT -->
                <div class="zone-container small-zone" style="flex: 1; min-width: 300px;">
                    <div class="zone-title">Mặt trước (32 ô - 4 tầng)</div>
                    <div id="khu-mt" class="grid-wrapper grid-small">
                        <asp:Repeater ID="rpt_MT" runat="server">
                            <ItemTemplate>
                                <div class='cell trangthai_<%# Eval("TrangThai") %>' title='<%# Eval("Ma_O") %>' data-id='<%# Eval("NguoiMat_ID") %>'>
                                    <%# Eval("Tang_ID") %><%# Eval("O_So","{0:00}") %>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- KHU MS -->
                <div id="khu-ms" class="zone-container small-zone" style="flex: 1; min-width: 300px;">
                    <div class="zone-title">Mặt sau (32 ô - 4 tầng)</div>
                    <div  class="grid-wrapper grid-small">
                        <asp:Repeater ID="rpt_MS" runat="server">
                            <ItemTemplate>
                                <div class='cell trangthai_<%# Eval("TrangThai") %>' title='<%# Eval("Ma_O") %>' data-id='<%# Eval("NguoiMat_ID") %>'>
                                    <%# Eval("Tang_ID") %><%# Eval("O_So","{0:00}") %>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

            </div>
        </div>
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block 'end' -->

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

    if (!$('#khu-ms .cell').length)
        $('#khu-ms').remove();




    $('.cell').click(function () {
       
        var id = $(this).data('id');
        if (!id) return;

        console.log(id);

            $.fancybox.open({
                type: 'iframe',
                href: '/RenderPopup.aspx?muid=ChoosePopupNguoiMat&action=view&id=' + id,
                width: 1100
                //height: 150,
                //autoSize: false,
                //centerOnScroll: true,
                //overlayOpacity: 0.8,
                //onComplete: function () {
                //    $('#fancybox-frame').on('load', function () {
                //        // Auto resize nếu cần
                //        // var h = $(this).contents().find('body').height();
                //        // $('#fancybox-content').height(h + 30);
                //    });
                //}
            });
    })

</script>

<style>

    /* Container bao quanh mỗi khu */
    .zone-container {
        background: #fff;
        margin-bottom: 30px;
        padding: 15px;
        border-radius: 8px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        overflow-x: auto; /* Cho phép cuộn ngang nếu bảng quá rộng */
    }

    .zone-title {
        margin: 0 0 10px 0;
        font-size: 18px;
        font-weight: bold;
        color: #0056b3;
        border-left: 5px solid #0056b3;
        padding-left: 10px;
    }

    /* --- Cấu hình Grid chung --- */
    .grid-wrapper {
        display: grid;
        gap: 2px; /* Khoảng cách giữa các ô */
        margin-bottom: 10px;
    }

    /* --- Cấu hình riêng cho Khu A & B (192 ô, 4 tầng -> 48 cột) --- */
    .grid-large {
        /* Tạo đúng 48 cột bằng nhau */
        grid-template-columns: repeat(48, 1fr);
        /* Đặt chiều rộng tối thiểu để ô không bị bóp méo, sẽ xuất hiện thanh cuộn */
        min-width: 1400px;
    }

    /* --- Cấu hình riêng cho Khu MT & MS (32 ô, 4 tầng -> 8 cột) --- */
    .grid-small {
        /* Tạo đúng 8 cột bằng nhau */
        grid-template-columns: repeat(8, 1fr);
        /* Bảng nhỏ không cần min-width quá lớn */
        max-width: 600px;
    }

    /* --- Style cho ô (Cell) --- */
    .cell {
        border: 1px solid cornflowerblue;
        text-align: center;
        font-size: 11px;
        padding: 8px 2px;
        cursor: pointer;
        transition: all 0.2s;
        border-radius: 2px;
    }

        .cell:hover {
            background-color: #28a745; /* Màu xanh lá khi di chuột */
            border-color: #1e7e34;
            transform: scale(1.1); /* Phóng to nhẹ */
            z-index: 1; /* Nổi lên trên */
        }

    /* Màu riêng cho tiêu đề các khu nhỏ để dễ phân biệt */
    .small-zone .zone-title {
        color: #d63384;
        border-left-color: #d63384;
    }
</style>
<style>
    .guide {
        padding: 2px 10px;
        border: 1px solid #f9f9f9;
    }

    .trangthai, .trangthai_small span {
        display: block;
        width: 10px;
        height: 10px;
        border-radius: 3px;
        border: 1px solid #c0c0c0;
        border-color: cornflowerblue;
    }

    .trangthai_small {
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
            border: 1px solid #c0c0c0;
            margin-right: 5px;
            margin-left: 10px;
        }


.trangthai_0 {
    background: #fff;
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
