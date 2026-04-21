<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CustomerEntry_With_Param_Old.ascx.cs"
    Inherits="MainProject.UserControl.CustomerEntry_With_Param_Old" %>
<%@ Register Assembly="RadCalendar.Net2" Namespace="Telerik.WebControls" TagPrefix="radCln" %>
<script type="text/javascript">
         function ToggleSecondPopup() 
         {
             <%var obj = fv_customer.FindControl("txtDateFrom");
             if(obj!=null)%>
                <%=obj.ClientID %>.ShowPopup();
         }

         function ShowPopupCustomer() {
            var url = "/Renderpopup.aspx?muid=Tender_ChooseCustomer";
            window.open(url, "_blank", "menubar=no,width=900,height=700,scrollbars=yes");
            return false;
        }

        function ShowPopupBrick() {
            var url = "/Renderpopup.aspx?muid=SelectBrickPopup";
            window.open(url, "_blank", "menubar=no,width=900,height=700,scrollbars=yes");
            return false;
        }

          function ReloadCustomer(p_cusID) {
            var hdnCusID = document.getElementById('<%=hdnCusID.ClientID %>');
            hdnCusID.value = p_cusID;
            var btnRefreshCus = document.getElementById('<%=fv_customer.FindControl("btnRefreshCus")!=null? fv_customer.FindControl("btnRefreshCus").ClientID : "null_ID" %>');
            btnRefreshCus.click();
        }

        function ReloadBrick(p_BrickID) {
            var hdnBrickID = document.getElementById('<%=hdnBrickID.ClientID %>');
            hdnBrickID.value = p_BrickID;
            var btnSelectBrick_Reload = document.getElementById('<%=fv_customer.FindControl("btnSelectBrick_Reload")!=null? fv_customer.FindControl("btnSelectBrick_Reload").ClientID : "null_ID" %>');
            btnSelectBrick_Reload.click();
        }

      
</script>
<script language="javascript" type="text/javascript">
    function verify() {
        msg = "Bạn chắc chắn muốn xóa thay đỗi trạng thái của người này ?";
        return confirm(msg);
    }

    function CheckNameExisting() {
        var hdnMessage = document.getElementById('<%=hdnMessage.ClientID %>');
        var hdnExsting = document.getElementById('<%=hdnExsting.ClientID %>');
        var btnInsertAgain = document.getElementById('<%=fv_customer.FindControl("btnInsertButton").ClientID%>'); //document.getElementById('MainContent_ctl00_fv_customer_InsertCancelButton');
        msg = hdnMessage.value + "\n\ndo you want to continue?";
        if (1 == hdnExsting.value) {
            if (confirm(msg)) {
                btnInsertAgain.click();
            }
        }
        else {
            btnInsertAgain.click();
        }
    }

    function verifyNameExisting() {
        return confirm(msg);
    } 
</script>
<asp:HiddenField ID="hdnMessage" Value="" runat="server" />
<asp:HiddenField ID="hdnExsting" Value="0" runat="server" />
<asp:HiddenField ID="hdnBrickID" Value="0" runat="server" />
<asp:HiddenField ID="hdnCusID" Value="0" runat="server" />
<asp:Button ID="btnInsertAgain" runat="server" Text="Button" Style="display: none;"
    OnClick="btnInsertAgain_Click" />
<div class="sb-box">
    <div class="header">
        <h3>
            Create Customer
        </h3>
    </div>
    <div class="clear">
    </div>
    <div class="bcont">
        <div class="selection">
            <asp:FormView ID="fv_customer" runat="server" DataSourceID="ODS_Customer" OnItemDeleted="fv_customer_ItemDeleted"
                OnItemInserted="fv_customer_ItemInserted" DataKeyNames="CustomerID" OnDataBound="fv_customer_DataBound">
                <InsertItemTemplate>
                    <table>
                        <tr>
                            <td class="setup01">
                                Customer Name:
                            </td>
                            <td class="setup02">
                                <asp:TextBox ID="CustomerNameTextBox" CssClass="inputtext" runat="server" Text='<%# Bind("CustomerName") %>'
                                    MaxLength="250" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="CustomerNameTextBox"
                                    SetFocusOnError="true" Display="None" ValidationGroup="REGISTER" runat="server"
                                    ErrorMessage='Please enter Customer Name field'></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Customer Type Name:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_custometType" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Customer Channel:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="ddlCusChannel" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01 pdB10 pdT10">
                                Parent Name:
                            </td>
                            <td class="setup02 pdB10 pdT10">
                                <asp:Label ID="lblCustomerName" runat="server" /> &nbsp;
                                <asp:LinkButton runat="server" CssClass="button small" ID="btnSelectCus" OnClientClick='return ShowPopupCustomer();'><span>Select Parent</span></asp:LinkButton>
                                <asp:Button ID="btnRefreshCus" runat="server" Style="display: none;" Text="Button"
                                    OnClick="btnRefreshCus_Click" />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01 pdB10 pdT10">
                                Brick Name:
                            </td>
                            <td class="setup02 pdB10 pdT10">
                                <%--<asp:DropDownList CssClass="select" ID="dl_insert_brickname" runat="server">
                                </asp:DropDownList>--%>
                                <asp:Label ID="lb_BrickInsert" runat="server" /> &nbsp;
                                <asp:LinkButton runat="server" CssClass="button small" ID="btnSelectBrick" OnClientClick='return ShowPopupBrick();'><span>Select Brick</span></asp:LinkButton>
                                <asp:Button ID="btnSelectBrick_Reload" runat="server" Style="display: none;" Text="Button"
                                    OnClick="btnSelectBrick_Reload_Click" />
                            </td>
                        </tr>
                        <asp:Repeater ID="rptDistributor_insert" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="setup01">
                                        Code
                                        <%#Eval("DistributorName")%>:
                                    </td>
                                    <td class="setup02">
                                        <asp:HiddenField ID="hdnDisID_insert" Value='<%#Eval("DistributorID") %>' runat="server" />
                                        <asp:TextBox CssClass="inputtext" ID="txtCus_Dis_Code_insert" runat="server" MaxLength="50" />
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                        <tr>
                            <td class="setup01">
                                Code Servier:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" AutoPostBack="true" Width="100px" ID="ddlCode" runat="server" OnSelectedIndexChanged="ddlCodechanged">
                                </asp:DropDownList>
                                -
                                <asp:TextBox CssClass="inputtext" style="margin-top:12px" ID="txtNumberCode" Enabled="false" Width="200px" ReadOnly="true" runat="server" MaxLength="40" />
                                <%--<asp:TextBox CssClass="inputtext" ID="txtNumberCode" Text='<%#GetNumberCode(Eval("Code_Servier")) %>' ReadOnly="true" runat="server" MaxLength="40" />--%>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Region:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_region" runat="server" DataSourceID="ODS_Insert_Region"
                                    DataTextField="RegionName" DataValueField="RegionID" AutoPostBack="true" OnSelectedIndexChanged="dl_insert_region_SelectedIndexChanged">
                                </asp:DropDownList>
                                <asp:ObjectDataSource ID="ODS_Insert_Region" runat="server" SelectMethod="AllParentRegionWithALL"
                                    TypeName="MainProject.BLC.MainProject_BLC_TRegion"></asp:ObjectDataSource>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Area:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_area" runat="server" OnSelectedIndexChanged="dl_insert_area_SelectedIndexChanged"
                                    AutoPostBack="true">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Territory :
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_ter" runat="server" OnSelectedIndexChanged="dl_insert_ter_SelectedIndexChanged"
                                    AutoPostBack="true">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Sub Territory :
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_subter" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Local Group Name:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_localgroupname" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Discount Level:
                            </td>
                            <td class="setup02">
                                <asp:DropDownList CssClass="select" ID="dl_insert_Discountname" runat="server">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Tel:
                            </td>
                            <td class="setup02">
                                <asp:TextBox MaxLength="50" CssClass="inputtext" ID="PHONE_HOMETextBox" runat="server"
                                    Text='<%# Bind("Tel") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Fax:
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" MaxLength="50" ID="TextBox1" runat="server" Text='<%# Bind("Fax") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Contact Name:
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" MaxLength="150" ID="txtContactName" runat="server"
                                    Text='<%# Bind("ContactName") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Address:
                            </td>
                            <td class="setup02">
                                <asp:TextBox CssClass="inputtext" MaxLength="350" ID="AddressTextBox" runat="server"
                                    Text='<%# Bind("Address") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td class="setup01">
                                Begin Date:
                            </td>
                            <td class="setup02">
                                <radCln:RadDatePicker ID="txtDateFrom" CssClass="inputtext" AllowEmpty="false" MinDate="2010-06-12"
                                    runat="server" MaxDate="2099-12-16" SelectedDate='<%#DateTime.Now%>'>
                                    <DateInput DisplayPromptChar="_" PromptChar=" " onclick="ToggleSecondPopup()" DateFormat="dd/MM/yyyy"
                                        Width="200px">
                                    </DateInput>
                                    <PopupButton Visible="False"></PopupButton>
                                </radCln:RadDatePicker>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:LinkButton ID="btnVerify" runat="server" CssClass="button" OnClick="btnVerify_Click"
                                    CausesValidation="True" ValidationGroup="REGISTER"><span>Insert</span></asp:LinkButton>
                                <asp:Button ID="btnInsertButton" runat="server" CausesValidation="True" CommandName="Insert"
                                    Style="display: none;"></asp:Button>&nbsp;&nbsp;
                                  
                                   <asp:LinkButton ID="btnCancel" runat="server" CssClass="button" OnClick="btnCancel_Click">
                                        <span>Close</span>
                                    </asp:LinkButton>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="pdT10 C">
                                <asp:ValidationSummary ShowSummary="false" ShowMessageBox="true" ValidationGroup="REGISTER"
                                    ID="ValidationSummary1" runat="server" />
                            </td>
                        </tr>
                    </table>
                </InsertItemTemplate>
            </asp:FormView>
            <asp:ObjectDataSource ID="ODS_Customer" runat="server" DeleteMethod="Delete" InsertMethod="Create"
                SelectMethod="GetTCustomer_byId" TypeName="MainProject.BLC.MainProject_BLC_TCustomer"
                UpdateMethod="Update" OnInserting="ODS_Customer_Inserting" OnUpdating="ODS_Customer_Updating"
                OnInserted="ODS_Customer_Inserted" OnUpdated="ODS_Customer_Updated">
                <InsertParameters>
                    <asp:Parameter Name="CustomerName" Type="String" />
                    <asp:Parameter Name="ParentID" Type="Int32" />
                    <asp:Parameter Name="CustomerTypeID" Type="Int32" />
                    <asp:Parameter Name="SectorID" Type="Int32" />
                    <asp:Parameter Name="BrickID" Type="Int32" />
                    <asp:Parameter Name="Tel" Type="String" />
                    <asp:Parameter Name="Fax" Type="String" />
                    <asp:Parameter Name="ContactName" Type="String" />
                    <asp:Parameter Name="Address" Type="String" />
                    <asp:Parameter Name="RegionID" Type="Int32" />
                    <asp:Parameter Name="AreaID" Type="Int32" />
                    <asp:Parameter Name="TerID" Type="Int32" />
                    <asp:Parameter Name="SubTerID" Type="Int32" />
                    <asp:Parameter Name="DiscountLevel" Type="Int32" />
                    <asp:Parameter Name="LocalGroupID" Type="Int32" />
                    <asp:Parameter Name="BeginDate" Type="DateTime" />
                    <asp:Parameter Name="EndDate" Type="DateTime" />
                    <asp:Parameter Name="CustOfAgent" Type="Int32" />
                </InsertParameters>
            </asp:ObjectDataSource>
        </div>
    </div>
</div>
<script type="text/javascript">
    function GetValue() {
        var arrSpan = window.opener.document.getElementsByTagName('span');
        for (var x in arrSpan) {
            if (arrSpan[x].id != null) {
                var idSpan = arrSpan[x].id.toString();
                if (idSpan.indexOf('lblCustomerName') != -1)
                    SetValueDefaultForTextBox('CustomerNameTextBox', arrSpan[x].innerHTML);
                else if (idSpan.indexOf('lblAddress1') != -1)
                    SetValueDefaultForTextBox('AddressTextBox', arrSpan[x].innerHTML);
                else if (idSpan.indexOf('lblContactName') != -1)
                    SetValueDefaultForTextBox('txtContactName', arrSpan[x].innerHTML);
                else if (idSpan.indexOf('lblCustomerCode') != -1)
                    SetValueDefaultForTextBox('txtCus_Dis_Code_insert', arrSpan[x].innerHTML);
                else if (idSpan.indexOf('lblArea') != -1)
                    SetValueDefaultForCombobox('dl_insert_area', arrSpan[x].innerHTML);
                else if (idSpan.indexOf('lblTerritory') != -1)
                    SetValueDefaultForCombobox('dl_insert_ter', arrSpan[x].innerHTML);
            }


        }
        return false;
    }
    

    function SetValueDefaultForTextBox(p_controlID, p_value) {
        var arrObj = document.getElementsByTagName('input');
        for (var y in arrObj) {
            if (arrObj[y].id != null) {
                if (arrObj[y].id.toString().indexOf(p_controlID) != -1) {
                    arrObj[y].value = p_value;
                }
            }
        }

    }

    function SetValueDefaultForCombobox(p_controlID, p_value) {
        var arrObj = document.getElementsByTagName('select');
        for (var y in arrObj) {
            if (arrObj[y].id != null) {
                if (arrObj[y].id.toString().indexOf(p_controlID) != -1) {
                    for (i in arrObj[y].options) {
                        if (arrObj[y].options[i].innerHTML.indexOf(p_value) != -1) {
                            arrObj[y].selectedIndex = i;
                            break;
                        }
                    }
                }
            }
        }

    }

</script>
