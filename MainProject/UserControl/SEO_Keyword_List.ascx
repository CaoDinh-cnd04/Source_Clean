<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="SEO_Keyword_List.ascx.cs"
    Inherits="MainProject.UserControl.TSEO_Keyword_List" %>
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

        <asp:LinkButton ID="LinkButton3" CssClass="button small" OnClientClick="return ToggleView('div_Insert', 'Update_ThuHang');" runat="server">
                <span>Update thứ hạng</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnInsert" CssClass="button small" OnClientClick="return ToggleView('div_Insert', 'Insert');" runat="server">
                <span>INSERT</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnUpdate" CssClass="button small" OnClientClick="return ToggleView('div_Update', 'Update');" runat="server">
                <span>UPDATE</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnImportDataForSEO" CssClass="button small" OnClientClick="return ToggleView('div_DataForSEO', 'DataForSEO');" runat="server">
                 <span>Lấy thứ hạng (chờ)</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnDelete" CssClass="button small" Style="float: left; margin-left: 130px;" OnClick="btnDelete_Click" OnClientClick="return check_valid_delete();" runat="server">
                <span>DELETE</span>
        </asp:LinkButton>


        <!--
        <a onclick="return check_index();" style="float: left; margin-left: 50px;" class="button small">
            <span>Kiểm tra thứ hạng</span>
        </a>
            -->
        <a onclick="return SEO_Audit();" style="float: left; margin-left: 50px;" class="button small">
            <span>Audit</span>
        </a>

        <asp:LinkButton ID="btnAddKeyword" CssClass="button small" OnClientClick="return openAddKeyword();" runat="server">
            <span>Thêm từ khoá</span>
        </asp:LinkButton>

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

            function check_all(chk) {
                var checked = chk.checked;
                $('.iten_chk').each(function () {
                    $(this).prop('checked', checked);
                });
                update_hdn_ids();
            }

            function update_hdn_ids() {
                var ids = [];
                $('.iten_chk:checked').each(function () {
                    ids.push($(this).attr('rel'));
                });
                $('#<%= hdn_ids.ClientID %>').val(ids.join(','));
            }

            // Tự động cập nhật hdn_ids khi click từng checkbox
            $(document).on('change', '.iten_chk', function () {
                update_hdn_ids();
                // Nếu bỏ check 1 item thì bỏ check header
                if (!this.checked) {
                    $('input[onclick="check_all(this)"]').prop('checked', false);
                }
                // Nếu tất cả đã check thì check header
                var total = $('.iten_chk').length;
                var totalChecked = $('.iten_chk:checked').length;
                if (total > 0 && total === totalChecked) {
                    $('input[onclick="check_all(this)"]').prop('checked', true);
                }
            });

            function Get_Checked_Items(hdn_id, msg) {
                update_hdn_ids();
                var val = $('#' + hdn_id).val();
                if (!val || val.replace(/,/g, '').trim() === '') {
                    if (msg) alert(msg);
                    return false;
                }
                return true;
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

            function doGeminiGen() {
                update_hdn_ids();
                var ids = $('#<%= hdn_ids.ClientID %>').val();
                if (!ids || !ids.replace(/,/g, '').trim()) {
                    alert('Vui lòng tick chọn ít nhất một từ khoá.');
                    return false;
                }
                var seoId = parseInt($('#MainContent_ctl00_dl_seo').val()) || 0;
                if (seoId <= 0) {
                    alert('Chọn dự án SEO ở bộ lọc phía trên.');
                    return false;
                }
                if (!confirm('Tạo / cập nhật bài viết bằng Gemini cho các từ khoá đã chọn? (API Google)')) return false;
                $('#btnGeminiGen span').text('Đang xử lý...');
                $('#btnGeminiGen').css('pointer-events', 'none');
                $.ajax({
                    url: '/GeminiSeo.ashx',
                    type: 'POST',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    data: JSON.stringify({ seoId: seoId, keywordIds: ids }),
                    success: function (res) {
                        alert(res.d || res);
                        $('#btnGeminiGen span').text('Tạo bài viết tự động');
                        $('#btnGeminiGen').css('pointer-events', '');
                    },
                    error: function () {
                        alert('Lỗi gọi server.');
                        $('#btnGeminiGen span').text('Tạo bài viết tự động');
                        $('#btnGeminiGen').css('pointer-events', '');
                    }
                });
                return false;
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
                        <asp:ListItem Text="Cam kết" Value="CamKet"></asp:ListItem>
                        <asp:ListItem Text="Nhóm từ khoá" Value="Phan_Nhom"></asp:ListItem>
                        <asp:ListItem Text="Loại (1 chính, 2 phụ, 3 bảo trì)" Value="Loai_Nhom"></asp:ListItem>
                        <asp:ListItem Text="Kế hoạch" Value="Ngay_Xong_Bai_Du_Kien"></asp:ListItem>
                        <asp:ListItem Text="Chi phí" Value="Chi_Phi"></asp:ListItem>
                        <asp:ListItem Text="Người viết" Value="Nguoi_Viet"></asp:ListItem>
                        <asp:ListItem Text="Info" Value="Str2"></asp:ListItem>
                        <asp:ListItem Text="Keyword (nguy hiểm nha)" Value="Keyword"></asp:ListItem>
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
    <div id="div_DataForSEO" class="ToggleView" style="display: none; padding: 15px; text-align: center;">
        <div class="search_box pd10 C" style="margin-top: 2px;">
            <p style="margin-bottom: 8px; color: #555;">
                Import các từ khoá <b>đã chọn</b> (check) vào hàng chờ crawl DataForSEO 
                <br />
                Chức năng dành này dùng cần hỏi anh Tiến để trao đổi thống nhất.
            </p>
            <asp:Panel ID="Panel_DataForSEO" runat="server" DefaultButton="btnImportDataForSEO_Submit">
                <table style="margin: 0 auto; border-spacing: 8px;">
                    <tr>
                        <td style="text-align: right;">Kiểm mỗi (tuần):</td>
                        <td>
                            <asp:TextBox ID="txt_dfseo_weeks" CssClass="inputtext" TextMode="Number" Width="40px" Text="4" runat="server" />
                        </td>
                        <td style="text-align: right;">Location:</td>
                        <td>
                            <asp:TextBox ID="txt_dfseo_location" CssClass="inputtext" Width="300px" Text="Tan Binh,Ho Chi Minh City,Vietnam" runat="server" />
                            <br />
                            Vietnam | Ho Chi Minh City,Ho Chi Minh City,Vietnam | Hanoi,Hanoi,Vietnam
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align: right;">Language Code:</td>
                        <td>
                            <asp:TextBox ID="txt_dfseo_lang" CssClass="inputtext" Width="40px" Text="vi" runat="server" />
                        </td>
                        <td style="text-align: right;">SE Domain:</td>
                        <td>
                            <asp:TextBox ID="txt_dfseo_se" CssClass="inputtext" Width="300px" Text="google.com" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align: right;">Depth (số kết quả):</td>
                        <td>
                            <asp:TextBox ID="txt_dfseo_depth" CssClass="inputtext" Width="40px" Text="10" runat="server" />
                        </td>
                        <td colspan="2">&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="4" style="padding-top: 6px; text-align: left;">
                            <b>Hoặc nhập tên từ khoá</b> (mỗi dòng 1 từ) — nếu có nội dung sẽ bỏ qua danh sách check:
                        </td>
                    </tr>
                    <tr>
                        <td colspan="4">
                            <asp:TextBox ID="txt_dfseo_keywords" CssClass="inputtext" TextMode="MultiLine"
                                Height="120px" Width="500px" placeholder="Nhập từ khoá, mỗi dòng 1 từ..." runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="4" style="text-align: center; padding-top: 8px;">
                            <asp:LinkButton ID="btnImportDataForSEO_Submit" CssClass="button small" runat="server"
                                OnClientClick="return check_valid_dataseo();"
                                OnClick="btnImportDataForSEO_Click">
                                <span>Import vào hàng chờ</span>
                            </asp:LinkButton>
                            &nbsp;&nbsp;
                            <a id="btnPostManual" href="#" class="button small" onclick="return doPostManual();" style="display: inline-block;">
                                <span>&#x1F4E4; Post ngay (Manual)</span>
                            </a>
                        </td>
                    </tr>
                    <tr id="tr_postmanual_msg" style="display: none;">
                        <td colspan="4" style="text-align: center; padding-top: 6px; color: #1a6a1a; font-style: italic;">
                            <span id="lbl_postmanual_msg"></span>
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </div>
    </div>
    <div id="div_Insert" class="ToggleView" style="display: none; padding: 15px;">
        <div class="search_box pd10" style="margin-top: 2px; text-align: left; max-width: 860px; margin-left: auto; margin-right: auto;">
            <div id="div_add_keyword_info" style="display:none; background:#f0f7ff; border:1px solid #c0d8f0; padding:6px 12px; margin-bottom:10px; border-radius:4px;"></div>

            <%-- Dự án --%>
            <div style="margin-bottom:10px;">
                <label style="font-weight:bold; display:inline-block; width:120px;">Dự án SEO <span style="color:red;">*</span></label>
                <asp:DropDownList ID="dl_seo_project" Width="250px" CssClass="select dl_seo" runat="server"></asp:DropDownList>
            </div>

            <%-- Khu vực nhập 1 từ khoá có cấu trúc --%>
            <div style="background:#f7f9fc; border:1px solid #d0dce8; border-radius:6px; padding:14px 16px; margin-bottom:12px;">
                <div style="font-weight:bold; margin-bottom:10px; color:#0055a8; font-size:10pt;">
                    Nhập từng từ khoá
                </div>
                <table style="border-spacing: 6px 8px; width:100%;">
                    <tr>
                        <td style="width:120px; text-align:right; white-space:nowrap;">
                            Từ khoá <span style="color:red;">*</span>
                        </td>
                        <td>
                            <input type="text" id="inp_kw" maxlength="200" placeholder="Nhập từ khoá (tối đa 200 ký tự)"
                                style="width:420px; padding:4px 6px; border:1px solid #bbb; border-radius:3px;" />
                            <span id="kw_counter" style="font-size:8pt; color:#888; margin-left:6px;">0/200</span>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align:right;">Loại <span style="color:red;">*</span></td>
                        <td>
                            <select id="inp_loai" onchange="onLoaiChange(this)" style="padding:4px; border:1px solid #bbb; border-radius:3px; width:130px;">
                                <option value="2">Phụ</option>
                                <option value="1">Chinh (M_)</option>
                                <option value="3">Bao tri</option>
                            </select>
                            <span id="loai_note" style="font-size:8pt; color:#888; margin-left:6px;">Loai Chinh se tu them tien to M_</span>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align:right; color:#555;">Chi phí</td>
                        <td>
                            <input type="number" id="inp_chiphi" min="0" step="0.01" placeholder="0.00"
                                style="width:120px; padding:4px 6px; border:1px solid #bbb; border-radius:3px;" />
                            <span style="font-size:8pt; color:#888; margin-left:6px;">(không bắt buộc)</span>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align:right; color:#555;">Cam kết</td>
                        <td>
                            <input type="number" id="inp_camket" min="0" placeholder="Top..."
                                style="width:120px; padding:4px 6px; border:1px solid #bbb; border-radius:3px;" />
                            <span style="font-size:8pt; color:#888; margin-left:6px;">Cam kết thứ hạng (không bắt buộc)</span>
                        </td>
                    </tr>
                    <tr>
                        <td style="text-align:right; color:#555;">Thứ hạng HT</td>
                        <td>
                            <input type="number" id="inp_thuhang" min="0" placeholder="0"
                                style="width:80px; padding:4px 6px; border:1px solid #bbb; border-radius:3px;" />
                            <span style="font-size:8pt; color:#888; margin-left:6px;">Thứ hạng hiện tại (không bắt buộc)</span>
                        </td>
                    </tr>
                </table>
                <div style="margin-top:10px; text-align:center;">
                    <button type="button" onclick="addKeywordToList();"
                        style="padding:5px 18px; background:#0055a8; color:#fff; border:none; border-radius:4px; cursor:pointer; font-size:9pt;">
                        + Thêm vào danh sách
                    </button>
                    <span id="kw_add_msg" style="margin-left:10px; font-size:8pt; color:green; display:none;"></span>
                </div>
            </div>

            <%-- Textarea danh sách hàng loạt --%>
            <div style="margin-bottom:8px;">
                <div style="font-weight:bold; margin-bottom:4px; color:#0055a8; font-size:10pt;">
                    Danh sách từ khoá (nhập thẳng hoặc từ nút trên)
                    <span style="font-weight:normal; font-size:8pt; color:#666;">
                        &nbsp;— Format: <code>[M_]Từ khoá | Chi phí | Cam kết | Thứ hạng</code>, mỗi dòng 1 từ
                    </span>
                </div>
                <asp:TextBox ID="txt_keywords" CssClass="inputtext" TextMode="MultiLine"
                    Height="160px" Width="820px" runat="server"
                    placeholder="Ví dụ:&#10;thiết kế website giá rẻ | 500000 | 10 | 0&#10;M_thiết kế web | 800000 | 5 | 0"></asp:TextBox>
            </div>
            <div style="color:#888; font-size:8pt; margin-bottom:12px;">
                <b>Ghi chú:</b> Tiền tố <b>M_</b> = loại Chính. Không có M_ = loại Phụ. Chi phí / Cam kết / Thứ hạng có thể bỏ trống.
            </div>

            <div style="text-align:center;">
                <asp:LinkButton ID="btnInsert_2" CssClass="button" runat="server" OnClick="btnInsert_Click"
                    OnClientClick="return validateKeywordList();">
                    <span>Luu danh sach tu khoa</span>
                </asp:LinkButton>
                &nbsp;&nbsp;
                <asp:LinkButton ID="btnUpdateThuHang" CssClass="button small" runat="server" CommandName="UpdateThuHang" OnCommand="btnUpdate_Command">
                    <span>Update thu hang</span>
                </asp:LinkButton>
                &nbsp;&nbsp;
                <button type="button" onclick="clearKeywordList();"
                    style="padding:5px 14px; background:#e0e0e0; color:#333; border:1px solid #bbb; border-radius:4px; cursor:pointer; font-size:9pt;">
                    Xoa danh sach
                </button>
            </div>
        </div>

        <script type="text/javascript">
            // Character counter
            document.getElementById('inp_kw').addEventListener('input', function () {
                var len = this.value.length;
                var el = document.getElementById('kw_counter');
                el.textContent = len + '/200';
                el.style.color = len > 180 ? '#c00' : '#888';
            });

            function onLoaiChange(sel) {
                var note = document.getElementById('loai_note');
                if (sel.value == '1') note.textContent = 'Loai Chinh se tu them tien to M_';
                else if (sel.value == '3') note.innerHTML = '<span style="color:#d06000;">Bao tri: luu thanh Phu truoc, sau do chon tu khoa va dung UPDATE de doi Loai = 3</span>';
                else note.textContent = '';
            }

            function addKeywordToList() {
                var kw = document.getElementById('inp_kw').value.trim();
                if (!kw) { alert('Vui long nhap tu khoa.'); return; }
                if (kw.length > 200) { alert('Tu khoa toi da 200 ky tu.'); return; }

                var loai = document.getElementById('inp_loai').value;
                var chiphi = document.getElementById('inp_chiphi').value.trim();
                var camket = document.getElementById('inp_camket').value.trim();
                var thuhang = document.getElementById('inp_thuhang').value.trim();

                // Loai 1 = Chinh (M_ prefix), Loai 3 = Bao tri (insert as Phu, update later), Loai 2 = Phu
                var prefix = loai == '1' ? 'M_' : '';
                var line = prefix + kw;
                if (chiphi || camket || thuhang) {
                    line += ' | ' + (chiphi || '0');
                    line += ' | ' + (camket || '0');
                    if (thuhang) line += ' | ' + thuhang;
                }

                var ta = document.getElementById('<%= txt_keywords.ClientID %>');
                ta.value = (ta.value.trim() ? ta.value.trim() + '\n' : '') + line;

                var addedLabel = loai == '3' ? kw + ' [Bao tri - can UPDATE sau]' : kw;

                // Reset inputs
                document.getElementById('inp_kw').value = '';
                document.getElementById('inp_chiphi').value = '';
                document.getElementById('inp_camket').value = '';
                document.getElementById('inp_thuhang').value = '';
                document.getElementById('kw_counter').textContent = '0/200';

                var msg = document.getElementById('kw_add_msg');
                msg.textContent = 'Da them: ' + addedLabel;
                msg.style.display = 'inline';
                setTimeout(function () { msg.style.display = 'none'; }, 3000);
            }

            function validateKeywordList() {
                var ta = document.getElementById('<%= txt_keywords.ClientID %>');
                if (!ta.value.trim()) {
                    alert('Vui long nhap hoac them it nhat 1 tu khoa vao danh sach.');
                    return false;
                }
                return true;
            }

            function clearKeywordList() {
                if (confirm('Xoa toan bo danh sach tu khoa?')) {
                    document.getElementById('<%= txt_keywords.ClientID %>').value = '';
                }
            }
        </script>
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
                        <td>Thứ hạng
                        </td>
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
                            <asp:TextBox ID="txt_nhom" placeholder="nhóm từ khoá" CssClass="inputtext" Width="120px" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:TextBox ID="txt_top_from" CssClass="inputtext" Width="30px" Text="0" runat="server"></asp:TextBox>
                            <asp:TextBox ID="txt_top_to" CssClass="inputtext" Width="30px" Text="200" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:DropDownList ID="dl_search_type" Width="140px" CssClass="select" runat="server"
                                onchange="onSearchTypeChange(this)">
                                <asp:ListItem Text="Từ khoá" Value="1"></asp:ListItem>

                                <asp:ListItem Text="Lấy thứ hạng gần đây" Value="21"></asp:ListItem>
                                <asp:ListItem Text="> ngày lấy thứ hạng" Value="22"></asp:ListItem>

                                <asp:ListItem Text="Info" Value="6"></asp:ListItem>

                                <asp:ListItem Text="Nhóm từ khoá" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Từ khoá - null nhóm" Value="5"></asp:ListItem>
                                <asp:ListItem Text="Người viết" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Link hiện tại" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Link tối ưu" Value="8"></asp:ListItem>
                                <asp:ListItem Text="Thứ hạng <= cam kết" Value="11"></asp:ListItem>
                                <asp:ListItem Text="Giá trị > 0" Value="12"></asp:ListItem>
                                <asp:ListItem Text="Giá trị = 0" Value="13"></asp:ListItem>
                                <asp:ListItem Text="Chi phí" Value="14"></asp:ListItem>
                                <asp:ListItem Text="Info Null" Value="7"></asp:ListItem>
                            </asp:DropDownList>
                        </td>

                        <td>
                            <asp:TextBox ID="txtKeyword" CssClass="inputtext" TextMode="MultiLine" Width="200px" runat="server"></asp:TextBox>
                        </td>
                        <td valign="top">
                            <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                                runat="server">
                        <span>Tìm kiếm</span>
                            </asp:LinkButton>
                            &nbsp;
                            <a id="btnGeminiGen" href="#" class="button small" onclick="return doGeminiGen();" title="Cần chọn từ khoá (checkbox) và cấu hình GeminiApiKey trong Web.config">
                                <span>Tạo bài viết tự động</span>
                            </a>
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
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Loại
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div etype="Loai_Nhom" ctr-type="select" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Loai_Nhom") %>'>
                                <%# Convert.ToInt32(Eval("Loai_Nhom")) == 1 ? "<b>Ch&#237;nh</b>" : Convert.ToInt32(Eval("Loai_Nhom")) == 3 ? "<i>B&#7843;o tr&#236;</i>" : "Ph&#7909;" %>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass=" renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Nhóm">
                        <ItemTemplate>
                            <div class="renderClick-bk" etype="Phan_Nhom" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Phan_Nhom") %>' guide="Nhập tên nhóm">
                                <%# string.IsNullOrEmpty(Eval("Phan_Nhom").ToString()) ? "<span style='color:#bbb;font-size:8pt;'>--</span>" : Eval("Phan_Nhom").ToString() %>
                            </div>
                        </ItemTemplate>
                        <HeaderStyle CssClass="td_nhom" />
                        <ItemStyle CssClass="td_nhom renderClick" Width="100px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Từ khoá">
                        <ItemTemplate>
                            <a href='/RenderMain.aspx?muid=TSEO_BaiViet_Detail&idKeyword=<%# Eval("ID_Keyword") %>' target='blank' id='keyword_<%# Eval("ID_Keyword") %>'>
                                <%# Eval("Keyword") %>
                            </a>
                            <div id="meta_<%# Eval("ID_Keyword") %>" rel="<%# Eval("ID_Keyword") %>" class="div_meta_view" style="display: none;">
                                <table width="100%" class="tbl2">
                                    <tr>
                                        <td>Meta Title</td>
                                        <td><%# Eval("MetaTitle") %></td>
                                    </tr>
                                    <tr>
                                        <td>Meta Des</td>
                                        <td><%# Eval("MetaDes") %></td>
                                    </tr>
                                </table>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Chi
                            <br>
                            phi
                            <br>
                            <span class="total_chiphi Green"></span>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("Chi_Phi","{0:N1}") %>
                        </ItemTemplate>
                        <HeaderStyle CssClass="C td_chiphi" />
                        <ItemStyle CssClass="C td_chiphi" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Cam
                            <br>
                            kết
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("CamKet","{0:N0}") %>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Thứ
                            <br />
                            hạng
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%--<div class="renderClick-bk" etype="Current_Index" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Current_Index","{0:N0}") %>' guide="">
                                <%# Eval("Current_Index","{0:N0}") %>
                            </div>--%>
                            <div class="<%# Eval("Index_Color") %>" id='txt_index_<%# Eval("ID_Keyword") %>'>
                                <input type="text" value="<%# Eval("Current_Index","{0:N0}") %>" etype="Current_Index" id-keyword="<%# Eval("ID_Keyword") %>" class="inputtext txt_edit" style="width: 40px; text-align: center;">
                            </div>
                            <span style='font-size: 7pt;' title='<%# Eval("Last_Index_Date","{0:yyyy/MM/dd HH:mm}") %>'><%# Eval("Last_Index_Date","{0:yyyy/MM/dd HH:mm}") %></span>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" Width="100px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Last
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("Last_Index","{0:N0}") %>
                            <br>
                            <span style='color: green; font-size: 7pt;' title='<%# Eval("Last_Index_Date","{0:dd/MM HH:mm}") %>'><%# Eval("Last_Index_Date","{0:dd/MM HH:mm}") %></span>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" Width="60px" />
                    </asp:TemplateField>
                </Columns>

                <Columns>
                    <asp:TemplateField HeaderText="Link">
                        <HeaderTemplate>
                            Link
                            <br />
                            <span style="font-size: 7pt">Hiện tại</span>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="renderClick-bk" etype="Str1" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Str1") %>' guide="">
                                <a href='<%# Eval("Str1") %>' target="_blank">Link</a>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            Diễn
                            <br />
                            dàn 
                        </HeaderTemplate>
                        <ItemTemplate>
                            <a href='/RenderMain.aspx?muid=TSEO_TinDang_List&type=2&idKeyword=<%# Eval("ID_Keyword") %>' target='blank'>
                                <%# Eval("Count_TinDang") %>
                            </a>
                        </ItemTemplate>
                        <ItemStyle CssClass="C " />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Ngày đổi
							<br>
                            trạng thái
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="renderClick-bk" etype="Ngay_Xong_Bai_Du_Kien" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Ngay_Xong_Bai_Du_Kien","{0:yyyy-MM-dd}") %>' guide="">
                                <%# Eval("Ngay_Xong_Bai_Du_Kien","{0:yyyy-MM-dd}") %>
                            </div>



                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Trạng thái">
                        <ItemTemplate>
                            <div class="renderClick-bk" id-keyword="<%# Eval("ID_Keyword") %>" ctr-type="select" etype="Trang_Thai_Viet_Bai" val='<%# Eval("Trang_Thai_Viet_Bai") %>'>
                                <%#Eval("Trang_Thai_Viet_Bai_Name") %>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass=" C renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Người viết">
                        <ItemTemplate>
                            <div class="renderClick-bk" id-keyword="<%# Eval("ID_Keyword") %>" etype="Nguoi_Viet" val='<%# Eval("Nguoi_Viet") %>' guide="">
                                <%# Eval("Nguoi_Viet") %>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="renderClick C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Detail">
                        <ItemTemplate>
                            <a href='/RenderMain.aspx?muid=TSEO_BaiViet_Detail&pID=<%# Eval("SEO_ID") %>&idKeyword=<%# Eval("ID_Keyword") %>' class='detail_<%# Eval("Count_Detail") %>' target='blank'>Detail</a>
                        </ItemTemplate>
                        <ItemStyle CssClass="C " />
                    </asp:TemplateField>
                </Columns>
                <%--<Columns>
                    <asp:TemplateField HeaderText="Doc">
                        <ItemTemplate>
                            <div class="renderClick-bk" etype="Link_Google_Doc" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Link_Google_Doc") %>' guide="">
                                <a href='<%# Eval("Link_Google_Doc") %>' target="_blank">Doc</a>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" />
                    </asp:TemplateField>
                </Columns>--%>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Link
                            <br />
                            <span style="font-size: 7pt">Tối ưu</span>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="renderClick-bk" etype="Link" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Link") %>' guide="">
                                <a href='<%# Eval("Link") %>' id='link_toi_uu_<%#Eval("ID_Keyword") %>' target="_blank" class='diff_<%# Eval("Diff_Link") %>'>Web</a>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Google">
                        <ItemTemplate>
                            <a href='https://www.google.com.vn/search?q=<%# Eval("Keyword") %>&start=<%# Eval("GStart","{0:N0}") %>' target="_blank">Search</a>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Meta">
                        <ItemTemplate>
                            <a href='#meta_<%# Eval("ID_Keyword") %>' id="link_meta_<%# Eval("ID_Keyword") %>" class="fancybox" target="_blank">Meta</a>
                            <div id="meta_<%# Eval("ID_Keyword") %>" rel="<%# Eval("ID_Keyword") %>" class="div_meta" style="display: none;">
                                <table width="100%" class="tbl1">
                                    <tr>
                                        <td>Meta Title</td>
                                        <td><%# Eval("MetaTitle") %></td>
                                    </tr>
                                    <tr>
                                        <td>Meta Description</td>
                                        <td><%# Eval("MetaDes") %></td>
                                    </tr>
                                </table>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Info
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div etype="Str2" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Str2") %>'>
                                <%# Eval("Str2")%>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass=" renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Files">
                        <ItemTemplate>
                            <a href="/RenderPopup.aspx?muid=A_File_Detail&id=<%# Eval("ID_Keyword") %>&type=SEOKeyword" title="File upload" class="ico-notify popup-fancybox">
                                <img src="/images/ico_view.gif" alt="Detail" />
                                <span class='count_<%# Eval("Count_File") %>'><%# Eval("Count_File") %></span>
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <Columns>
                    <asp:TemplateField HeaderText="">
                        <ItemTemplate>
                            <div>
                                <%--<a title="detail" href='#'>
                                    <img src="/images/ico_detail.png" />
                                </a>--%>
                                <asp:LinkButton ID="btnDelete" CommandArgument='<%# Eval("ID_Keyword")%>' CommandName="DeleteItem"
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
                <span><%#Eval("Total_Count") %></span>
                <span id="total_chiphi"><%#Eval("Total_ChiPhi") %></span>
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

        document.title = "SEO - Từ khoá";

        Render_Event();
        if (<%=this.UserID%> == 129 || <%=this.UserID%> == 203 || <%=this.UserID%> == 199
            || <%=this.UserID%> == 1220
            || <%=this.UserID%> == 218 || '<%=this.Role_Name.ToUpper()%>' == 'TUVAN') {
            $('.td_chiphi').show();
            //$('.td_chiphi').hide();
        }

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
    #div_add_keyword_info { background: #f0f7ff; border: 1px solid #c0d8f0; padding: 8px 16px; margin-bottom: 10px; border-radius: 4px; font-size: 11pt; }
</style>
<script type="text/javascript">
    // Inline edit cột Nhóm: click → prompt → lưu qua AJAX (SEOKeywordUpdate.ashx)
    $(document).on('click', '.td_nhom.renderClick', function (e) {
        e.stopImmediatePropagation();
        var div = $(this).find('[etype="Phan_Nhom"]');
        var curVal = div.attr('val') || '';
        var idKeyword = parseInt(div.attr('id-keyword'));

        var newVal = prompt('Nhap ten nhom tu khoa:', curVal);
        if (newVal === null) return;

        $.ajax({
            url: '/SEOKeywordUpdate.ashx',
            type: 'POST',
            contentType: 'application/json; charset=utf-8',
            data: JSON.stringify({ id: idKeyword, field: 'Phan_Nhom', value: newVal }),
            success: function (res) {
                if (res && res.ok) {
                    div.attr('val', newVal);
                    div.html(newVal ? newVal : "<span style='color:#bbb;font-size:8pt;'>--</span>");
                } else {
                    alert('Loi luu nhom: ' + (res ? res.msg : '?'));
                }
            },
            error: function () {
                alert('Loi ket noi server khi luu nhom.');
            }
        });
    });

    function openAddKeyword() {
        var seoId = $('#MainContent_ctl00_dl_seo').val();
        var seoName = $('#MainContent_ctl00_dl_seo option:selected').text();
        $('#MainContent_ctl00_dl_seo_project').val(seoId);
        var info = seoId && seoId != '0'
            ? '<b>Du an:</b> ' + seoName + ' &nbsp;|&nbsp; <b>ID:</b> ' + seoId
            : '<span style="color:#c00;">Chua chon du an SEO.</span>';
        $('#div_add_keyword_info').html(info).show();
        return ToggleView('div_Insert', 'Insert');
    }
</script>
