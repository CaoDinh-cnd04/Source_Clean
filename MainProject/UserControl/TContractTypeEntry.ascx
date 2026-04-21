<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TContractTypeEntry.ascx.cs"
    Inherits="MainProject.UserControl.TContractTypeEntry" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>

<div class="sb-box">
    <div class="header">
        <h3>Cập nhật loại dịch vụ
        </h3>
    </div>
    <div class="clear">
    </div>
    <div class="bcont">
        <div class="selection">

            <table width="1000px">
                <tr>
                    <td class="setup01" width="130px">Tên loại dịch vụ:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox ID="txt_name" CssClass="inputtext"  runat="server" Text=''
                            Width="90%" />
  
                    </td>
                </tr>
              
                <tr>
                    <td class="setup01" width="130px">Thứ tự:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox ID="txt_SortOrder" CssClass="inputtext"  runat="server" Text=''
                            Width="90%" />
                     
                    </td>
                </tr>

                                <tr>
                    <td class="setup01" width="130px">Option 1:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox ID="txt_option1" CssClass="inputtext"  runat="server" Text=''
                            Width="90%" />
                     
                    </td>
                </tr>

                                <tr>
                    <td class="setup01" width="130px">Option 2:
                    </td>
                    <td class="setup02" colspan="3">
                        <asp:TextBox ID="txt_option2" CssClass="inputtext"  runat="server" Text=''
                            Width="90%" />
                     
                    </td>
                </tr>


                <tr>
                    <td colspan="4" class="pdT10 C">
                        <asp:LinkButton CssClass="button" ID="btnUpdate" OnClick="btnUpdate_Click" runat="server" CausesValidation="True"
                            ValidationGroup="REGISTER">
                                    <span style="padding-left:10px"> Cập nhật</span>
                        </asp:LinkButton>
                        &nbsp;
                        <asp:LinkButton CssClass="button" ID="btnDelete" OnClick="btnDelete_Click" OnClientClick="return verify_delete();" runat="server">
                                    <span style="padding-left:10px"> Xoá</span>
                        </asp:LinkButton>
                        &nbsp; <a href="/RenderMain.aspx?muid=TContractTypeList" class="button"><span>Về danh sách</span>
                        </a>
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
