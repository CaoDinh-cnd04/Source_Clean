<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CustomerEntry.ascx.cs"
    Inherits="MainProject.UserControl.CustomerEntry" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>

<%@ Register Src="Tab_Customer.ascx" TagName="Tab_Customer" TagPrefix="uc1" %>

<script language="javascript" type="text/javascript">

    function fill_data(p_data, p_type) {
        if (p_type == 1) // Nguoi dai dien
            Check_Cust_Exists(p_data);
        return;

        if (p_type == 1) // Nguoi dai dien
        {
            $('#<%=txt_NDD.ClientID%>').val(p_data);
        }
        else if (p_type == 3) // Email
        {
        }
        else if (p_type == 2) // dien thoai
        {
            $('#<%=txt_phone.ClientID%>').val(p_data);
            // $('#<%=txt_contact_phone.ClientID%>').val(p_data);
        }
    }

    function Check_Cust_Exists(p_name) {
        $.ajax({
            type: "POST",
            url: "/Login.aspx/Check_Cust_Exists",
            data: "{p_name:'" + p_name + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                if (response.d == '1') {
                    $('#lbl_alert_exists').show();
                    $('#<%=hdn_check_exists.ClientID%>').val('1')
                }
                else {
                    $('#<%=hdn_check_exists.ClientID%>').val('0')
                    $('#lbl_alert_exists').hide();
                }
            },
            error: function (XMLHttpRequest, textStatus, errorThrown) {
                alert('Check_Cust_Exists:' + textStatus + ":" + errorThrown);
            }
        });
    }

    function Check_Cust_UserName_Exists(p_username) {
        $.ajax({
            type: "POST",
            url: "/Login.aspx/Check_Cust_UserName_Exists",
            data: "{p_username:'" + p_username + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: function (response) {
                if (response.d == '1') {
                    $('#lbl_alert_username_exists').show();
                    $('#<%=hdn_check_username_exists.ClientID%>').val('1')
                }
                else {
                    $('#<%=hdn_check_username_exists.ClientID%>').val('0')
                    $('#lbl_alert_username_exists').hide();
                }
            },
            error: function (XMLHttpRequest, textStatus, errorThrown) {
                alert('Check_Cust_UserName_Exists:' + textStatus + ":" + errorThrown);
            }
        });
    }



    function View_Customer_By_Key() {
        var search_key = $('#MainContent_ctl00_txt_name').val();
        window.open("/RenderMain.aspx?muid=Customer&p_search_type=1&p_search_key=" + search_key, "Customer_Popup_By_Key", "menubar=no,width=1200,height=600,scrollbars=yes");
        return false;
    }

    function Check_Update() {
        var is_exists = $('#<%=hdn_check_exists.ClientID%>').val()
        if (<%=this.CustID%> == 0 && is_exists == '1') {
            alert('Không thể tạo mới khách hàng này, tên khách hàng đã tồn tại');
            return false;
        }
        return true;
    }

    $(document).ready(function () {
        if (<%=this.CustID%> == 0) {
            $('#MainContent_ctl00_dl_loaikhachhang').val('52');
        }
        if (<%=this.CustomerLoginID%> != 0) {
            $('#btnList').remove();
            $('#<%=btnDelete.ClientID%>').remove();
        }
    });



</script>
<asp:HiddenField ID="hdn_check_exists" Value="0" runat="server" />
<asp:HiddenField ID="hdn_check_username_exists" Value="1" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>Thông tin khách hàng
        </h3>
        <a class="button small" id="btnList" href="/RenderMain.aspx?muid=Customer"><span>Về danh sách</span></a>
    </div>
    <div class="clear">
    </div>
    <%--<uc1:Tab_Customer ID="Tab_Customer1" runat="server" />--%>
    <div class="bcont1">
        <div class="selection">
            <table width="1000px">
                <tr>
                    <td class="setup01">Tên khách hàng:
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txt_name" CssClass="inputtext" onchange="fill_data(this.value, 1)" runat="server" Text=''
                            Width="90%" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txt_name"
                            SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                            ErrorMessage='Nhập tên khách hàng'></asp:RequiredFieldValidator>
                        <span id="lbl_alert_exists" style="display: none;" class="alert">Khách hàng này đã tồn tại
                            <a href="#" onclick="return View_Customer_By_Key()">(Danh sách khách trùng)</a>
                        </span>
                    </td>
                    <td class="setup01">Pháp danh:
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txt_namecode" CssClass="inputtext" runat="server" Text=''
                            Width="188px" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txt_namecode"
                            SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                            ErrorMessage='Nhập pháp danh'></asp:RequiredFieldValidator>
                    </td>

                </tr>



                <tr>
                    <td class="setup01">Địa chỉ:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox CssClass="inputtext" Width="90%" ID="txt_address" runat="server"
                            Text='' />
                    </td>
                </tr>

                <tr class="hidden">
                    <td class="setup01">Tỉnh/TP:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_area" Width="200px" runat="server" OnSelectedIndexChanged="dl_area_SelectedIndexChanged"
                            AutoPostBack="true">
                        </asp:DropDownList>
                        <%--<asp:CustomValidator ID="CustomValidator3" runat="server" ValidationGroup="REGISTER"
             ControlToValidate="dl_area" ErrorMessage="Choose Area" ClientValidationFunction="validateChooseDropList"></asp:CustomValidator>--%>
                    </td>
                    <td class="setup01">Phường/xã :
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_ter" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Điện thoại:
                    </td>
                    <td class="setup02">
                        <asp:TextBox MaxLength="50" CssClass="inputtext" onchange="fill_data(this.value, 2)" Width="188px" ID="txt_tel"
                            runat="server" Text='' />
                    </td>
                    <td class="setup01">Email:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" onchange="fill_data(this.value, 3)" ID="txt_email" Width="188px" runat="server"
                            Text='' />
                    </td>

                </tr>
                <tr>
                    <td class="setup01">UserName:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_Login_UserName" Width="188px" runat="server" Text='' />
                        <span id="lbl_alert_username_exists" style="display: none;" class="alert">UserName này đã tồn tại, vui lòng chọn tên khác.</span>
                    </td>

                    <td class="setup01">Password:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_Login_Password" Width="188px" runat="server"/>
                    </td>
                </tr>
                <tr class="hidden">
                    <td class="setup01">Tình trạng:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_status" Width="200px" runat="server">
                            <asp:ListItem Text="Hoạt động" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Tạm dừng" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </td>

                    <td class="setup01 "></td>
                    <td class="setup02 "></td>

                </tr>

                <tr class="hidden">
                    <td class="setup01">Di động:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" onchange="fill_data(this.value, 2)" ID="txt_phone" Width="188px" runat="server"
                            Text='' />
                    </td>
                    <td class="setup01 ">Fax:
                    </td>
                    <td class="setup02 ">
                        <asp:TextBox ID="txt_fax" CssClass="inputtext" Width="188px" runat="server" Text=''
                            MaxLength="250" />
                    </td>

                </tr>
                <tr class="">
                    <td class="setup01">CCCD:
                    </td>
                    <td class="setup02">
                        <asp:TextBox ID="txtTaxCode" CssClass="inputtext" Width="188px" runat="server" Text=''
                            MaxLength="250" />
                    </td>
                    <td class="setup01">Ngày cấp:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_Cap_Ngay_Tai" Width="188px" runat="server" Text='' />
                    </td>

                </tr>
                <tr>
                    <td class="setup01">Nơi cấp:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox CssClass="inputtext" Width="90%" ID="txt_address_2" runat="server"
                            Text='' />
                    </td>
                </tr>
                <tr class="hidden">

                    <td class="setup01">Người đại diện (NDD):
                    </td>
                    <td class="setup02">
                        <div style="float: left;">
                            <asp:DropDownList CssClass="select" ID="dl_gender_ndd" Width="50px" runat="server">
                                <asp:ListItem Text="Ông" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Bà" Value="2"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div style="float: left;">
                            <asp:TextBox ID="txt_NDD" CssClass="inputtext" Width="188px" onchange="fill_data(this.value, 1)" runat="server" Text=''
                                MaxLength="250" />
                            <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txt_NDD"
                                SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                ErrorMessage='Nhập tên người đại diện'></asp:RequiredFieldValidator>--%>
                        </div>
                    </td>

                </tr>
                <tr class="hidden">

                    <td class="setup01">Chức vụ NDD:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_Chuc_Vu_NDD" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                    <td class="setup01">Phòng ban NDD:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_Phong_Ban_NDD" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>


                <tr class="hidden">
                    <td class="setup01">Ngành nghề:
                    </td>
                    <td class="setup02">
                        <asp:TextBox MaxLength="50" CssClass="inputtext" Width="188px" ID="txt_nganhnghe"
                            runat="server" Text='' />
                    </td>
                    <td class="setup01">Qui mô:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_quimo" Width="188px" runat="server"
                            Text='' />
                    </td>
                </tr>
                <tr class="hidden">

                    <td class="setup01">Loại hình:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_loaihinh" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                    <td class="setup01">Lĩnh vực hoạt động:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_linhvuchd" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr class="hidden">
                    <td class="setup01 ">Nhân viên chăm sóc:
                    </td>
                    <td class="setup02 ">
                        <asp:DropDownList CssClass="select" ID="dl_nhanvienchamsoc" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                    <td class="setup01 ">Nguồn:
                    </td>
                    <td class="setup02 ">
                        <asp:DropDownList CssClass="select" ID="dl_source" Width="200px" runat="server">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator_dl_source" ControlToValidate="dl_source"
                            SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                            ErrorMessage="Vui lòng chọn nguồn" InitialValue="0" />
                    </td>
                </tr>

                <tr class="hidden">
                    <td class="setup01">Số tài khoản:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_bank_code" Width="188px" runat="server"
                            Text='' />
                    </td>
                    <td class="setup01">Ngân hàng:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_bank" Width="188px" runat="server"
                            Text='' />
                    </td>
                </tr>
                <tr class="hidden">
                    <td class="setup01">Loại Khách hàng:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_loaikhachhang" Width="200px" runat="server">
                        </asp:DropDownList>
                    </td>
                    <td class="setup01">Chương trình quan tâm:
                    </td>
                    <td class="setup02">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_chuongtrinhquantam" Width="188px" runat="server"
                            Text='' />
                    </td>
                </tr>
                <tr class="hidden">
                    <td class="setup01 hidden">Điên thoại liên hệ:
                    </td>
                    <td class="setup02 hidden">
                        <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txt_contact_phone" Width="188px" runat="server"
                            Text='' />
                    </td>
                    <td class="setup01">Loại:
                    </td>
                    <td class="setup02">
                        <asp:DropDownList CssClass="select" ID="dl_customer_type" Width="200px" runat="server">
                            <asp:ListItem Text="Công ty" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Cá nhân" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="setup01">Ghi chú:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox ID="txt_note" CssClass="inputtext" TextMode="MultiLine" Height="60px"
                            Width="795px" runat="server" Text='' MaxLength="250" />
                    </td>
                </tr>
                <tr>
                    <td colspan="4" class="pdT10 C">
                        <asp:LinkButton CssClass="button" ID="btnUpdate" OnClick="btnUpdate_Click" runat="server" CausesValidation="True" OnClientClick="return Check_Update()"
                            ValidationGroup="REGISTER">
                                    <span style="padding-left:10px"> Cập nhật</span>
                        </asp:LinkButton>
                        &nbsp;
                        <asp:LinkButton CssClass="button" ID="btnDelete" OnClick="btnDelete_Click" OnClientClick="return verify_delete();" runat="server">
                                    <span style="padding-left:10px"> Xoá</span>
                        </asp:LinkButton>

                    </td>
                </tr>
                <tr>
                    <td colspan="4" class="pdT10 C">
                        <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REGISTER"
                            ID="ValidationSummary2" runat="server" />
                    </td>
                </tr>
            </table>
        </div>
    </div>
</div>










