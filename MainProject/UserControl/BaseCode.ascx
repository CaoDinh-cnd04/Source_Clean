<%@ Control Language="C#" EnableViewState="true" AutoEventWireup="true" CodeBehind="BaseCode.ascx.cs"
    Inherits="MainProject.UserControl.BaseCode" %>
<div class="sb-box">
    <div class="header">
        <h3>Thông tin chung
        </h3>
    </div>
    <div class="clear">
    </div>
    <div class="bcont">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
                <td width="38%" class="T" id="GroupBaseCode_main">
                    <div class="header">
                        <h3>Group base code
                        </h3>
                    </div>
                    <div class="selection">
                        <div class="R">
                            <asp:Button ID="btnResetGroup" runat="server" Text="Reset" CssClass="btn-2" OnClick="btnResetGroup_Click" />
                            &nbsp;
                            <asp:Button ID="btnSaveGroupCode" runat="server" Text="Lưu" CssClass="btn-2" OnClick="btnSaveGroupCode_Click" />
                            &nbsp;
                            <asp:Button ID="btnDeleteGroup" runat="server" Text="Xóa" CssClass="btn-2" OnClientClick="return confirm('Do you want delete it');" />
                        </div>
                        <div class="pdT20">
                            <table width="100%" border="0" cellspacing="0" cellpadding="0">
                                <tr>
                                    <th width="20%" class="setup01">
                                        <asp:Label ID="Label6" runat="server" Text="Tên nhóm"></asp:Label>
                                    </th>
                                    <td class="setup02" width="50%">
                                        <asp:TextBox ID="txtGroupName" runat="server" CssClass="inputtext" Width="90%"></asp:TextBox>
                                    </td>
                                    <th width="15%" class="setup01">
                                        <asp:Label ID="Label8" runat="server" Text="ID cha"></asp:Label>
                                    </th>
                                    <td class="setup02">
                                        <asp:TextBox ID="txtParentID" runat="server" CssClass="inputtext" Width="90%"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <th class="setup01">Keyword
                                    </th>
                                    <td class="setup02">
                                        <asp:TextBox ID="txtKeyword" runat="server" CssClass="inputtext" Width="90%"></asp:TextBox>
                                    </td>
                                    <th class="setup01">
                                        <asp:Label ID="Label11" runat="server" Text="Thứ tự"></asp:Label>
                                    </th>
                                    <td class="setup02">
                                        <asp:TextBox ID="txtSortOrder" runat="server" CssClass="inputtext" Width="90%"></asp:TextBox>
                                    </td>
                                </tr>

                            </table>
                        </div>
                    </div>
                    <div class="box_bc">

                        <table width="100%" border="0" cellspacing="0" class="TboardBox" cellpadding="0">
                            <tr>
                                <td height="10px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:TreeView ID="treeCategory" name="treeCategory" EnableClientScript="true" runat="server"
                                        ShowLines="true" OnSelectedNodeChanged="treeCategory_SelectedNodeChanged">
                                        <NodeStyle Font-Bold="true" />
                                    </asp:TreeView>
                                </td>
                            </tr>
                        </table>

                    </div>
                </td>
                <td width="30px">&nbsp
                </td>
                <td class="T">
                    <div class="header">
                        <h3>base code
                        </h3>
                    </div>
                    <div class="selection">
                        <div class="R">
                            <asp:Button ID="btnResetBase" runat="server" Text="Reset" CssClass="btn-2" OnClick="btnResetBase_Click" />
                            &nbsp;
                            <asp:Button ID="btnSaveBaseCode" runat="server" Text="Lưu" CssClass="btn-2" OnClick="btnSaveBaseCode_Click" />
                            &nbsp;
                            <asp:Button ID="btnDeleteBaseCode" runat="server" Text="Xóa" CssClass="btn-2"
                                OnClick="btnDelete_Click" OnClientClick="return confirm('Do you want delete it');" />
                        </div>
                        <div class="pdT20">
                            <table width="100%" border="0" cellspacing="0" class="TboardBox" cellpadding="0">
                                <tr>
                                    <th width="80px" class="setup01">Tên
                                    </th>
                                    <td class="setup02">
                                        <asp:TextBox ID="txtBaseCodeName" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                                    </td>
                                    <th width="80px" class="setup01">Thứ tự
                                    </th>
                                    <td class="setup02" width="150px">
                                        <asp:TextBox ID="txtSortOrderBase" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <th class="setup01">Tùy chọn 1
                                    </th>
                                    <td class="setup02">
                                        <asp:TextBox ID="txtOption1" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                                    </td>
                                    <th class="setup01">Tùy chọn 2
                                    </th>
                                    <td class="setup02">
                                        <asp:TextBox ID="txtOption2" runat="server" CssClass="inputtext" Width="80%"></asp:TextBox>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                    <div class="box_bc">

                        <asp:GridView ID="gvBaseCode" runat="server" Width="100%" AutoGenerateColumns="False" CssClass="infotable"
                            CellSpacing="1" CellPadding="0"  OnRowCommand="gvBaseCode_RowCommand">
                            <Columns>
                                <asp:TemplateField HeaderText="ID Nhóm">
                                    <ItemTemplate>
                                        &nbsp
                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("GroupID") %>' />
                                    </ItemTemplate>
                                    <HeaderStyle Width="50px" CssClass="setup01" HorizontalAlign="center" />
                                    <ItemStyle CssClass="setup01" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="ID">
                                    <ItemTemplate>
                                        &nbsp
                                            <asp:Label ID="Label5" runat="server" Text='<%# Eval("BaseID") %>' />
                                    </ItemTemplate>
                                    <HeaderStyle Width="50px" CssClass="setup01" HorizontalAlign="center" />
                                    <ItemStyle CssClass="setup01" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Tiêu đề">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkLink" runat="server" Text='<%#" - "+ Eval("Name")%>' CommandArgument='<%# Eval("GroupID") + "," + Eval("BaseID") %>' />
                                    </ItemTemplate>
                                    <HeaderStyle CssClass="setup01" HorizontalAlign="Center" />
                                    <ItemStyle CssClass="L" />
                                </asp:TemplateField>
                            </Columns>
                            <RowStyle HorizontalAlign="Center" />
                            <HeaderStyle HorizontalAlign="Center" />
                        </asp:GridView>

                    </div>
                </td>
            </tr>

        </table>

    </div>
</div>
<script type="text/javascript">
    if ('<%=this.GroupID%>' == '5') {
        $('#GroupBaseCode_main').remove();
    }
</script>