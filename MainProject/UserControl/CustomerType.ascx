<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CustomerType.ascx.cs"
    Inherits="MainProject.UserControl.CustomerType" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        //all we have to do is return the return value of the confirm() method
        return confirm(msg);
    }
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Customer Type List
        </h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export" OnClick="btnExport_Click"
            runat="server">
                <span>Export</span>
        </asp:LinkButton>
        <a id="btnInsert" runat="Server" href="/RenderMain.aspx?muid=CustomerTypeEntry&action=addnew"
            class="button small"><span>Insert</span></a>
    </div>
    <div class="clear">
    </div>
    <div class="bcont">
        <asp:GridView ID="gv_customertype" CssClass="infotable" runat="server" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gv_customertype_RowCommand"
            OnRowDataBound="gv_customertype_RowDataBound">
            <Columns>
                <asp:TemplateField HeaderText="No.">
                    <ItemTemplate>
                        <%# Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" Width="45px" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Zuellig Code">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtnZuelligCode" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="1-1">
                            Zuellig Code &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblZuelligCode" CssClass="text002" Text='<%# Eval("ZuelligCode") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="KimDo Code">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtnKimDoCode" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="2-1">
                            KimDo Code &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblKimDoCode" CssClass="text002" Text='<%# Eval("KimDoCode") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
           <%-- <Columns>
                <asp:TemplateField HeaderText="Servier Code">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtnServierCode" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="4-1">
                            Servier Code &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblServierCode" CssClass="text002" Text='<%# Eval("ServierCode") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>  --%>
            <Columns>
                <asp:TemplateField HeaderText="Customer Type Name">
                    <HeaderTemplate>
                        <asp:LinkButton ID="LinkButton3" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="3-1">
                            Customer Type Name &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label51" CssClass="text002" Text='<%# Eval("CustomerTypeName") %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Parent">
                    <HeaderTemplate>
                        <asp:LinkButton ID="btnSortParent" CssClass="Link_Header" runat="server" CommandName="SortItem"
                            CommandArgument="5-1">
                           Parent &nbsp;
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label1" CssClass="text002" Text='<%# GetCustypeName(Eval("ParentID")) %>'
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# String.Format("/RenderMain.aspx?muid=CustomerTypeEntry&ID={0}", Eval("CustomerTypeID"))  %>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" /></asp:HyperLink>
                        <asp:LinkButton ID="btnDelete" PostBackUrl='<%# String.Format("/RenderMain.aspx?muid=CustomerType&action={0}&ID={1}", "delete", Eval("CustomerTypeID"))%>'
                            OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" /></asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle Width="60px" CssClass="C" />
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <div class=" clear">
        </div>
    </div>
</div>
