<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="RoleList.ascx.cs" Inherits="UserManagement.RoleList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="JAVASCRIPT" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
        return confirm(msg);
    } 
</script>
<script type="text/C#" runat="server">
    protected string TrimText(object p_source, int p_length)
    {
        if (p_source == null) return string.Empty;
        string source = ConvertHtml(Server.HtmlDecode(p_source.ToString()));
        if (source.Length > p_length)
        {
            source = source.Substring(0, p_length);
            source = source.Substring(0, source.LastIndexOf(" ")) + "...";
        }
        return source;
    }

    private string ConvertHtml(string p_source)
    {
        Regex reg = new Regex("<[^>]+>", RegexOptions.IgnoreCase);
        return reg.Replace(p_source, "");
    }
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Role list</h3>
        <a id="btnInsert" runat="Server" href="~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=RoleEntry&action=addnew"
            class="button small"><span>Insert</span></a>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <asp:GridView ID="GV_Roles" runat="server" CssClass="infotable" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%">
            <Columns>
                <asp:TemplateField HeaderText="STT">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle Width="30px" CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Role Name">
                    <ItemTemplate>
                        <asp:Label ID="Label51" CssClass="text002" Text='<%# Eval("NAME") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Description">
                    <ItemTemplate>
                        <asp:Label ID="Label52" CssClass="text002" Text='<%#TrimText(Eval("DESCRIPTION"),20)%>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Create By">
                    <ItemTemplate>
                        <asp:Label ID="Label60" CssClass="text002" Text='<%# UserManagement.UserUtility.BindUserName(Eval("CREATED_BY")) %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle Width="100px" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="User Modified">
                    <ItemTemplate>
                        <asp:Label ID="Label57" CssClass="text002" Text='<%# UserManagement.UserUtility.BindUserName(Eval("MODIFIED_USER_ID")) %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle Width="100px" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <a href='RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=RoleActionList&ID=<%#Eval("ID")%>'
                            class="text002">Set action </a>&nbsp; &nbsp;
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# BindURLAddParam("ID", Eval("ID"))%>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="~/images/ico_detail.png" runat="server" /></asp:HyperLink>
                        <asp:LinkButton ID="btnDelete" PostBackUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=RoleList&action={0}&ID={1}", "delete", Eval("ID"))%>'
                            OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="~/images/ico_delete.png" runat="server" />
                        </asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle Width="140px" CssClass="C" />
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <div class="pagination">
            <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="Pager_PageIndexChanged"
                Width="410px" />
        </div>
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block [end] -->
