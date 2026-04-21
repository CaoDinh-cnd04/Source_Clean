<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ActionList.ascx.cs" Inherits="UserManagement.ActionList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
        return confirm(msg);
    } 
</script>
<div class="sb-box">
    <div class="header">
        <h3>
            Action list
        </h3>
        <a ID="btnInsertAction" runat="Server" href="~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=ActionEntry&action=addnew"
            class="button small"><span>Insert</span></a>
    </div>
        <div class=" clear"></div>

    <div class="bcont">
        <asp:GridView ID="GV_ActionList" runat="server" CssClass="infotable" 
            AutoGenerateColumns="False" AllowPaging="false" AlternatingRowStyle-CssClass="bg"
            Width="100%" >
            <Columns>
                <asp:TemplateField HeaderText="No.">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle Width="45px" CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Action Name">
                    <ItemTemplate>
                        <asp:Label ID="Label51" CssClass="text002" Text='<%# Eval("NAME") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Category">
                    <ItemTemplate>
                        <asp:Label ID="lbCategory" CssClass="text002" Text='<%# Eval("CATEGORY") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Created By">
                    <ItemTemplate>
                        <asp:Label ID="Label55" CssClass="text002" Text='<%# BindUsername(Eval("CREATED_BY")) %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns> 
            <Columns>
                <asp:TemplateField HeaderText="Data Create">
                    <ItemTemplate>
                        <asp:Label ID="Label52" CssClass="text002" Text='<%# Eval("DATE_ENTERED", "{0:dd/MM/yyyy}")%>' runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="User Modified">
                    <ItemTemplate>
                        <asp:Label ID="Label60" CssClass="text002" Text='<%# BindUsername(Eval("MODIFIED_USER_ID"))%>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Date Modfied">
                    <ItemTemplate><%--'<%#Bind_Date_modified(Eval("ID"))  %>'--%>
                        <asp:Label ID="Label57" CssClass="text002" Text='<%# Eval("DATE_MODIFIED","{0:dd/MM/yyyy}") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns> 
            <Columns>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEditAction" CssClass="text002" NavigateUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=ActionEntry&ID={0}", Eval("ID"))  %>'
                            runat="server"><asp:Image ID="Image1" ImageUrl="~/images/ico_detail.png" runat="server" /></asp:HyperLink>

                            <asp:LinkButton ID="btnDeleteAction" 
                        PostBackUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=ActionList&action={0}&ID={1}", "delete", Eval("ID"))%>' 
                        OnClientClick="return verify()" runat="server" ><asp:Image ID="Image2" ImageUrl="~/images/ico_delete.png" runat="server" /></asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle Width="60px" CssClass="C" />
                </asp:TemplateField>
    
            </Columns>
            
        </asp:GridView>

        <div class="pagination">
          <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="Pager_PageIndexChanged"
                Width="410px" />
        </div>
        <div class=" clear"></div>
    </div>
</div>
<!-- table, pagination [end] -->
