<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TConfigList.ascx.cs" 
Inherits="UserMng.TConfigList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="JAVASCRIPT" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
        return confirm(msg);
    } 
</script>

<div class="sb-box">
    <div class="header">
        <h3>
            TConfig list</h3>
        <a href="RenderModule.aspx?smid=UserManagement&md=TConfigEntry.ascx&muid=TConfigEntry&action=addnew" style='<%# "display:"+Style_Admin() %>'
            class="button small"><span>Insert</span></a>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <div class="search_box" align="center">
            <table cellpadding="0" cellspacing="0">
                <tr class="trLabelFilter1">
                    <td>
                       ConfigName
                    </td>
                    <td>
                        <asp:TextBox ID="txtSearch" CssClass="inputtext" Width="100px" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:LinkButton ID="btnSearch" CssClass="button small" runat="server" OnClick="btnSearch_Click">
                                            <span>Search</span>
                        </asp:LinkButton>
                    </td>
                </tr>
            </table>
        </div>
        <div class=" clear">
        </div>
        <div>
        <asp:GridView ID="gvList" runat="server" CssClass="infotable" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%" 
                onrowcommand="gvList_RowCommand" onrowdatabound="gvList_RowDataBound">
            <Columns>
                <asp:TemplateField HeaderText="No.">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle Width="30px" CssClass="C" />
                </asp:TemplateField>
            </Columns>
             <Columns>
                <asp:TemplateField HeaderText="Config Name">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton1" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="1-1">
                            Config Name &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblConfigName" CssClass="text002" Text='<%# Eval("ConfigName") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
             <Columns>
                <asp:TemplateField HeaderText="Config Value">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton5" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="2-1">
                            Config Value &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblConfigValue" CssClass="text002" Text='<%# Eval("ConfigValue") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:HyperLink ID="Label6" CssClass="text002" NavigateUrl='<%# BindURLAddParam("ConfigID", Eval("ConfigID"))%>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="~/images/ico_detail.png" runat="server" /></asp:HyperLink>
                        <asp:LinkButton ID="LinkButton1" OnClientClick='return confirm("Do you want delete this item?");' PostBackUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=TConfigList&action={0}&ConfigID={1}", "delete", Eval("ConfigID"))%>'
                            runat="server">
                            <asp:Image ID="Image2" ImageUrl="~/images/ico_delete.png" runat="server" />
                        </asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle Width="60px" CssClass="C" />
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
<!-- Table block 'end' -->
