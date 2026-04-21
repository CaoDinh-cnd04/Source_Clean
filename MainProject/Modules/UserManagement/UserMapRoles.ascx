<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="UserMapRoles.ascx.cs"
    Inherits="UserManagement.UserMapRoles" %>
<div class="sb-box">
    <div class="header">
        <h3>
            Users In Roles
        </h3>
    </div>
    <div class=" clear">
    </div>
    <div class="bcont">
        <table width="100%">
            <tr>
                <td style="height: 200px; min-width: 400px">
                    <div class="header">
                        <h3>
                            List User In Selected Role
                        </h3>
                    </div>
                    <div class="search_box" align="center">
                        <table cellpadding="0" cellspacing="0">
                            <tr class="trLabelFilter1" height="35px">
                                <td>
                                    Role:
                                    <asp:DropDownList Width="300px" CssClass="select" ID="dl_roles" runat="server" AutoPostBack="true"
                                        DataTextField="NAME" DataValueField="ID" OnSelectedIndexChanged="dl_roles_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </td>
                            </tr>
                        </table>
                    </div>
                    <asp:ListBox CssClass="pdL10" Height="100%" Width="100%" SelectionMode="Multiple"
                        ID="LB_roles" runat="server"></asp:ListBox>
                </td>
                <td align="center" style="padding-top:130px;">
                    <asp:LinkButton ID="btn_left" CssClass="button" runat="server" OnClick="btn_left_Click">
                        <span><<</span>
                    </asp:LinkButton>
                    <br />
                    <br />
                    <asp:LinkButton ID="btn_right" CssClass="button" runat="server" OnClick="btn_right_Click">
                        <span>>></span>
                    </asp:LinkButton>
                </td>
                <td style="height: 200px; min-width: 400px" class="R">
                    <div class="header">
                        <h3>
                            List User
                        </h3>
                    </div>
                    <div class="search_box" align="center">
                        <table cellpadding="0" cellspacing="0">
                            <tr class="trLabelFilter1" height="35px">
                                <td>
                                    <asp:TextBox Width="150px" CssClass="inputtext" ID="txt_search" runat="server"></asp:TextBox>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnSearch" CssClass="button small" runat="server" OnClick="btnSearch_Click">
                        <span>Search</span>
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </table>
                    </div>
                    <asp:ListBox CssClass="pdL10" Height="100%" Width="100%" SelectionMode="Multiple"
                        ID="LB_users" runat="server"></asp:ListBox>
                </td>
            </tr>
        </table>
    </div>
</div>
