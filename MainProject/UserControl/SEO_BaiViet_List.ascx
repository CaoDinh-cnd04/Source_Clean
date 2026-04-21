<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="SEO_BaiViet_List.ascx.cs"
    Inherits="MainProject.UserControl.SEO_BaiViet_List" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Src="~/UserControl/SEO_Tab.ascx" TagPrefix="uc1" TagName="SEO_Tab" %>


<script src="/js/100.seo.js?v=103" type="text/javascript"></script>
<link href="/css/seo.css?v=103" rel="stylesheet" type="text/css" />

<asp:HiddenField ID="hdn_ids" Value="" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3 id="h_title"><span><%=this.Request.Params["tName"] %>:</span>
            <uc1:SEO_Tab runat="server" id="SEO_Tab" />
        </h3>

        <asp:LinkButton ID="btnUpdate" CssClass="button small" OnClientClick="return ToggleView('div_Update', 'Update');" runat="server">
                <span>UPDATE</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnDelete_bk" CssClass="button small" Visible="false" Style="float: left; margin-left: 30px;" OnClick="btnDelete_Click" OnClientClick="return check_valid_delete();" runat="server">
                <span>DELETE</span>
        </asp:LinkButton>

        <a onclick="return SEO_Audit();" style="float: left; margin-left: 50px; display: none;" class="button small">
            <span>Audit</span>
        </a>

    </div>
    <div id="div_Update" class="ToggleView" style="display: none; padding: 15px; text-align: center;">
        <script type="text/javascript">

            function ToggleView(p_id, p_type) {
                $('#' + p_id).toggle();
                $('.ToggleView').each(function () {
                    if ($(this).attr('id') != p_id) {
                        $(this).hide();
                    }
                });

                if (p_type == 'Update_ThuHang') {
                    $('#p_guide').html('Từ khoá -> Thứ hạng -> Link');
                    $('#MainContent_ctl00_btnInsert_2').hide();
                    $('#MainContent_ctl00_btnUpdateThuHang').show();

                }
                else if (p_type == 'Insert') {
                    $('#p_guide').html('Từ khoá -> Chi phí -> Cam kết -> Thứ hạng (insert thì vào, update ko vào thứ hạng)');
                    $('#MainContent_ctl00_btnInsert_2').show();
                    $('#MainContent_ctl00_btnUpdateThuHang').hide();
                }
                else if (p_type == 'Update') {
                    $('#p_guide').html('Từ khoá -> Chi phí -> Cam kết -> Thứ hạng (insert thì vào, update ko vào thứ hạng)');
                }
                else if (p_type == 'DataForSEO') {
                    // panel DataForSEO – không cần thêm logic gì thêm
                }

                return false;
            }

            function check_valid_update() {

                var has_key = false;

                if ($('#MainContent_ctl00_txt_keyword_update').val() != '')
                    has_key = true;
                else
                    has_key = Get_Checked_Items('MainContent_ctl00_hdn_ids', 'Vui lòng nhập hoặc chọn các từ khoá cần cập nhật');

                if (has_key) {
                    if ($('#MainContent_ctl00_dl_update_column').val() == '') {
                        alert('Chọn cột update');
                        return false;
                    }
                    if ($('#MainContent_ctl00_txt_update_value').val() == '') {
                        alert('Nhập giá trị update');
                        return false;
                    }
                    return true;
                }
                else
                    return false;
            }

            function check_valid_dataseo() {
                // Nếu có nhập keyword text → bỏ qua validate checkbox, submit luôn
                var keywordText = $('#MainContent_ctl00_txt_dfseo_keywords').val();
                if (keywordText && keywordText.trim() !== '') {
                    return true;
                }
                // Không có text → bắt buộc phải chọn checkbox
                return Get_Checked_Items('MainContent_ctl00_hdn_ids', 'Vui lòng chọn ít nhất 1 từ khoá hoặc nhập tên từ khoá vào ô bên dưới');
            }

            function doPostManual() {
                var p = {
                    weeks: parseInt($('#MainContent_ctl00_txt_dfseo_weeks').val()) || 2,
                    location: $('#MainContent_ctl00_txt_dfseo_location').val().trim() || 'Vietnam',
                    lang: $('#MainContent_ctl00_txt_dfseo_lang').val().trim() || 'vi',
                    se: $('#MainContent_ctl00_txt_dfseo_se').val().trim() || 'google.com.vn',
                    depth: parseInt($('#MainContent_ctl00_txt_dfseo_depth').val()) || 50
                };
                var keywordText = $('#MainContent_ctl00_txt_dfseo_keywords').val().trim();
                var ids = '', seoId = 0, cnt_kw;

                if (keywordText) {
                    // CASE 1: nhập tên keyword text
                    seoId = parseInt($('#MainContent_ctl00_dl_seo').val()) || 0;
                    if (seoId <= 0) { alert('Vui lòng chọn dự án SEO ở bộ lọc phía trên.'); return false; }
                    cnt_kw = keywordText.split('\n').filter(function (x) { return x.trim(); }).length;
                } else {
                    // CASE 2: checkbox IDs
                    if (!Get_Checked_Items('MainContent_ctl00_hdn_ids', 'Vui lòng chọn ít nhất 1 từ khoá hoặc nhập tên keyword vào ô text.'))
                        return false;
                    ids = $('#MainContent_ctl00_hdn_ids').val();
                    if (!ids || ids.replace(/,/g, '').trim() === '') {
                        alert('Vui lòng chọn ít nhất 1 từ khoá.');
                        return false;
                    }
                    cnt_kw = ids.split(',').filter(function (x) { return x.trim(); }).length;
                }

                if (!confirm('Post ' + cnt_kw + ' từ khoá lên DataForSEO ngay?\nKết quả sẽ được lấy tự động sau ~60-90 phút.')) return false;
                $('#btnPostManual span').text('Đang xử lý...');
                $('#btnPostManual').css('pointer-events', 'none');
                $.ajax({
                    url: '/Login.aspx/DataForSEO_PostManual',
                    type: 'POST',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    data: JSON.stringify({
                        ids: ids, seoId: seoId, keywordText: keywordText,
                        weeks: p.weeks, location: p.location, lang: p.lang, se: p.se, depth: p.depth
                    }),
                    success: _postManualSuccess,
                    error: _postManualError
                });
                return false;
            }

            function _postManualSuccess(res) {
                var cnt = res.d;
                var msg = cnt > 0
                    ? '✅ Đã đưa ' + cnt + ' từ khoá vào hàng chờ. XVNETService sẽ post trong ~1 phút. Kết quả có sau 60-90 phút.'
                    : '⚠️ Không có từ khoá nào được cập nhật.';
                $('#lbl_postmanual_msg').text(msg);
                $('#tr_postmanual_msg').show();
                $('#btnPostManual span').text('📤 Post ngay (Manual)');
                $('#btnPostManual').css('pointer-events', '');
            }
            function _postManualError() {
                alert('Lỗi khi gọi server. Vui lòng thử lại.');
                $('#btnPostManual span').text('📤 Post ngay (Manual)');
                $('#btnPostManual').css('pointer-events', '');
            }

            function onSearchTypeChange(sel) {
                if (sel.value == '22') {
                    var d = new Date(Date.now() - 30 * 60000);
                    var fmt = d.getFullYear() + '/'
                        + ('0' + (d.getMonth() + 1)).slice(-2) + '/'
                        + ('0' + d.getDate()).slice(-2) + ' '
                        + ('0' + d.getHours()).slice(-2) + ':'
                        + ('0' + d.getMinutes()).slice(-2);
                    $('#MainContent_ctl00_txtKeyword').val(fmt);
                }
                else if (sel.value == '21' || sel.value == '1') {
                    $('#MainContent_ctl00_txtKeyword').val('');
                }
            }

        </script>
        <div class="search_box pd10 C" style="margin-top: 2px;">
            <div style="display: flex; justify-content: center;">
                <asp:Panel ID="Panel_update" runat="server" DefaultButton="btnUpdate_2">
                    <asp:DropDownList ID="dl_update_column" Width="200px" CssClass="select" runat="server">
                        <asp:ListItem Text="Chọn cột update" Value=""></asp:ListItem>
                        <asp:ListItem Text="Kế hoạch" Value="Ngay_Xong_Bai_Du_Kien"></asp:ListItem>
                        <asp:ListItem Text="Người viết" Value="Nguoi_Viet"></asp:ListItem>
                    </asp:DropDownList>
                    &nbsp;
                <asp:TextBox ID="txt_update_value" CssClass="inputtext" Width="200px" runat="server"></asp:TextBox>
                    &nbsp;
                &nbsp;
                <asp:LinkButton ID="btnUpdate_2" CssClass="button small" runat="server" OnClientClick="return check_valid_update()" OnClick="btnUpdate_Click">
                    <span>Submit</span>
                </asp:LinkButton>

                </asp:Panel>
            </div>
            <asp:TextBox ID="txt_keyword_update" CssClass="inputtext" TextMode="MultiLine" Height="200px" Width="800px" runat="server"></asp:TextBox>
        </div>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box small_mobi" align="center">
            <asp:Panel ID="Panel_search" runat="server" DefaultButton="btnSearch">
                <table class="floatLeft">
                    <tr class="trLabelFilter pc">
                        <td>Dự án
                        </td>
                        <td>Loại
                        </td>
                        <td>Trạng thái
                        </td>
                        <td>Nhóm
                        </td>
                        <td>Từ khoá</td>
                        <td>Tìm theo
                        </td>
                        <td colspan="2">&nbsp;
                        </td>
                    </tr>
                    <tr class="trLabelFilter1">
                        <td>
                            <asp:DropDownList ID="dl_seo" Width="150px" CssClass="select dl_seo" runat="server"
                                OnSelectedIndexChanged="dl_seo_SelectedIndexChanged" AutoPostBack="true">
                                <asp:ListItem Text="Thiên Di" Value="1" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Long Trường Vũ" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Minh Ngọc" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Hừng Á" Value="4"></asp:ListItem>
                                <asp:ListItem Text="BaoBiCatAn" Value="5"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="dl_type" Width="100px" CssClass="select" runat="server">
                                <asp:ListItem Text="Tất cả" Value="-1"></asp:ListItem>
                                <asp:ListItem Text="Chính" Value="1" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Phụ" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Chính & Phụ" Value="12"></asp:ListItem>
                                <asp:ListItem Text="Bảo trì" Value="3"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlStatus" CssClass="select" Width="80px" runat="server">
                                <asp:ListItem Text="Trạng thái" Value="-1"></asp:ListItem>
                                <asp:ListItem Text="Chưa viết" Value="10"></asp:ListItem>
                                <asp:ListItem Text="Đang viết bài" Value="11"></asp:ListItem>
                                <asp:ListItem Text="Viết bài xong" Value="0"></asp:ListItem>
                                <asp:ListItem Text="Duyệt 1 - chéo" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Duyệt 2 - Trinh/Vinh" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Duyệt 3 - Tiến" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Gửi khách đợi duyệt" Value="5"></asp:ListItem>
                                <asp:ListItem Text="Khách đã duyệt" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Đã đăng lên web" Value="6"></asp:ListItem>
                            </asp:DropDownList>
                            <asp:DropDownList ID="dl_staff" Visible="false" Width="100px" CssClass="select" runat="server">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:TextBox ID="txt_nhom" placeholder="nhóm từ khoá" CssClass="inputtext" Width="100px" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:TextBox ID="txt_tu_khoa" placeholder="từ khoá" CssClass="inputtext" Width="120px" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:DropDownList ID="dl_search_type" Width="140px" CssClass="select" runat="server"
                                onchange="onSearchTypeChange(this)">
                                <asp:ListItem Text="Tiêu đề" Selected="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Người viết" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Link hiện tại" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Link tối ưu" Value="8"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:TextBox ID="txtKeyword" CssClass="inputtext" Width="200px" runat="server"></asp:TextBox>
                        </td>
                        <td valign="top">
                            <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                                runat="server">
                        <span>Tìm kiếm</span>
                            </asp:LinkButton>
                        </td>
                    </tr>
                </table>
                <table class="floatRight">
                    <tr class="C">
                        <td>View meta</td>
                        <td>View text</td>
                        <td>Total </td>
                        <td>PageSize </td>
                    </tr>
                    <tr class="C  trLabelFilter1">
                        <td>
                            <input id="chk_view_meta" type="checkbox">
                        </td>
                        <td>
                            <asp:CheckBox ID="chk_label" Text="" Checked="false" runat="server" />
                        </td>
                        <td class="B">
                            <asp:Label ID="lbl_total" runat="server" Text=""></asp:Label></td>
                        <td>
                            <asp:TextBox ID="txt_pageSize" Text="200" CssClass="inputtext" Width="30px" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
            <div class=" clear">
            </div>
        </div>
        <div class=" clear">
        </div>
        <div class='box_scroll_wrap'>
            <asp:GridView ID="gvList" runat="server" CssClass="infotable" AutoGenerateColumns="false"
                AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gvList_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderStyle-Width="25px">
                        <HeaderTemplate>
                            <input type="checkbox" onclick="check_all(this)" />
                        </HeaderTemplate>
                        <ItemTemplate>
                            <input type="checkbox" class="iten_chk" rel="<%#Eval("ID_Keyword") %>" />
                        </ItemTemplate>
                        <ItemStyle CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            STT
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("NUM")%>
                        </ItemTemplate>
                        <ItemStyle Width="30px" CssClass="C " />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Từ khoá">
                        <ItemTemplate>
                            <b>
                                <%# Eval("Keyword") %>
                            </b>
                            <table width="100%" class="tbl2">
                                <tr>
                                    <td>Nhóm</td>
                                    <td><%# "" %></td>
                                </tr>
                                <tr>
                                    <td>Loai</td>
                                    <td><%# "" %></td>
                                </tr>
                            </table>
                        </ItemTemplate>
                        <HeaderStyle CssClass="td_nhom hidden1 " />
                        <ItemStyle CssClass="td_nhom  hidden1" Width="180px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Tiêu đề">
                        <ItemTemplate>
                            <a href='/RenderMain.aspx?muid=TSEO_BaiViet_Detail&idKeyword=<%# Eval("ID_Keyword") %>' target='blank' id='keyword_<%# Eval("ID_Keyword") %>'>
                                <%# Eval("Title") %>
                            </a>
                            <div>
                                <table width="100%" class="tbl2">
                                    <tr>
                                        <td>Meta Title</td>
                                        <td><%# Eval("MetaTitle") %></td>
                                    </tr>
                                    <tr>
                                        <td>Meta Des</td>
                                        <td><%# Eval("MetaDescription") %></td>
                                    </tr>
                                </table>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>


                <Columns>
                    <asp:TemplateField HeaderText="Link">
                        <HeaderTemplate>
                            Link
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="renderClick-bk" etype="Str1" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Str1") %>' guide="">
                                <a href='<%# Eval("Str1") %>' target="_blank">Trên Google</a>
                            </div>
                            <div class="renderClick-bk" etype="Link" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Link") %>' guide="">
                                <a href='<%# Eval("Link") %>' id='link_toi_uu_<%#Eval("ID_Keyword") %>' target="_blank" class='diff_0'>Trên Web</a>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" Width="80px" />
                    </asp:TemplateField>
                </Columns>

                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Last update
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("Modify_Date","{0:yyyy-MM-dd }") %>
                            <span class="small"><%# Eval("Modify_Date","{0: HH:mm}") %></span>
                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Trạng thái">
                        <ItemTemplate>
                            <div class="renderClick-bk" id-keyword="<%# Eval("ID_Keyword") %>" ctr-type="select" etype="Trang_Thai_Viet_Bai" val='<%# Eval("Status") %>'>
                                <%#Eval("Status") %>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass=" C renderClick" Width="80px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Người viết">
                        <ItemTemplate>
                            <div class="renderClick-bk" id-keyword="<%# Eval("ID_Keyword") %>" etype="Nguoi_Viet" val='<%# Eval("USER_NAME") %>' guide="">
                                <%# Eval("USER_NAME") %>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="renderClick C" Width="80px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Detail">
                        <ItemTemplate>
                            <a href='/RenderMain.aspx?muid=TSEO_BaiViet_Detail&idKeyword=<%# Eval("ID_Keyword") %>' class='detail_1' target='blank'>Detail</a>
                        </ItemTemplate>
                        <ItemStyle CssClass="C " />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <ItemTemplate>
                            <div>
                                <asp:LinkButton ID="btnDelete" CommandArgument='<%# Eval("ID_BaiViet")%>' CommandName="DeleteItem"
                                    OnClientClick="return verify()" runat="server" ToolTip="Xóa">
                                    <img src="/images/ico_delete.png" />
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                        <ItemStyle Width="60px" CssClass="C col_action1" />
                    </asp:TemplateField>
                </Columns>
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


<div style="display: none;">

    <div id="div_total">
        <asp:Repeater ID="rpt_total" runat="server">
            <ItemTemplate>
                <span><%#Eval("Column1") %></span>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <div id="div_data" style="padding: 15px;">
        <p></p>
        <textarea id="txt_data" class="ctr_data" style="width: 500px; height: 200px;"></textarea>
    </div>

    <div id="div_Loai_Nhom" style="padding: 15px;">
        <p></p>
        <select id="dl_Loai_Nhom" class="select ctr_data" style="width: 150px;">
            <option value="1">Chính</option>
            <option value="2">Phụ</option>
            <option value="3">Bảo trì</option>
        </select>
    </div>

    <div id="div_Trang_Thai_Viet_Bai" style="padding: 15px;">
        <p></p>
        <select id="dl_Trang_Thai_Viet_Bai" class="select ctr_data" style="width: 150px;">
            <option value="10">Chưa viết</option>
            <option value="11">Đang viết bài</option>
            <option value="0">Viết bài xong</option>
            <option value="1">Duyệt 1 - chéo</option>
            <option value="2">Duyệt 2 - Trinh/Vinh</option>
            <option value="3">Duyệt 3 - Tiến</option>
            <option value="5">Gửi khách đợi duyệt</option>
            <option value="4">Khách đã duyệt</option>
            <option value="6">Đã đăng lên web</option>
        </select>
    </div>

</div>

<script type="text/javascript">
    $(document).ready(function () {

        document.title = "SEO - Bài viết";

        Render_Event();
      <%--  if (<%=this.UserID%> == 129 || <%=this.UserID%> == 203 || <%=this.UserID%> == 199
            || <%=this.UserID%> == 1220
            || <%=this.UserID%> == 218 || '<%=this.Role_Name.ToUpper()%>' == 'TUVAN') {
            $('.td_chiphi').show();
            //$('.td_chiphi').hide();
        }--%>

        $('.total_chiphi').html($('#total_chiphi').html());

        $('.fancybox').fancybox({
            type: 'inline',
            width: 800,
            height: 300,
            autoSize: false,
        });


        check_meta();
    });

    function check_meta() {
        $('.div_meta').each(function () {
            var _id = $(this).attr('rel');

            var _arr = $(this).find('td');
            var _title = $(_arr[1]).html();
            var _des = $(_arr[3]).html();
            if (_title == '' && _des == '') {
                $('#meta_' + _id).remove();
                $('#link_meta_' + _id).remove();
            }
            else if (_title == '' || _des == '') {
                $('#link_meta_' + _id).css('color', 'red');

            }
        });
    }

</script>

<style>
    
</style>
