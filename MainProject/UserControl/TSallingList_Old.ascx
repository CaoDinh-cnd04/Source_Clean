<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="TSallingList_Old.ascx.cs"
    Inherits="MainProject.UserControl.TSallingList_Old" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<%@ Import Namespace="MainProject.BLC" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<script language="JAVASCRIPT" type="text/javascript">
     function verify() {
        msg = "Do you want to delete this item?";
        return confirm(msg);
    } 

    function SetFilterReportTypeOnload() {
        var hdnReportType = document.getElementById('<%=hdnReportType.ClientID %>');
        SetFilterReportType(parseInt(hdnReportType.value));
    }

     function ToggleSecondPopup()
    {
        <%= txtDateFrom.ClientID %>.ShowPopup();
    }
         function ToggleSecondPopup1()
    {
        <%= txtDateTo.ClientID %>.ShowPopup();
    }

     function CheckValid() {
        var fromDate = document.getElementById('<%= txtDateFrom.ClientID %>').value;
        var toDate = document.getElementById('<%= txtDateTo.ClientID %>').value;

        if(fromDate >= toDate)
        {
            alert('From date cannot great or equal than To date');
            return false;
        }
       return true;
    }

    function SetFilterReportType(p_index) {
        var hdnReportType = document.getElementById('<%=hdnReportType.ClientID %>');
        hdnReportType.value = p_index;

        var arrObj_Sector = document.getElementsByName('tdSector');
        var arrObj_Geo = document.getElementsByName('tdGeo');

        var display_Sector = p_index == 2 ? '' : 'none';
        var display_Geo = p_index == 1 ? '' : 'none';

        for (i = 0; i < arrObj_Sector.length; i++) {
            item = arrObj_Sector[i];
            item.style.display = display_Sector;
        }

        for (j = 0; j < arrObj_Geo.length; j++) {
            item = arrObj_Geo[j];
            item.style.display = display_Geo;
        } 
        
        for(i=0;i<document.getElementsByTagName("input").length;i++){
            if(document.getElementsByTagName("input")[i].type == "checkbox")
            { 
                document.getElementsByTagName("input")[i].setAttribute('onclick', 'checkCheckbox()'); 
            }
        }

        checkCheckbox();
    }

    function loadCheckbox()
    {
        for(i=0;i<document.getElementsByTagName("input").length;i++){
            if(document.getElementsByTagName("input")[i].type == "checkbox")
            { 
                document.getElementsByTagName("input")[i].setAttribute('onclick', 'checkCheckbox()');
                //document.getElementsByTagName("input")[i].checked = true;
            }
        }

        checkCheckbox();
    }

    function CheckOnchange(chkCheckAll)
    { 
        for(i=0;i<document.getElementsByTagName("input").length;i++){
            if(document.getElementsByTagName("input")[i].type == "checkbox")
            { 
                document.getElementsByTagName("input")[i].setAttribute('onclick', 'checkCheckbox()');
                if(chkCheckAll.checked==1)
                {    document.getElementsByTagName("input")[i].checked = true;}
                if(chkCheckAll.checked==0) 
                {   document.getElementsByTagName("input")[i].checked = false;}
            }
        } 

        checkCheckbox();
    }

    function checkCheckbox()
    {
        var hdnReportType = document.getElementById('<%=hdnChk.ClientID %>');
        hdnReportType.value="";
        for(i=0;i<document.getElementsByTagName("input").length;i++){
            if(document.getElementsByTagName("input")[i].type == "checkbox")
            { 
                if(document.getElementsByTagName("input")[i].checked == true &&
                document.getElementsByTagName("input")[i].value !='on')
                {
                    hdnReportType.value +=document.getElementsByTagName("input")[i].value + ";";
                }
            }
        }
    }
</script>
<asp:HiddenField ID="hdnReportType" Value="1" runat="server" />
<asp:HiddenField ID="hdnChk" Value="" runat="server" />
<div class="sb-box">
    <div class="header">
        <h3>
            Selling
        </h3>
        <asp:LinkButton ID="btnExport" CssClass="button small" OnClick="btnExport_Click"
            runat="server">
                        <span>Export</span>
        </asp:LinkButton>
    </div>
    <div class="clear">
    </div>
    <div class="search_box">
        <table border="0" cellspacing="0" cellpadding="0">
            <tr class="trLabelFilter1">
                <td width="150px" class="R">
                    <b>Report by: </b>
                </td>
                <td>
                    <asp:RadioButton ID="rdoReportBy_GEO" Text="Geographic" GroupName="ReportBy" onclick="SetFilterReportType(1);"
                        Checked="true" runat="server" />
                </td>
                <td>
                    <asp:RadioButton ID="rdoReportBy_Sector" Text="Sector" onclick="SetFilterReportType(2);"
                        GroupName="ReportBy" runat="server" />
                </td>
            </tr>
        </table>
        <div class="line1">
        </div>
        <table cellpadding="0" cellspacing="0">
            <tr class="trLabelFilter">
                <td>
                    Distributor
                </td>
                <td name="tdSector">
                    Version
                </td>
                <td>
                    Region
                </td>
                <td name="tdGeo">
                    Area
                </td>
                <td name="tdGeo">
                    Ter
                </td>
                <td name="tdSector">
                    Sector
                </td>
                <td>
                    Product type
                </td>
                <td>
                    Product
                </td>
                <td>
                    From date
                </td>
                <td>
                    To date
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <asp:DropDownList ID="ddlDistributor" CssClass="select" Width="80px" runat="server"
                        AutoPostBack="True">
                        <asp:ListItem Text="ALL" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td name="tdSector">
                    <asp:DropDownList ID="ddlVersion" CssClass="select" Width="80px" runat="server">
                        <asp:ListItem Text="1.0" Value="1"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_Region" CssClass="select" Width="80px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_Region_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td name="tdGeo">
                    <asp:DropDownList ID="dl_area" CssClass="select" Width="80px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_area_SelectedIndexChanged">
                    </asp:DropDownList>
                </td>
                <td name="tdGeo">
                    <asp:DropDownList ID="dl_Ter" CssClass="select" Width="80px" runat="server" AutoPostBack="True"
                        OnSelectedIndexChanged="dl_Ter_SelectedIndexChanged">
                    </asp:DropDownList>
                    <asp:DropDownList ID="dl_subterri" Style="display: none;" CssClass="select" Width="110px"
                        runat="server">
                    </asp:DropDownList>
                </td>
                <td name="tdSector">
                    <asp:DropDownList ID="dl_sector" CssClass="select" Width="80px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_product_type" CssClass="select" Width="110px" AutoPostBack="True"
                        runat="server" OnSelectedIndexChanged="dl_product_type_SelectedIndexChanged">
                        <asp:ListItem Value="-1">All Type</asp:ListItem>
                        <asp:ListItem Value="1">Promote</asp:ListItem>
                        <asp:ListItem Value="0">Non Promote</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:DropDownList ID="dl_product" CssClass="select" Width="80px" runat="server">
                    </asp:DropDownList>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtDateFrom" CssClass="datePicker" Width="90px" AllowEmpty="false"
                        MinDate="1911-01-01" runat="server" MaxDate="2099-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ToggleSecondPopup()" DateFormat="dd/MM/yyyy"
                            Width="170px">
                        </DateInput>
                        <PopupButton Visible="False"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
                <td>
                    <radCln:RadDatePicker ID="txtDateTo" CssClass="datePicker" Width="90px" AllowEmpty="false"
                        MinDate="1911-01-01" runat="server" MaxDate="2099-12-16">
                        <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ToggleSecondPopup1()" DateFormat="dd/MM/yyyy"
                            Width="170px">
                        </DateInput>
                        <PopupButton Visible="False"></PopupButton>
                    </radCln:RadDatePicker>
                </td>
            </tr>
        </table>
        <table border="0" cellspacing="0" cellpadding="0" style="display: none;">
            <tr class="trLabelFilter1">
                <td width="150px" class="R">
                    <b>Choose Column Show</b>
                </td>
                <td>
                    <input id="chkCheckAll" name="chkCheckAll" runat="server" type="checkbox" value=""
                        onchange="CheckOnchange(ctl00$MainContent$ctl00$chkCheckAll);" />
                    Check All
                </td>
            </tr>
        </table>
        <table border="0" cellspacing="0" cellpadding="0" style="display: none;">
            <tr class="trCheckBox">
                <td>
                    <input id="Checkbox24" type="checkbox" runat="server" value="" disabled="disabled"
                        checked="checked" />
                    Customer
                </td>
                <td>
                    <input id="Checkbox10" type="checkbox" runat="server" value="Customer_Type" checked="checked" />
                    Customer_Type
                </td>
                <td>
                    <input id="Checkbox22" type="checkbox" runat="server" value="Brick" checked="checked" />
                    Brick_Name
                </td>
                <td>
                    <input id="Checkbox15" type="checkbox" runat="server" value="Old_Brick_ID" />
                    Brick_ID
                </td>
                <td>
                    <input id="Checkbox20" type="checkbox" runat="server" value="Local_Group_Name" />
                    Local_Group
                </td>
            </tr>
        </table>
        <table border="0" cellspacing="0" cellpadding="0" style="display: none;">
            <tr class="trCheckBox">
                <td>
                    <input id="Checkbox5" type="checkbox" disabled="disabled" runat="server" value=""
                        checked="checked" />
                    Product
                </td>
                <td>
                    <input id="Checkbox7" type="checkbox" runat="server" value="Quantity" checked="checked" />
                    Quantity
                </td>
                <td>
                    <input id="Checkbox11" type="checkbox" runat="server" value="Price" checked="checked" />
                    Price
                    <input id="Checkbox4" type="checkbox" style="display: none;" runat="server" value="Total_Value = Price * Quantity"
                        checked="checked" />
                </td>
                <td>
                    <input id="Checkbox8" type="checkbox" runat="server" value="CIF_Price" />
                    CIF_Price
                </td>
                <td>
                    <input id="Checkbox9" type="checkbox" runat="server" value="SD_Price" />
                    SD_Price
                </td>
                <td>
                    <input id="Checkbox14" type="checkbox" runat="server" value="Lot" />
                    Lot
                </td>
                <td>
                    <input id="Checkbox13" type="checkbox" runat="server" value="Sample" />
                    Sample
                </td>
            </tr>
        </table>
        <table border="0" cellspacing="0" cellpadding="0" style="display: none;">
            <tr class="trCheckBox">
                <td>
                    <input id="Checkbox21" type="checkbox" runat="server" value="Region" checked="checked" />
                    Region
                </td>
                <td>
                    <input id="Checkbox1" type="checkbox" runat="server" value="Area" checked="checked" />
                    Area
                </td>
                <td>
                    <input id="Checkbox2" type="checkbox" runat="server" value="Dist" checked="checked" />
                    Dist
                </td>
                <td>
                    <input id="Checkbox3" type="checkbox" runat="server" value="Ward" />
                    Ward
                </td>
            </tr>
        </table>
        <table border="0" cellspacing="0" cellpadding="0" style="display: none;">
            <tr class="trCheckBox">
                <td>
                    <input id="Checkbox17" type="checkbox" runat="server" value="Invoice_Number" />
                    Invoice_Number
                </td>
                <td>
                    <input id="Checkbox18" disabled="disabled" type="checkbox" runat="server" value=""
                        checked="checked" />
                    Invoice_Date
                </td>
                <td>
                    <input id="Checkbox19" type="checkbox" runat="server" value="Date_Enter" />
                    Date_Enter
                </td>
                <td>
                    <input id="Checkbox16" type="checkbox" runat="server" value="Reason_Return = Reson_Return" />
                    Reason_Return
                </td>
                <td>
                    <input id="Checkbox6" type="checkbox" runat="server" value="Distributor" />
                    Distributor
                </td>
                <td>
                    <input id="Checkbox12" type="checkbox" runat="server" value="Contact_No" />
                    Contract_No
                </td>
            </tr>
        </table>
        <div class="line1">
        </div>
        <table cellpadding="0" cellspacing="0">
            <tr class="trLabelFilter1">
                <td>
                    Search Type
                </td>
                <td>
                    Search Text
                </td>
                <td>
                    Page size
                </td>
                <td>
                </td>
            </tr>
            <tr class="trLabelFilter1">
                <td>
                    <asp:DropDownList ID="ddlSearchType" runat="server" CssClass="select" Width="100%">
                        <asp:ListItem Text="Customer Name" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Zuellig Code" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Kim Đô Code" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:TextBox ID="txtSearchText" CssClass="inputtext" Width="200px" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:DropDownList ID="ddlPageSize" runat="server" CssClass="select" Width="80px">
                        <asp:ListItem Text="20" Value="20"></asp:ListItem>
                        <asp:ListItem Text="40" Value="40"></asp:ListItem>
                        <asp:ListItem Text="60" Value="60"></asp:ListItem>
                        <asp:ListItem Text="80" Value="80"></asp:ListItem>
                        <asp:ListItem Text="100" Value="100"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td colspan="4" class="pdT10">
                    <asp:LinkButton ID="btnSearch" CssClass="button small" OnClick="btnSearch_Click"
                        OnClientClick="return CheckValid();" runat="server">
                        <span>View report</span>
                    </asp:LinkButton>
                </td>
            </tr>
        </table>
    </div>
    <div class="bcont">
        <div style="overflow: auto;">
           <asp:GridView ID="grid" runat="server" CellSpacing="0" CellPadding="0" Width="100%"
                CssClass="infotable" AlternatingRowStyle-CssClass="bg" AutoGenerateColumns="true"
                OnRowDataBound="grid_RowDataBound" OnRowCommand="grid_RowCommand">

            </asp:GridView>
            <div class="pagination">
                <table border="0" cellspacing="0" cellpadding="0" width="100%">
                    <tr>
                        <td>
                            <pqt:PQTPager ID="PQTPager1" runat="server" OnPageIndexChanged="Pager_PageIndexChanged"
                                Width="410px" />
                        </td>
                        <td>
                            <b>Total result: </b>
                            <asp:Label ID="lblTotal" runat="server" Font-Bold="true" Text=""></asp:Label>
                        </td>
                    </tr>
                </table>
            </div>
            <!-- table, pagination [end] -->
            <div class=" clear">
            </div>
        </div>
    </div>
</div>
