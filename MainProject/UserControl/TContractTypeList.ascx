<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TContractTypeList.ascx.cs" Inherits="MainProject.UserControl.TContractTypeList" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    }
</script>
<div class="sb-box">
    <div class="header">
        <h3>Danh sách loại dịch vụ
        </h3>

        <a class="button small" id="btnList" href="RenderMain.aspx?muid=TContractTypeEntry&action=addnew"><span>Tạo loại dịch vụ mới</span></a>
    </div>
    <div class="clear">
    </div>

    <div class="bcont">
        <asp:GridView ID="gv_Customer" runat="server" CssClass="infotable Fix_Column" AutoGenerateColumns="false"
            AlternatingRowStyle-CssClass="bg" Width="100%" OnRowCommand="gv_Customer_RowCommand">
            <Columns>
                <asp:TemplateField HeaderText="STT" HeaderStyle-Width="20px">
                    <ItemTemplate>
                        <%# Container.DisplayIndex + 1%>
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="">
                    <HeaderTemplate>
                        <asp:LinkButton ID="lbtncode" CssClass="Link_Header" runat="server">
                                Tên
                        </asp:LinkButton>
                    </HeaderTemplate>
                    <HeaderStyle Width="170px" />
                    <ItemTemplate>
                       <%# Eval("Contract_Type_Name") %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <Columns>
                <asp:TemplateField HeaderText="Action" HeaderStyle-Width="120px">
                    <HeaderTemplate>
                        Action
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:HyperLink ID="btnEdit" CssClass="text002" NavigateUrl='<%# String.Format("/RenderMain.aspx?muid=TContractTypeEntry&ID={0}", Eval("Contract_Type_ID"))  %>'
                            runat="server">
                            <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" />
                        </asp:HyperLink>
                        
                        <asp:LinkButton ID="btnDelete" CommandArgument='<%#Eval("Contract_Type_ID")%>' CommandName="DeleteItem"
                            OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" />
                        </asp:LinkButton>
                        
                        <asp:HiddenField ID="hdf_cusName" Value='<%#Eval("Contract_Type_ID")%>' runat="server" />
                    </ItemTemplate>
                    <ItemStyle CssClass="C" />
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <!-- table, pagination [end] -->
        <div class=" clear">
        </div>
    </div>
</div>
