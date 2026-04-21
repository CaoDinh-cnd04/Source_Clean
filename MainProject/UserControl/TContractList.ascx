<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TContractList.ascx.cs"
    Inherits="MainProject.UserControl.TContractList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="JAVASCRIPT" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa hợp đồng này không?";
        return confirm(msg);
    }

    function Export_Word(p_id, p_type) {
        window.open("/Export_Word.aspx?id=" + p_id + "&t=" + p_type, "ChoosePopupCustomer", "menubar=no,width=1,height=1,scrollbars=yes");
        return false;
    }

    function Export_Phieu_Thu(p_id, p_type) {
        window.open("/Export_Phieu_Thu.aspx?id=" + p_id + "&t=" + p_type, "ChoosePopupCustomer", "menubar=no,width=1,height=1,scrollbars=yes");
        return false;
    }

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

    function Research_Contract() {
        var obj = document.getElementById('<%=btnSearch.ClientID %>');
        window.location.href = obj.href
    }

</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Danh sách hợp đồng</h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export " OnClick="btnExport_Click"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>
        <a href="/RenderMain.aspx?muid=TContractEntry&action=addnew" class="button small"><span>
            Tạo mới</span></a>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box" align="center">
            <table class="floatLeft">
                <tr class="trLabelFilter">
                    <td>
                        Loại dịch vụ
                    </td>
                    <td>
                        Trạng thái
                    </td>
                    <td>
                        Nhân viên
                    </td>
                    <td>
                        Tìm theo
                    </td>
                    <td colspan="2">
                        &nbsp;
                    </td>
                </tr>

                <tr class="trLabelFilter1">
                    <td>
                        <asp:DropDownList ID="dl_contract_type"  Width="150px" CssClass="select" runat="server">
                        </asp:DropDownList>
                    </td>
                    <td>
                         <asp:DropDownList ID="ddlStatus" CssClass="select" Width="110px" runat="server">
                            <asp:ListItem Text="Tất cả" Value="0"></asp:ListItem>
                            <asp:ListItem Text="Sắp ký" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Đang triển khai" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Hoàn thành" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Hủy" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:DropDownList ID="dl_staff" Width="100px" CssClass="select" runat="server">
                        </asp:DropDownList>
                   
                        <asp:DropDownList ID="dl_area" Visible="false" CssClass="select" Width="140px" runat="server" AutoPostBack="True" OnSelectedIndexChanged="dl_area_SelectedIndexChanged">
                            <asp:ListItem Value="0">0</asp:ListItem>
                            <asp:ListItem Value="1">1</asp:ListItem>
                        </asp:DropDownList>
                   
                        <asp:DropDownList ID="dl_Ter" Visible="false" CssClass="select" Width="140px" runat="server">
                            <asp:ListItem Value="0">0</asp:ListItem>
                            <asp:ListItem Value="1">1</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:DropDownList ID="dl_search_type" Width="140px" CssClass="select" runat="server">
                            <asp:ListItem Text="Tất cả" Value="0"></asp:ListItem>
                            <%--<asp:ListItem Text="Domain" Value="5"></asp:ListItem>--%>
                            <asp:ListItem Text="Mã hợp đồng" Value="4"></asp:ListItem>
                            <asp:ListItem Text="Tên Chủ đầu tư" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Email" Value="6"></asp:ListItem>
                            <asp:ListItem Text="Mã KH" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Địa chỉ" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Tên công trình" Value="7"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:TextBox ID="txtKeyword" CssClass="inputtext" onkeydown="return SetFocus(event);"
                            Width="200px" runat="server"></asp:TextBox>
                    </td>
                    <td valign="top">
                        <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                            runat="server">
                        <span>Tìm kiếm</span>
                        </asp:LinkButton>
                    </td>
                </tr>
            </table>
            <table class="floatRight" cellpadding="0" cellspacing="0">
            <tr class="trLabelFilter1">
                <td>&nbsp;</td>
                <td>Page Size
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td class="C">Total result:
                    <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Text="0"></asp:Label></td>
                <td>
                    <asp:DropDownList ID="ddlPageSize" runat="server" CssClass="select" Width="80px">
                        <asp:ListItem Text="20" Value="20" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="40" Value="40"></asp:ListItem>
                        <asp:ListItem Text="60" Value="60"></asp:ListItem>
                        <asp:ListItem Text="80" Value="80"></asp:ListItem>
                        <asp:ListItem Text="100" Value="100"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
        </table>
            <div class=" clear">
            </div>
        </div>
        <div class=" clear">
        </div>
        <div>
            <asp:GridView ID="gvList" runat="server" CssClass="infotable" AutoGenerateColumns="false"
                AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gvList_RowCommand">
				<Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            STT
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# numpage() + Container.DisplayIndex + 1%>
                        </ItemTemplate>
                        <ItemStyle Width="30px" CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            
                            Mã HD
                        </HeaderTemplate>
                        <ItemTemplate>
                            
                            <%# Eval("ContractCode") %>
                            <%--<%# Eval("ContractCode") %>/<%# ((MainProject.Contract_Type_Code)Eval("ContactTypeID")).ToString()%>--%>
                        </ItemTemplate>
                        <ItemStyle Width="30px" CssClass="C" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Loại
                        </HeaderTemplate>
                        <ItemTemplate>

                            <%# Eval("Contract_Type_Name")%>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Khách hàng">
                        <ItemTemplate>
                            <a href='/RenderMain.aspx?muid=CustomerEntry&ID=<%# Eval("CustomerID") %>' target="_blank">
                                <%# Eval("CustomerName") %>
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Giá trị(trước thuế)">
                        <ItemTemplate>
                            <%# Eval("ValueBefTax","{0:N0}") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
				<Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Thanh toán
                        </HeaderTemplate>
                        <ItemTemplate>
                           <%# Eval("PaymentPersen") %>
                        </ItemTemplate>
                        <ItemStyle Width="80px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Số ngày
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("Days","{0:N1}") %>
                        </ItemTemplate>
                        <ItemStyle Width="80px" />
                    </asp:TemplateField>
                </Columns>
                <%--<Columns>
                    <asp:TemplateField HeaderText="Khu vực">
                        <ItemTemplate>
                            <%#Eval("GEO") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>--%>
                <Columns>
                    <asp:TemplateField HeaderText="Trạng thái">
                        <ItemTemplate>
                            <%# Eval("NameStatus") %>
                        </ItemTemplate>
                        <ItemStyle Width="70px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Trạng thái thanh toán">
                        <ItemTemplate>
                            <%# Eval("PaymentStatus") %>
                        </ItemTemplate>
                        <ItemStyle Width="70px" />
                    </asp:TemplateField>
                </Columns>
                 <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Ngày ký
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("SignDate","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                        <ItemStyle Width="70px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Ngày bắt đầu
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("BeginDate","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                        <ItemStyle Width="70px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Ngày kết thúc
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("EndDate","{0:dd-MM-yyyy}") %>
                        </ItemTemplate>
                        <ItemStyle Width="70px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="Nhân viên">
                        <ItemTemplate>
                            <asp:Label ID="lblUserID" CssClass="text002" Text='<%# Eval("USER_NAME") %>' runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <Columns>
                    <asp:TemplateField HeaderText="">
                        <HeaderTemplate>
                            Ngày tạo

                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("Create_Date","{0:dd-MM-yyyy}") %>
                            <br />
                            <%# Eval("Create_Date","{0:HH:mm}") %>
                        </ItemTemplate>
                        <ItemStyle Width="70px" />
                    </asp:TemplateField>
                </Columns>
                <Columns>
                    <asp:TemplateField HeaderText="">
                        <ItemTemplate>
                            <div>
                              <a title="Sửa hợp đồng" href='/RenderMain.aspx?muid=TContractEntry&ContractID=<%# Eval("ContractID")%>'>
                                    <img src="/images/ico_detail.png" />
                                </a>&nbsp; <a href="#" class="hidden" onclick='return Export_Word(<%# Eval("ContractID")%>, <%# Eval("ContactTypeID")%>)'
                                    title="Xuất hợp đồng">
                                    <img src="/images/icon_word_export.png" width="20px" height="20px" />
                                </a>&nbsp;
                                <asp:LinkButton ID="btnDelete" CommandArgument='<%# Eval("ContractID")%>' CommandName="DeleteItem"
                                                OnClientClick="return verify()" runat="server" ToolTip="Xóa hợp đồng">
                                           <img src="/images/ico_delete.png" width="22px" height="22px" />
                                            </asp:LinkButton>
                                 <a href="#" style="display:none" onclick='return Export_Phieu_Thu(<%# Eval("ContractID")%>, <%# Eval("ContactTypeID")%>)'
                                    title="Xuất phiếu thu">
                                    <img src="/images/icon_list_1.png" width="22px" height="22px" />
                                </a>&nbsp; <a href="#" title="Quản lý khác" id='other_link_<%# Eval("ContractID")%>' 
                                    style="position: relative;display:none" onmouseover="ShowContent(this, -70, 5)" onmouseout="HideContent(this)">
                                    <img src="/images/24.png" height="18px" />
                                </a>&nbsp; &nbsp; &nbsp;
                            </div>
                            <div id="btnExport" runat="Server" style="display:none">
                                <div class="box_abs menu_other" id='menu_other_<%# Eval("ContractID")%>' onmouseover="Show_This(this)"
                                    onmouseout="Hide_This(this)">
                                    <ul>
                                        <li>
                                            </li>
                                        <li><a class="menu_other_1" href='/RenderPopup.aspx?muid=TContract_Change_User&id=<%# Eval("ContractID")%>'>
                                            Chuyển nhân viên</a></li>
                                        <li><a class="menu_other_1" href='/RenderPopup.aspx?muid=TContract_Update_So_Hoa_Don&id=<%# Eval("ContractID")%>'>
                                            Cập nhật hóa đơn</a></li>
                                    </ul>
                                </div>
                            </div>
                        </ItemTemplate>
                        <ItemStyle Width="140px" CssClass="C col_action" />
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
        <div class="pagination">
            <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="PQTPager1_PageIndexChanged"
                Width="410px" />
        </div>
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block 'end' -->
<script type="text/javascript">
    function Update_So_Hoa_Don(p_obj) {
        $.ajax({
            type: "POST",
            url: "/Default.aspx/Update_So_Hoa_Don",
            data: "{contract_id:'" + p_obj.id + "',value:'" + p_obj.value + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                if (response.d == '4') {
                    alert('Update error');
                }
            },
            error: function (XMLHttpRequest, textStatus, errorThrown) {
                //                alert('Bind_Area_Regis_Form:' + textStatus + ":" + errorThrown); 
            }
        });
    }
</script>
<input type="hidden" value="0" id="hdn_cur_id" />
<script type="text/javascript">
    $(document).ready(function () {
        $(".menu_other_1").fancybox({
            type: 'iframe',
            width: 500,
            height: 150,
            centerOnScroll: true,
            overlayOpacity: '0.8',
            onStart: function () { },
            onComplete: function () {
                $('#fancybox-frame').load(function () {
                    //$('#fancybox-content').height($(this).contents().find('body').height() + 30);
                    //$('#DetailLoading').fadeOut();
                });
            }
        });

    });


    function ShowContent(p_obj, plus_left, plus_top) {
        var current_id = p_obj.id.replace('other_link_', '');
        var div_id = 'menu_other_' + current_id;
        $('#hdn_cur_id').val(current_id);
        $('#' + div_id).css("left", $(p_obj).position().left + plus_left);
        $('#' + div_id).css("top", $(p_obj).position().top + plus_top);
        $('#' + div_id).show();
    }
    function HideContent(p_obj) {
        var current_id = p_obj.id.replace('other_link_', '');
        var div_id = 'menu_other_' + current_id;
        $('#' + div_id).hide();
    }

    function Show_This(p_obj) {
        $(p_obj).show();
    }
    function Hide_This(p_obj) {
        $(p_obj).hide();
    }

    function Contract_Update(p_id, p_value, p_type) {
        $.ajax({
            type: "POST",
            url: "/Login.aspx/Contract_Update",
            data: "{Contract_ID:" + p_id + ", Value:'" + p_value + "', Type:" + p_type + "}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                if (response.d == 1) {
                }
            },
            error: function (XMLHttpRequest, textStatus, errorThrown) {
                alert('Contract_Update Error');
            }
        });

    }

</script>
