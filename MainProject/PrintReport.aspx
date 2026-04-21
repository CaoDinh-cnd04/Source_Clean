<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintReport.aspx.cs" ValidateRequest="false"
    Inherits="MainProject.PrintReport" EnableViewState="true" %>

<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>
<%@ Import Namespace="MainProject.BLC" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Styles/Site.css" rel="stylesheet" type="text/css" />
    <link href="Styles/menu-navi.css" rel="stylesheet" type="text/css" />
    <link href="Styles/reset.css" rel="stylesheet" type="text/css" />
    <link href="Styles/main.css" rel="stylesheet" type="text/css" />
    <link href="css/style.css" rel="stylesheet" type="text/css" />
    <link href="Styles/css.css" rel="stylesheet" type="text/css" />
    <link href="css/print.css" rel="stylesheet" type="text/css" media="print" />
    <script type="text/javascript" src="js/dropdown.js"></script>
    <script src="js/common.js" type="text/javascript"></script>
    <script type="text/javascript" src="js/jquery-1.2.6.min.js"></script>
    <script type="text/javascript">
        function reloadPage() {
            //window.location.reload()
        }
    </script>
    <style type="text/css">
        div
        {
            overflow: visible !important;
        }
        .noprint
        {
            display: none !important;
        }
    </style>
    <style type="text/css" media="print">
        BODY
        {
            size: 8.5in 11in landscape;
        }
    </style>
</head>
<%--background-image:none;background-color:White; window.print();--%>
<body style="background: #FFF;">
    <form id="formPrint" runat="server">
    <input id="PRINT" class="button_Print" style="width: 80px; margin-bottom: 5px;" type="button"
        value="Print" onclick="window.print();">
    <div class="main">
        <div id="logo" style='padding-bottom: 20px;display:none;'>
            <img src="images/logo.png" alt='XVNET.VN' />
        </div>
        <div id="divData">
        </div>
        <div style='padding-top: 30px; clear:both;display:none;'>
            <table width="100%" >
                <tr>
                    <td>
                        PMS System
                    </td>
                    <td style='text-align: right;'>
                        @Copyright 2016
                    </td>
                </tr>
            </table>
        </div>
    </div>
    <script type="text/javascript">
        $(document).ready(function () {
            var divData_parent = window.opener.document.getElementById('<%=this.ID_Data %>');
            //var divData_parent = window.opener.$('#<%=this.ID_Data %>');
            if (divData_parent != null) {
                $('#divData').html($(divData_parent).html());
            }
            //window.print();
            //window.close();
        });
    </script>
    </form>
</body>
</html>
