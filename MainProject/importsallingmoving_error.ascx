<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="ImportSallingMoving_Error.ascx.cs"   Inherits="MainProject.UserControl.ImportSallingMoving_Error" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    } 

 function ToggleSecondPopup()
  {        
        <%= txtDateFrom.ClientID%>.ShowPopup();
  }

  function ToggleToPopup()
  {        
        <%= txtDateTo.ClientID%>.ShowPopup();
  }

    function ShowPopupSalling(rowIndex, p_CusID, p_InvoiceDate) 
    {
        var rowTable = document.getElementById("MainContent_ctl00_gridTenderDetail").rows[rowIndex + 1] ;  
        if(rowTable != null)
        {
            rowTable.bgColor = "#f6f317";        
            window.open("/Renderpopup.aspx?muid=TSallingList_Choose&rowindex=" + rowIndex.toString() + "&CustomerCode=" + p_CusID.toString() + "&InvoiceDate=" + p_InvoiceDate.toString(), "ReloadSalling", "menubar=no,width=1100,height=700,scrollbars=yes");
        }      
        return false;
    }

    function ReloadSalling( p_cusID, p_customerName, p_productID, p_productName, p_Quantity, p_InvoiceDate, p_indexRow, p_SallingID ) 
    {       

        idCommon = 'MainContent_ctl00_gridTenderDetail_';
        lblCustomerCode = document.getElementById(idCommon + 'lblCustomerCode_'+ p_indexRow.toString());
        lblCustomerName = document.getElementById(idCommon + 'lblCustomerName_'+ p_indexRow.toString());
        lblProductID = document.getElementById(idCommon + 'lblProductID_'+ p_indexRow.toString());
        lblProductName = document.getElementById(idCommon + 'lblProductName_'+ p_indexRow.toString());
        lblQuantity = document.getElementById(idCommon + 'lblQuantity_'+ p_indexRow.toString());
        lblInvoiceDate = document.getElementById(idCommon + 'lblInvoiceDate_'+ p_indexRow.toString());    
        hdSallingID = document.getElementById('MainContent_ctl00_hdSallingID');    

        lblCustomerCode.innerHTML = p_cusID;
        lblCustomerName.innerHTML = p_customerName;
        lblProductID.innerHTML = p_productID;
        lblProductName.innerHTML = p_productName;
        lblQuantity.innerHTML = p_Quantity;
        lblInvoiceDate.innerHTML = p_InvoiceDate;
        hdSallingID.value = p_SallingID;       
    }   

</script>
<asp:HiddenField ID="hdSallingID" Value="" runat="server" />
<asp:HiddenField ID="hdCustomerCode" Value="" runat="server" />
<asp:HiddenField ID="hdProductID" Value="" runat="server" />
<asp:HiddenField ID="hdQuantity" Value="" runat="server" />
<asp:HiddenField ID="hdInvoiceDate" Value="" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>
            Sales Moving Error List</h3>      

    </div>
    <div class=" clear">
    </div>
    <div class="search_box" >
        <table class="style1" width="100%">
            <tr class="trLabelFilter">
                <td width="200px">Product</td>
                <td width="10px">&nbsp;</td>
                <td width="150px">Search By</td>
                <td width="10px">&nbsp;</td>
                <td width="200px">Search Text</td>
                 <td width="10px">&nbsp;</td>
                <td width="100px">From Date</td>
                <td width="10px">&nbsp;</td>
                <td width="100px">To Date</td>
                <td colspan="2"></td>
            </tr>
            <tr class="trLabelFilter">                
                <td style="text-align: left; width: 200px; ">
                     <asp:DropDownList ID="dl_ProductList" CssClass="select" AppendDataBoundItems="true" Width="200px" runat="server">
                        <asp:ListItem Text='All' Value="0" Selected="True" ></asp:ListItem>                        
                    </asp:DropDownList>
                </td>
                <td width="10px">&nbsp;</td>
                <td style="text-align: left; width: 150px; ">
                     <asp:DropDownList ID="dl_SearchType" CssClass="select" Width="150px" runat="server">
                        <asp:ListItem Text='All' Value="0" Selected="True" ></asp:ListItem>
                        <asp:ListItem Text='Customer Name' Value="1" ></asp:ListItem>
                        <asp:ListItem Text='Customer Code' Value="2"  ></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td width="10px">&nbsp;</td>                
                <td style="text-align: left; width: 200px; ">
                    <asp:TextBox ID="txtKeyword" CssClass="inputtext" Width="200px" runat="server"></asp:TextBox>
                </td>                 
                <td width="10px">&nbsp;</td>                
                <td width="100px" >
                    <radCln:RadDatePicker ID="txtDateFrom" MinDate="1999-01-01" CssClass="datePicker"
                        Width="120px" runat="server" MaxDate="2099-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ToggleSecondPopup()" DateFormat="dd/MM/yyyy"
                            Width="190px">
                        </DateInput>
                        <PopupButton Visible="False"></PopupButton>
                    </radCln:RadDatePicker>
                </td>     
                <td width="10px">&nbsp;</td>
                <td width="100px" >
                    <radCln:RadDatePicker ID="txtDateTo" MinDate="1999-01-01" CssClass="datePicker"
                        Width="120px" runat="server" MaxDate="2099-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ToggleToPopup()" DateFormat="dd/MM/yyyy"
                            Width="190px">
                        </DateInput>
                        <PopupButton Visible="False"></PopupButton>
                    </radCln:RadDatePicker>
                </td>                             
                <td width="40px" style="padding-bottom:15px;">
                    <asp:LinkButton ID="btnImport" runat="server" CssClass="button small" OnClick="btnSearch_Click"><span>Search</span></asp:LinkButton>
                    <%--<asp:LinkButton ID="btnUpdate" runat="server" CssClass="button small" OnClick="btnUpdate_Click"><span>Save</span></asp:LinkButton>--%>
                </td>
                <td></td>
            </tr>
        </table>
    </div>
    <div class=" clear">
    </div>
    <div style="padding-left:20px;">
     <p>
        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
    </p>
    </div>
    <div class="bcont">
        <div class="bcont">
            <div>
                <asp:Label ID="lblProcessBar" runat="server" Text=""></asp:Label>
            </div>
            <asp:GridView ID="gridTenderDetail" runat="server" Width="100%" 
                AutoGenerateColumns="False" PagerStyle-HorizontalAlign="Center"
                CssClass="infotable" AlternatingRowStyle-CssClass="bg" 
                onpageindexchanged="gridTenderDetail_PageIndexChanged" 
                onsorted="gridTenderDetail_Sorted" 
                onpageindexchanging="gridTenderDetail_PageIndexChanging" 
                onsorting="gridTenderDetail_Sorting" 
                onrowcommand="gridTenderDetail_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="No" ShowHeader="true">
                        <ItemTemplate>
                            <asp:Label ID="lblNo" runat="server" Text='<%# RowIndex(Container.DisplayIndex + 1) %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Customer ID">
                        <ItemTemplate>
                            <asp:Label ID="lblCustomerCode" runat="server" Text='<%# Eval("CustomerCode") %>'></asp:Label>                            
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Customer Name">
                        <ItemTemplate>
                            <asp:Label ID="lblCustomerName" runat="server" Text='<%# Eval("CustomerName") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Product ID">
                        <ItemTemplate>
                            <asp:Label ID="lblProductID" runat="server" CssClass="inputgrid" Text='<%#Eval("ProductID") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Product Name">
                        <ItemTemplate>
                            <asp:Label ID="lblProductName" runat="server" CssClass="inputgrid" Text='<%#Eval("ProductName") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Quantity">
                        <ItemTemplate>
                            <asp:Label ID="lblQuantity" runat="server" CssClass="inputgrid" Text='<%#Eval("Quantity", "{0:N0}") %>'></asp:Label>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Right" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Invoice Date">
                        <ItemTemplate>
                            <asp:Label ID="lblInvoiceDate" runat="server" CssClass="inputgrid" Text='<%#Eval("InvoiceDate","{0:dd/MM/yyyy}") %>'></asp:Label>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Update Date">
                        <ItemTemplate>
                            <asp:Label ID="lblUpdateDate" runat="server" CssClass="inputgrid" Text='<%#Eval("ImportDate","{0:dd/MM/yyyy}") %>'></asp:Label>
                        </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                            <a onclick='return ShowPopupSalling( <%# String.Format("{0},\"{1}\",\"{2}\"", Container.DisplayIndex ,Eval("CustomerCode"), Eval("InvoiceDate","{0:MM/dd/yyyy}")) %> );' > <asp:Image ID="Image1" ImageUrl="/images/ico_detail.png" runat="server" /> </a>
                            <asp:LinkButton ID="btnDelete" CommandName="Deleted" CommandArgument='<%# Eval("SalesMovingErrorID") %>' OnClientClick="return verify()" runat="server">
                            <asp:Image ID="Image2" ImageUrl="/images/ico_delete.png" runat="server" />
                          </asp:LinkButton>
                            <asp:LinkButton ID="btnImport" CommandName="Move" CommandArgument='<%# String.Format("{0},{1},{2},{3},{4},{5}", Eval("SalesMovingErrorID"), Eval("ImportDate","{0:MM/dd/yyyy}") , Eval("CustomerCode"), Eval("ProductID"), Eval("Quantity"), Eval("InvoiceDate")) %>' runat="server">
                            <span>Move</span>
                        </asp:LinkButton>
                          
                        <%--<asp:LinkButton ID="btnImport" PostBackUrl='<%# String.Format("/RenderMain.aspx?muid=ImportSallingMoving_Error&action={0}&ID={1}&InvoiceDate={2}&UpdateDate={3}", "move", Eval("SalesMovingErrorID"), hdInvoiceDate.Value, )%>'
                            runat="server">
                            <span>Move</span>
                        </asp:LinkButton>--%>
                    </ItemTemplate>
                    <ItemStyle Width="80px" CssClass="C" />
                </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
     <div class="pagination">
            <table border="0" cellspacing="0" cellpadding="0" width="100%">
                <tr>
                    <td>
                        <pqt:PQTPager ID="PQTPager1" runat="server" Width="410px" OnPageIndexChanged="PQTPager1_PageIndexChanged" />
                    </td>
                    <td>
                        <b>Total result: </b>
                        <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Text=""></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
        
    <div class=" clear">
    </div>
   
    <%--<div>
    <link type="text/css" href="/css/ui-lightness/jquery-ui-1.8.12.custom.css" rel="stylesheet" />
    <script type="text/javascript" src="/js/jquery-1.5.1.min.js"></script>
    <script type="text/javascript" src="/js/jquery-ui-1.8.12.custom.min.js"></script>
    <div id="progressbar">
    </div>
    <div id="result">
    </div>
    <br />
    <input id="btnGetData" type="button" value="button" />
    <script>

        function SetValueProcessBar(p_value) {
            $(function () {
                $("#progressbar").progressbar({
                    value: p_value
                });
            });
        }

        SetValueProcessBar(0);

        $("#btnGetData").click(function () {
            var intervalID = setInterval(updateProgress, 250);
            $.ajax({
                type: "POST",
                url: "RenderMain.aspx?muid=ImportDailySales/GetText",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: true,
                success: function (msg) {
                    $("#progressbar").progressbar("value", 100);
                    clearInterval(intervalID);
                }
            });
            return false;
        });
        function updateProgress() {
            var value = $("#progressbar").progressbar("option", "value");
            if (value < 100) {
                $("#progressbar").progressbar("value", value + 1);
            }
        }

    </script>
</div>--%>
