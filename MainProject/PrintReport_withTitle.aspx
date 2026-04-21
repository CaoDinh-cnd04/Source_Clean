<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintReport_withTitle.aspx.cs" ValidateRequest="false"
    Inherits="MainProject.PrintReport_withTitle" EnableViewState="true" %>

<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>
<%@ Import Namespace="MainProject.BLC" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <%--<script type="text/javascript">
        
        var hdn1 = document.getElementById('__VIEWSTATE');
        
        var hdnViewState = document.getElementById('<%=hdnViewState.ClientID %>');
        
        hdn1.value = hdnViewState.value;
        alert(hdn1.value);
    </script>--%>
    <link href="css/print.css" rel="stylesheet" type="text/css"  media="print"/>
    <link href="Styles/Site.css" rel="stylesheet" type="text/css" />
    <link href="Styles/menu-navi.css" rel="stylesheet" type="text/css" />
    <link href="Styles/reset.css" rel="stylesheet" type="text/css" />
    <link href="Styles/main.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href="Styles/css.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="js/dropdown.js"></script>
    <script src="js/common.js" type="text/javascript"></script>
    <script type="text/javascript" src="js/jquery-1.2.6.min.js"></script>

    <script type="text/javascript">
        function reloadPage() {
            window.location.reload()
        }
    </script>

    <style media="print">
        div
        {
            overflow:visible !important;
         }
         body { size: landscape !important}
         
        
            .noprint
            {
                display: none !important;
            }
    </style>
</head>
<%--background-image:none;background-color:White; --%>
<body style="font-size: 11px; position: relative;background:#FFF;">
    <form id="form1" runat="server">
    <div style="float: left; margin: 20px 20px 20px 20px;">
        <input id="PRINT" class="button_Print" style="width: 80px; margin-bottom: 5px;" type="button"
            value="Print" onclick="document.getElementById('PRINT').hidden;window.print();">
        <div id="divTitleData">
        </div>
        <br />
        <div id="divData">
        </div>
    </div>
    <script type="text/javascript">
        var divData_parent = window.opener.document.getElementById('<%=this.ID_Data %>');

        var divTitleData_parent = window.opener.document.getElementById('<%=this.Title_Data %>');
        
        if(divData_parent!=null)
        {
            var divData = document.getElementById('divData');
            divData.innerHTML = divData_parent.innerHTML;
        }

        if (divTitleData_parent != null) {
            var divTitleData = document.getElementById('divTitleData');
            divTitleData.innerHTML = divTitleData_parent.innerHTML;
        }
    </script>
    </form>
</body>
</html>
