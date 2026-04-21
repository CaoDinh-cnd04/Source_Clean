<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Statistics_Visit_Report_Detail_Popup.ascx.cs"
    Inherits="MainProject.UserControl.Statistics_Visit_Report_Detail_Popup" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = '<%=this.ClientLanguageMsg("Msg_Confirm_Delete") %>';
        return confirm(msg);
    }


</script>
<asp:HiddenField ID="hdnCusID" Value="0" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>
            <%=this.ClientLanguageMsg("Statistics detail of")%> <%=PQT.Common.Helper.ValidateParam("Employee","") %>
        </h3>
        <asp:LinkButton ID="btnChooseCustomer" runat="server" CssClass="button small" OnClientClick="return window.close();"><span><%=this.ClientLanguageMsg("Close")%></span></asp:LinkButton>
    </div>
    <div class="clear">
    </div>
    <div class="bcont">
        <div class='list_img'>
            <table cellspacing="0" border="1" width="100%" class="infotable">
                <tr>
                    <th>No.
                    </th>
                    <th>Report name
                    </th>
                    <th>Date
                    </th>
                </tr>
                <asp:Repeater ID="rpt_list" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <%#Container.ItemIndex + 1%>
                            </td>
                            <td>
                                <%#Eval("Report_Name")%>
                            </td>
                            <td>
                                <%#Eval("Log_Date", "{0:yyyy/MM/dd}")%>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </table>
        </div>
        <div class=" clear">
        </div>
    </div>
</div>
