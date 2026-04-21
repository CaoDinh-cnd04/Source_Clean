<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="RoleActionList.ascx.cs"
    Inherits="UserManagement.RoleActionList" %>
<script language="JAVASCRIPT" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thông tin này không?";
        //all we have to do is return the return value of the confirm() method
        return confirm(msg);
    }
    function toggleDisplay(sID) {
        var fld = document.getElementById(sID);
        fld.style.display = (fld.style.display == 'none') ? 'inline' : 'none';
        var fldLink = document.getElementById(sID + 'link');
        if (fldLink != null) {
            // 02/28/2008 Paul.  The linked field is the opposite of the main. 
            fldLink.style.display = (fld.style.display == 'none') ? 'inline' : 'none';
        }
    }

    function ShowPopupAddAction() {
        var hdnHospArrRequest = document.getElementById('<%=hdnHospArrRequest.ClientID %>');
        window.open(hdnHospArrRequest.value, "ChooseAddAction", "menubar=no,width=900,height=600,scrollbars=yes");
        return false;
    }

    function ReloadHosp(p_array) {
        var hdnHospArr = document.getElementById('<%=hdnHospArr.ClientID %>');
        hdnHospArr.value = p_array

        var btnRefreshHosp = document.getElementById('<%=btnRefreshHosp.ClientID %>');
        btnRefreshHosp.click();
    }

    function DeleteRowIncludeHosp(rowindex) {
        var hdnDetailRowIncludeHosp = document.getElementById('<%=hdnDetailRowIncludeHosp.ClientID %>');
        hdnDetailRowIncludeHosp.value = rowindex;

        var btnDeleteIncludeHosp = document.getElementById('<%=btnDeleteIncludeHosp.ClientID %>');
        btnDeleteIncludeHosp.click();
        return false;
    } 
</script>
<asp:Button ID="btnDeleteIncludeHosp" runat="server" Text="Button" Style="display: none;"
    OnClick="btnDeleteIncludeHosp_Click" />
<asp:HiddenField ID="hdnDetailRowIncludeHosp" Value="0" runat="server" />
<asp:HiddenField ID="hdnHospArr" Value="0" runat="server" />
<asp:Button ID="btnRefreshHosp" runat="server" Style="display: none;" Text="Button"
    OnClick="btnRefreshHosp_Click" />
<asp:HiddenField ID="hdnHospArrRequest" Value="0" runat="server" />
<div class="selection">
    <table border="0">
        <tr>
            <td class="setup01">
                Role:
            </td>
            <td class="setup02">
                <asp:Label ID="lblRoleName" runat="server" />
            </td>
        </tr>
        <tr>
            <td class="setup01">
                Description:
            </td>
            <td class="setup02">
                <asp:Label ID="lblRoleDescription" runat="server" />
            </td>
        </tr>
    </table>
</div>
<div class="clear">
</div>
<div class="sb-box">
    <!-- Table block header [begin] -->
    <div class="header">
        <h3>
            Role Permission</h3>
        <asp:LinkButton ID="btnSaveRoleAction" CssClass="button small" runat="server" OnClick="btnSaveRoleAction_Click"
            OnClientClick="GetAllPermisString();"><span>Save</span></asp:LinkButton>
        <asp:LinkButton ID="btnSaveAddAction" CssClass="button small" runat="server" OnClientClick='return ShowPopupAddAction();'><span>Add Action</span></asp:LinkButton>
        <asp:HyperLink ID="btnRoleData1" CssClass="button small" runat="server"><span>Role Data</span></asp:HyperLink>
        <script type="text/javascript">
            function GetAllPermisString() {
                var arrObj = document.getElementsByTagName('input')
                var result = '';
                var hdnAll_PermisString;
                for (i = 0; i < arrObj.length; i++) {
                    var itemInput = arrObj[i];
                    if (itemInput.type == 'hidden') {
                        if (itemInput.id.toString().indexOf('hdnPermisString') != -1)
                            result += itemInput.value + '|';

                        if (itemInput.id.toString().indexOf('hdnAll_PermisString') != -1)
                            hdnAll_PermisString = itemInput;
                    }
                }
                result = result.substring(0, result.length - 1);
                hdnAll_PermisString.value = result;
            }

            function ChangePermisValue(drop_item) {

                var valueDrop = drop_item.value;
                var dropID = drop_item.id.toString();
                var cur_index = dropID.substring(dropID.lastIndexOf('_') - 1, dropID.lastIndexOf('_'));
                hdnPermisStringID = dropID.replace('dropPer' + cur_index, 'hdnPermisString');
                var hdnPermisString = document.getElementById(hdnPermisStringID);
                var oldValuePermis = hdnPermisString.value;
                var id_action = oldValuePermis.substring(0, oldValuePermis.indexOf(','));
                var oldValuePermis1 = oldValuePermis.replace(id_action + ',', '');

                var newValuePermis1 = oldValuePermis1.substring(0, parseInt(cur_index) - 1) + valueDrop;
                var newValuePermis2 = oldValuePermis1.substring(parseInt(cur_index), oldValuePermis.length);
                hdnPermisString.value = id_action + ',' + newValuePermis1 + newValuePermis2;
            }

        </script>
    </div>
    <div class=" clear">
    </div>
    <!-- Table block header [end] -->
    <div class="bcont">
        <!-- table, pagination [start] -->
        <asp:HiddenField ID="hdnAll_PermisString" runat="server" />
        <asp:GridView ID="gvRoleAction" runat="server" CssClass="infotable" AutoGenerateColumns="False"
            AlternatingRowStyle-CssClass="bg" Width="100%" DataKeyNames="ID" OnRowDataBound="gvRoleAction_RowDataBound">
            <AlternatingRowStyle CssClass="bg"></AlternatingRowStyle>
            <Columns>
                <asp:TemplateField HeaderText="No.">
                    <ItemTemplate>
                        <%#Container.DisplayIndex+1 %>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="ACTION\COMMAND">
                    <ItemTemplate>
                        <asp:Label ID="lblName" CssClass="text002" Text='<%# Eval("NAME") %>' runat="server"></asp:Label>
                        <asp:HiddenField ID="hdnPermisString" runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Access">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),1) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis1" CssClass="text002" runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),1)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer1' onchange="ChangePermisValue(this);" runat="server">
                                <%--<asp:ListItem Text="ALL" Value="0"></asp:ListItem>--%>
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <HeaderStyle HorizontalAlign="Center" />
                    <ItemStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="View">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),2) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis2" CssClass="text002" Text='<%# BindPermissionName(1)%>'
                                runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),2)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer2' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="List">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),3) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis3" CssClass="text002" Text='<%# BindPermissionName(1)%>'
                                runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),3)%>testlink' style="display: none; width: 100%;">
                            <asp:DropDownList ID='dropPer3' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Edit">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),4) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis4" CssClass="text002" runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),4)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer4' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Detele">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),5) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis5" CssClass="text002" runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),5)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer5' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Import">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),6) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis6" CssClass="text002" runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),6)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer6' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Export">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),7) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis7" CssClass="text002" runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),7)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer7' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Report">
                    <ItemTemplate>
                        <div id='<%# DivID(Eval("ID"),8) %>test' style="display: inline;" ondblclick="toggleDisplay(this.id)">
                            <asp:Label ID="lblPermis8" CssClass="text002" runat="server"></asp:Label>
                        </div>
                        <div id='<%#DivID(Eval("ID"),8)%>testlink' style="display: none;">
                            <asp:DropDownList ID='dropPer8' onchange="ChangePermisValue(this);" runat="server">
                                <asp:ListItem Text="True" Value="1"></asp:ListItem>
                                <asp:ListItem Text="False" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </ItemTemplate>
                    <ControlStyle Width="70px" CssClass="C" />
                    <ItemStyle HorizontalAlign="Center" />
                    <HeaderStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <a href='' onclick='return DeleteRowIncludeHosp("<%# Eval("ID") %>");'>
                            <img alt="" src="images/ico_delete.png" /></a>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <!-- table, pagination [end] -->
        <div class=" clear">
        </div>
    </div>
</div>
<!-- Table block [end] -->
