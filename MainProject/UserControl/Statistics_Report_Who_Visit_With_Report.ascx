<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Statistics_Report_Who_Visit_With_Report.ascx.cs"
    Inherits="MainProject.UserControl.Statistics_Report_Who_Visit_With_Report" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<%@ Register Src="Chart_Column.ascx" TagName="Chart_Column" TagPrefix="uc1" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = '<%=this.ClientLanguageMsg("Msg_Confirm_Delete") %>';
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


    function Show_Popup_Visit_Report_Detail(p_user_id, p_obj) {
        var url = "Renderpopup.aspx?muid=Statistics_Visit_Report_Detail_Popup&user_id=" + p_user_id;
        url += "&from_date=" + $('#MainContent_ctl00_txtDateFrom_dateInput_TextBox').val();
        url += "&to_date=" + $('#MainContent_ctl00_txtDateTo_dateInput_TextBox').val();
        url += "&Employee=" + $(p_obj).html();

        window.open(url, "Statistics_Visit_Report_Detail_Popup", "menubar=no,width=825,height=600,scrollbars=yes");
        return false;
    }

</script>
<div class="sb-box">
    <div class="header">
        <h3>Report Statistics Who Visit
        </h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export"
            OnClick="btnExport_Click" runat="server">
                <span><%=this.ClientLanguageMsg("Export")%></span>
        </asp:LinkButton>
    </div>
    <div class="clear">
    </div>
    <div class="search_box">
        <asp:Panel ID="Panel1" DefaultButton="btnSearch" runat="server">
            <table>
                <tr class="trLabelFilter">
                    <td>
                        <%=this.ClientLanguageMsg("From Date")%>
                    </td>
                    <td>
                        <%=this.ClientLanguageMsg("To Date")%>
                    </td>
                    <td>
                        <%=this.ClientLanguageMsg("Search type")%>
                    </td>
                    <td></td>
                    <td>&nbsp;
                    </td>
                </tr>
                <tr class="trLabelFilter1">
                    <td>
                        <radCln:RadDatePicker ID="txtDateFrom" MinDate="1999-01-01" CssClass="datePicker"
                            Width="120px" AllowEmpty="false" runat="server" MaxDate="2099-12-16">
                            <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ShowPopupCalendar(this.id)"
                                DateFormat="yyyy/MM/dd" Width="170px">
                            </DateInput>
                            <PopupButton Visible="true"></PopupButton>
                        </radCln:RadDatePicker>
                    </td>
                    <td>
                        <radCln:RadDatePicker ID="txtDateTo" CssClass="datePicker" Width="120px" AllowEmpty="false"
                            MinDate="1999-01-01" runat="server" MaxDate="2099-12-16">
                            <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ShowPopupCalendar(this.id)"
                                DateFormat="yyyy/MM/dd" Width="170px">
                            </DateInput>
                            <PopupButton Visible="True"></PopupButton>
                        </radCln:RadDatePicker>
                    </td>
                    <td>
                        <asp:DropDownList ID="dl_search_type" runat="server" Width="150px" CssClass="select">
                            <asp:ListItem Text="ALL" Value="-1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Employee name" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Report name" Value="2"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td valign="top">
                        <asp:TextBox ID="txt_search_text" placeholder="name" CssClass="inputtext"
                            Width="150px" runat="server"></asp:TextBox>
                    </td>
                    <td valign="top">
                        <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                            runat="server">
                        <span><%=this.ClientLanguageMsg("Search")%></span>
                        </asp:LinkButton>
                    </td>
                </tr>
            </table>
        </asp:Panel>

    </div>
    <div class="bcont" id="divPrint">
        <div id='tbl_data'>
            <div id="img_loading"></div>
            <h2 style="text-align: center; margin: 10px;">Who Visit Report</h2>
            <table cellspacing="0" border="1" class="definition" style="display: none;">
                <thead>
                    <tr>
                        <th>
                            <b>Note:
                            </b>
                            This view list user visit report
                        </th>
                    </tr>
            </table>
            <br />
            <table cellspacing="0" border="1" width="100%" class="infotable">
                <thead>
                    <tr>
                        <th>No.
                        </th>
                        <th>Employee name</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rpt_list" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="L">
                                    <%# Eval("[NUM]")%>
                                </td>
                                <td class="L">
                                    <a href='#' onclick='Show_Popup_Visit_Report_Detail(<%# Eval("[User_ID]")%>, this)'><%# Eval("[Employee_Name]")%></a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
        <div class=" clear">
        </div>
        <div class="pagination">
            <table border="0" cellspacing="0" cellpadding="0" width="100%">
                <tr>
                    <td>
                        <pqt:PQTPager ID="PQTPager1" NextButtonText=">" PreviousButtonText="<" FirstPageText="I<"
                            LastPageText=">I" runat="server" Width="410px" OnPageIndexChanged="PQTPager1_PageIndexChanged" />
                    </td>
                    <td>
                        <b>
                            <%=this.ClientLanguageMsg("Total_Result")%>: </b>
                        <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Text=""></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </div>
</div>
