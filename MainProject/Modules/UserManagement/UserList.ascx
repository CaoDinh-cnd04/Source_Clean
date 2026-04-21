<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="UserList.ascx.cs" Inherits="UserManagement.UserList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
 <SCRIPT LANGUAGE=JAVASCRIPT type="text/javascript">
     function verify() {
         msg = "Bạn chắc chắn muốn xóa thông tin này không?";
         //all we have to do is return the return value of the confirm() method
         return confirm(msg);
     }
 </SCRIPT>
<!-- Table block [begin] -->
<div class="sb-box">
    <!-- Table block header [begin] -->
    <div class="header">
        <h3>
            Danh sách thành viên</h3>
        <a ID="btnInsert" runat="Server" href="~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserEntry&action=addnew"
            class="button small"><span>Tạo mới</span></a>
    </div>
    <div class=" clear">
    </div>
      
    <div class="search_box">
        <table align="center" cellpadding="0" cellspacing="0">
            <tr>
                <td class="pdT15 pdR5">
                    Search text
                </td>
                <td class="pdT20 pdR10">
                    <asp:TextBox ID="txtKeyword" CssClass="inputtext" runat="server"></asp:TextBox>
                </td>  
                <td class="pdT15 pdR10">
                    <asp:DropDownList ID="dropSearchtype" CssClass="select" Width="200px" runat="server">
                        <asp:ListItem Text="Search type" Value="0"></asp:ListItem>
                        <asp:ListItem Text="User Name" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Email" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Fullname" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td class="pdT15 pdR10">
                    <asp:DropDownList ID="dropStatus" CssClass="select" Width="200px" runat="server">
                        <asp:ListItem Text="All Status" Value="0"></asp:ListItem>
                        <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Delete" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td class="pdT10 pdR10">  
                    <asp:LinkButton ID="btnSearch" CssClass="button small" runat="server" onclick="btnSearch_Click" 
                       ><span>Search</span></asp:LinkButton>
                </td>
            </tr>
        </table>
    </div>
    <div class=" clear">
    </div>
    <!-- Table block header [end] -->
    <div class="bcont">
        <!-- table, pagination [start] -->
        <asp:GridView ID="dlBlogCateList" runat="server" CssClass="infotable" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%">
            <Columns>
                <asp:TemplateField HeaderText="STT">
                    <ItemTemplate>
                        <%# numpage() + Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle Width="40px" CssClass="C"/>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="User Name">
                    <ItemTemplate>
                        <asp:Label ID="Label51" CssClass="text002" Text='<%# Eval("USER_NAME") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Full Name">
                    <ItemTemplate>
                        <%# Eval("LAST_NAME")%> <%# Eval("FIRST_NAME")%>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <%--<Columns>
                <asp:TemplateField HeaderText="City">
                    <ItemTemplate>
                        <asp:Label ID="Label57" CssClass="text002" Text='<%# Eval("ADDRESS_CITY") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>--%>
            <Columns>
                <asp:TemplateField HeaderText="Create By">
                    <ItemTemplate>
                        <asp:Label ID="Label60" CssClass="text002" Text='<%# BindUsername(Eval("CREATED_BY")) %>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Create Date">
                    <ItemTemplate>
                        <%# Eval("DATE_ENTERED", "{0:dd-MM-yyyy}") %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="User Modified">
                    <ItemTemplate>
                        <asp:Label ID="Labeluser0" CssClass="text002" Text='<%# BindUsername(Eval("MODIFIED_USER_ID"))%>' runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Điện thoại">
                    <ItemTemplate>
                        <%#Eval("PHONE_HOME") %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Email">
                    <ItemTemplate>
                        <asp:Label ID="Label15" CssClass="text002" Text='<%#Eval("EMAIL1") %> '
                            runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="Label55" CssClass="text002" Text='<%# Eval("STATUS") %>' runat="server"></asp:Label>
                    </ItemTemplate>
                    <ItemStyle Width="60px" CssClass="C"/>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserEntry&action={0}&ID={1}", "View", Eval("ID"))%>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="~/images/ico_detail.png" runat="server" />
                        </asp:HyperLink>
                        <asp:LinkButton ID="btnDelete" PostBackUrl='<%# String.Format("~/RenderModule.aspx?smid=UserManagement&md=UserControl.ascx&muid=UserList&action={0}&ID={1}", "delete", Eval("ID"))%>'
                            OnClientClick="return verify()" runat="server" >
                            <asp:Image ID="Image2" ImageUrl="~/images/ico_delete.png" runat="server" />    
                        </asp:LinkButton>
                    </ItemTemplate>
                    <ItemStyle Width="60px" CssClass="C"/>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <div class="pagination">
            <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="Pager_PageIndexChanged"
                Width="410px" />
        </div>
        <!-- table, pagination [end] -->
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block [end] -->
