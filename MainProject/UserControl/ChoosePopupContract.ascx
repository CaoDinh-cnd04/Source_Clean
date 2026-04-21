<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ChoosePopupContract.ascx.cs"
    Inherits="MainProject.UserControl.ChoosePopupContract" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="JAVASCRIPT" type="text/javascript">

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

     function CheckValid() {
        var hdnSelectedValue = document.getElementById('<%=hdnSelectedValue.ClientID %>');
        if (hdnSelectedValue.value == '0') {
            alert('Chọn hợp đồng');
            return false;
        }
        else {

            if (window.opener != null && !window.opener.closed) {
                window.opener.Reload_Contract(hdnSelectedValue.value);
            }
            window.close();

            return true;
        }
     }

    function setValueSelected(p_value) {
        var hdnSelectedValue = document.getElementById('<%=hdnSelectedValue.ClientID %>');
        hdnSelectedValue.value = p_value;
    }

</script>
<asp:HiddenField ID="hdnSelectedValue" Value="0" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>Danh sách hợp đồng</h3>
        <asp:LinkButton ID="btnChoose" runat="server" CssClass="button small" OnClientClick="return CheckValid();" ><span>Chọn hợp đồng</span></asp:LinkButton>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box" align="center">
            <table class="floatLeft">
                <tr class="trLabelFilter">
                    <td>Loại dịch vụ
                    </td>
                    <td>Trạng thái
                    </td>
                    <td>Nhân viên
                    </td>
                    <td>Tìm theo
                    </td>
                    <td colspan="2">&nbsp;
                    </td>
                </tr>

                <tr class="trLabelFilter1">
                    <td>
                        <asp:DropDownList ID="dl_contract_type" Width="150px" CssClass="select" runat="server">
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
                            STT<br />
                            Mã HD
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# numpage() + Container.DisplayIndex + 1%>
                            <br />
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
                            Thanh toán<br />
                            Số ngày
                        </HeaderTemplate>
                        <ItemTemplate>
                            <%# Eval("PaymentPersen") %>
                            <br />
                            <%# Eval("Days","{0:N0}") %>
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
                <%--<Columns>
                    <asp:TemplateField HeaderText="Trạng thái">
                        <ItemTemplate>
                            <asp:Label ID="lblStatus" CssClass="text002" Text='<%# getStatus(Eval("Status")) %>'
                                runat="server"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>--%>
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
                            <%# Eval("Create_Date","{0:dd-MM-yyyy HH:mm}") %>
                        </ItemTemplate>
                        <ItemStyle Width="120px" />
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
                        <ItemStyle Width="120px" />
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
                        <ItemStyle Width="120px" />
                    </asp:TemplateField>
                </Columns>

                <Columns>
                <asp:TemplateField HeaderText="Chọn" ItemStyle-CssClass="C">
                    <ItemTemplate>
                        <input id="Radio1" type="radio" name="ABC" value='<%# Eval("ContractID") + "|" + Eval("ContractCode") + "|" + Eval("CustomerName")+ "|" + Eval("CustomerCode")+ "|" + Eval("ValueBefTax","{0:N0}")+ "|" + Eval("CustomerID")  %>' onclick="setValueSelected(this.value);" />
                    </ItemTemplate>
                    <HeaderStyle Width="60px" />
                    <ItemStyle Wrap="True" CssClass="C"></ItemStyle>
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

<input type="hidden" value="0" id="hdn_cur_id" />

