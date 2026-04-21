<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="RenderPopup.aspx.cs"
    Inherits="MainProject.RenderPopup" ValidateRequest="false" %>
    <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
   <%-- <link href="Styles/Site.css" rel="stylesheet" type="text/css" />
    <link href="Styles/menu-navi.css" rel="stylesheet" type="text/css" />
    <link href="Styles/reset.css" rel="stylesheet" type="text/css" />
    <link href="Styles/main.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href="Styles/css.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="js/dropdown.js"></script>
    <script src="js/common.js" type="text/javascript"></script>
    <script type="text/javascript" src="js/jquery-1.2.6.min.js"></script>--%>
    <link href="Styles/Site.css" rel="stylesheet" type="text/css" />
    <link href="Styles/menu-navi.css" rel="stylesheet" type="text/css" />
    <link href="Styles/reset.css" rel="stylesheet" type="text/css" />
    <link href="Styles/main.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href="Styles/css.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="js/dropdown.js"></script>
    <script src="js/common.js" type="text/javascript"></script>
    <script type="text/javascript" src="js/jquery-1.2.6.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <ajaxToolkit:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
        </ajaxToolkit:ToolkitScriptManager>
        
        <asp:Panel ID="Panel_Modules" runat="server">
        </asp:Panel>
    </div>
    </form>
</body>
</html>
