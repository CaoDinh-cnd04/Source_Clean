<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="MainProject.ChangePassword" %>
<%@ Register src="UserControl/ChangePassword.ascx" tagname="ChangePassword" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <uc1:ChangePassword ID="ChangePassword2" runat="server" />
&nbsp;
</asp:Content>
