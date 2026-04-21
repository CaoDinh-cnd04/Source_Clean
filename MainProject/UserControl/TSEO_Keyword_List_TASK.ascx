<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TSEO_Keyword_List.ascx.cs"
    Inherits="MainProject.UserControl.TSEO_Keyword_List" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>

<script src="/js/100.seo.js?v=103" type="text/javascript"></script>

<asp:HiddenField ID="hdn_ids" Value="" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3><%=this.Request.Params["tName"] %>: Danh sách công việc </h3>

        <asp:LinkButton ID="btnInsert" CssClass="button small" OnClientClick="return ToggleView('div_Insert', 'Insert');" runat="server">
                <span>INSERT</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnUpdate" CssClass="button small" OnClientClick="return ToggleView('div_Update', 'Update');" runat="server">
                <span>UPDATE</span>
        </asp:LinkButton>

        <asp:LinkButton ID="btnDelete" CssClass="button small" Style="float: left; margin-left: 30px;" OnClick="btnDelete_Click" OnClientClick="return check_valid_delete();" runat="server">
                <span>DELETE</span>
        </asp:LinkButton>
        

    </div>
    <div id="div_Update" class="ToggleView" style="display: none; padding: 15px; text-align: center;">
        <script type="text/javascript">

            var arrKey = null;
            var _run_index = 0;
            var _count_index = 0;

            function ToggleView(p_id, p_type)
            {
                $('#' + p_id).toggle(); 
                $('.ToggleView').each(function(){
                    if($(this).attr('id')!= p_id)
                    {
                        $(this).hide();
                    }
                }); 

                if(p_type == 'Update_ThuHang')
                {
                    $('#p_guide').html('Từ khoá -> Thứ hạng -> Link');
                    $('#MainContent_ctl00_btnInsert_2').hide();
                    $('#MainContent_ctl00_btnUpdateThuHang').show();
                    
                }
                else if(p_type == 'Insert')
                {
                    $('#p_guide').html('Từ khoá -> Chi phí -> Cam kết -> Thứ hạng (insert thì vào, update ko vào thứ hạng)');
                    $('#MainContent_ctl00_btnInsert_2').show();
                    $('#MainContent_ctl00_btnUpdateThuHang').hide();
                }
                else if(p_type == 'Update')
                {
                    $('#p_guide').html('Từ khoá -> Chi phí -> Cam kết -> Thứ hạng (insert thì vào, update ko vào thứ hạng)');
                }

                return false;
            }
            
            function check_valid_update() {
			
                var has_key = false;

                if($('#MainContent_ctl00_txt_keyword_update').val() != '')
                    has_key  = true;
                else
                    has_key = Get_Checked_Items('MainContent_ctl00_hdn_ids','Vui lòng nhập hoặc chọn các từ khoá cần cập nhật');  

                if (has_key) 
                {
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

        </script>
        <div class="search_box pd10 C" style="margin-top: 2px;">
            <div style="display: flex; justify-content: center;">
                <asp:Panel ID="Panel_update" runat="server" DefaultButton="btnUpdate_2">
                    <asp:DropDownList ID="dl_update_column" Width="120px" CssClass="select" runat="server">
                        <asp:ListItem Text="Chọn cột update" Value=""></asp:ListItem>
                        <asp:ListItem Text="Cam kết" Value="CamKet"></asp:ListItem>
                        <asp:ListItem Text="Nhóm" Value="Phan_Nhom"></asp:ListItem>
                        <asp:ListItem Text="Loại (1 chính, 2 phụ)" Value="Loai_Nhom"></asp:ListItem>
                        <asp:ListItem Text="Kế hoạch" Value="Ngay_Xong_Bai_Du_Kien"></asp:ListItem>
                        <asp:ListItem Text="Chi phí" Value="Chi_Phi"></asp:ListItem>
                        <asp:ListItem Text="Người viết" Value="Nguoi_Viet"></asp:ListItem>
                        <asp:ListItem Text="Info" Value="Str2"></asp:ListItem>
                        <asp:ListItem Text="SEO ID" Value="SEO_ID"></asp:ListItem>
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
    <div id="div_Insert" class="ToggleView" style="display: none; padding: 15px; text-align: center;">
        <div class="search_box pd10 C" style="margin-top: 2px">
            <div>
                Dự án SEO: 
                <asp:DropDownList ID="dl_seo_project" Width="100px" CssClass="select dl_seo" runat="server">
                </asp:DropDownList>
            </div>
            <div>
                <p id="p_guide">
                    Từ khoá -> Chi phí -> Cam kết -> Thứ hạng (insert thì vào, update ko vào thứ hạng)
                    <br />
                </p>
                <asp:TextBox ID="txt_keywords" CssClass="inputtext" TextMode="MultiLine" Height="200px" Width="800px" runat="server"></asp:TextBox>
            </div>
            <div>
                <asp:LinkButton ID="btnInsert_2" CssClass="button small" runat="server" OnClick="btnInsert_Click">
                <span>Cập nhật</span>
                </asp:LinkButton>
                  &nbsp;
                &nbsp;
                <asp:LinkButton ID="btnUpdateThuHang" CssClass="button small" runat="server"  CommandName="UpdateThuHang" OnCommand="btnUpdate_Command">
                    <span>Update thứ hạng</span>
                </asp:LinkButton>
            </div>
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
                        <td>Đã làm
                        </td>
                        <td>Tìm theo
                        </td>
                        <td colspan="2">&nbsp;
                        </td>
                    </tr>
                    <tr class="trLabelFilter1">
                        <td>
                            <asp:DropDownList ID="dl_seo" Width="100px" CssClass="select dl_seo" runat="server">
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="dl_type" Width="100px" CssClass="select" runat="server">
                                <asp:ListItem Text="Tất cả" Value="-1"></asp:ListItem>
                                <asp:ListItem Text="Chính" Value="1" ></asp:ListItem>
                                <asp:ListItem Text="Phụ" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Chính & Phụ" Selected="True" Value="12"></asp:ListItem>
                                <asp:ListItem Text="Bảo trì" Value="3"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td>
                            <asp:DropDownList ID="ddlStatus" CssClass="select" Width="80px" runat="server">
                                <asp:ListItem Text="Tất cả trạng thái" Value="-1"></asp:ListItem>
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
                            <asp:TextBox ID="txt_nhom" placeholder="nhóm từ khoá" CssClass="inputtext" Width="80px" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:TextBox ID="txt_top_from" CssClass="inputtext" Width="30px" Text="0" runat="server"></asp:TextBox>
                            <asp:TextBox ID="txt_top_to" CssClass="inputtext" Width="30px" Text="200" runat="server"></asp:TextBox>
                        </td>
                        <td>
                            <asp:DropDownList ID="dl_search_type" Width="140px" CssClass="select" runat="server">
                                <asp:ListItem Text="Công việc" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Info" Value="6"></asp:ListItem>
                                <asp:ListItem Text="Nhóm" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Công việc - null nhóm" Value="5"></asp:ListItem>
                                <asp:ListItem Text="Người làm" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Link" Value="8"></asp:ListItem>
                                <asp:ListItem Text="Đã làm <= cam kết" Value="11"></asp:ListItem>
                                <asp:ListItem Text="Giá trị > 0" Value="12"></asp:ListItem>
                                <asp:ListItem Text="Giá trị = 0" Value="13"></asp:ListItem>
                                <asp:ListItem Text="Info Null" Value="7"></asp:ListItem>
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
                        <td>View text</td>
                        <td>Total </td>
                        <td>PageSize </td>
                    </tr>
                    <tr class="C  trLabelFilter1">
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
                Width="100%" OnRowCommand="gvList_RowCommand">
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
                                <%# Eval("Loai")%>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass=" renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Nhóm">
                        <ItemTemplate>
                            <div etype="Phan_Nhom" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Phan_Nhom") %>'>
                                <%# Eval("Phan_Nhom")%>
                            </div>
                        </ItemTemplate>
                        <HeaderStyle CssClass="td_nhom renderClick " />
                        <ItemStyle CssClass="td_nhom  renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Công việc">
                        <ItemTemplate>
                            <div etype="Keyword" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Keyword") %>'>
                               <a href='/RenderMain.aspx?muid=TSEO_BaiViet_Detail&idKeyword=<%# Eval("ID_Keyword") %>' target='blank' id='keyword_<%# Eval("ID_Keyword") %>'>
                                    <%# Eval("Keyword") %>
                                </a>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass=" renderClick" />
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
                            <div etype="Chi_Phi" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Chi_Phi") %>'>
                                <%# Eval("Chi_Phi","{0:N1}") %>
                            </div>
                        </ItemTemplate>
                        <HeaderStyle CssClass="C td_chiphi" />
                        <ItemStyle CssClass="C td_chiphi renderClick" />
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
                            <div etype="CamKet" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("CamKet") %>'>
                                <%# Eval("CamKet","{0:N0}") %>
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C renderClick" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Đã 
                            <br />
                            làm
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%--<div class="renderClick-bk" etype="Current_Index" id-keyword="<%# Eval("ID_Keyword") %>" val='<%# Eval("Current_Index","{0:N0}") %>' guide="">
                                <%# Eval("Current_Index","{0:N0}") %0>
                            </div>--%>
                            <div class="<%# Eval("Index_Color") %>" id='txt_index_<%# Eval("ID_Keyword") %>'>
                                <input type="text" value="<%# Eval("Current_Index","{0:N0}") %>" etype="Current_Index" id-keyword="<%# Eval("ID_Keyword") %>" class="inputtext txt_edit" style="width: 20px; text-align: center;">
                            </div>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" />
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
                            <span style='color: green; font-size: 7pt;' title='<%# Eval("Last_Index_Date","{0:dd/MM HH:mm}") %>'><%# Eval("Last_Index_Date","{0:dd/MM}") %></span>
                        </ItemTemplate>
                        <ItemStyle CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            Link
                            <br />
                            đăng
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
                    <asp:TemplateField HeaderText="Người làm">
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
                            <a href='/RenderMain.aspx?muid=TSEO_BaiViet_Detail&idKeyword=<%# Eval("ID_Keyword") %>' class='detail_<%# Eval("Count_Detail") %>' target='blank'>Detail</a>
                        </ItemTemplate>
                        <ItemStyle CssClass="C " />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Link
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
                    <asp:TemplateField HeaderText="">
                        <ItemTemplate>
                            <div>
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
        Render_Event();
        if(<%=this.UserID%> == 129 || <%=this.UserID%> == 203 || <%=this.UserID%> == 199)
        {
            $('.td_chiphi').show();
        }

        $('.total_chiphi').html($('#total_chiphi').html());

        $('.fancybox').fancybox({
            type: 'inline',
            width: 800,
            height: 300,
            autoSize: false,
        });


        Customize();
    });

    function Customize(){
        $('.infotable tr td div[etype=Loai_Nhom][val=1]').each(function(){
            $(this).parent().parent().addClass('tr_HLight');
        });
    }

</script>

<style>
    .tbl1{}
    .tbl1 td{padding:5px; font-size:12pt; line-height: 20pt;}
    .tbl1 td:nth-child(2n+1){font-size:9pt; width:100px; vertical-align:top;}
    .tbl1 tr:nth-child(1) td:nth-child(2){font-weight:bold; color:Highlight}

    .tbl2{border-collapse:collapse;}
    .tbl2 td{padding:2px !important; font-size:9pt; line-height: 13pt; border:1px solid #d5f6f8 !important;}
    .tbl2 td:nth-child(2n+1){font-size:6pt; width:35px; vertical-align:top;}
    .tbl2 tr:nth-child(1) td:nth-child(2){color:forestgreen}

    #div_data p {
        color: red;
    }

    .Red, .Red input {
        color: red;
    }

        .Red input {
            color: red;
            border: 1px solid red;
        }

    .Green, .Green input {
        color: #69c50f;
    }

        .Green input {
            color: #69c50f;
            border: 1px solid #69c50f;
        }

    .detail_1, .diff_0 {
        color: #4cd008 !important;
    }

    .diff_1 {
        color: red !important;
    }

    .floatRight td {
        padding: 2px 10px;
    }

    .renderClick::after {
        content: '';
        width: 1px;
        height: 1px;
        border-radius: 50%;
        border: 1px solid orange !important;
        right: 1px;
        bottom: 1px;
        position: absolute;
    }

    .td_chiphi {
        display: none;
    }

    .tr_HLight td{font-weight:bold; background:#c0f3f3;}

    @media (max-width:640px) {
        .floatRight {
            width: 100%;
        }

            .floatRight td {
                width: 25%;
            }

            .floatRight tr:nth-child(1) {
                display: none;
            }

            .floatRight td:nth-child(1)::before {
                content: 'View text';
            }

            .floatRight td:nth-child(2)::before {
                content: 'Total:';
            }

            .floatRight td:nth-child(3) {
                display: none;
            }

        #MainContent_ctl00_btnDelete {
            display: none;
        }

        .floatLeft td select {
            width: 100% !important;
        }

        #MainContent_ctl00_txt_nhom, #MainContent_ctl00_txtKeyword {
            width: 94% !important;
        }

        .infotable {
            min-width: 1000px;
        }
    }
</style>
