<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="AddAction.ascx.cs" Inherits="UserManagement.AddAction" %>
<script language="javascript" type="text/javascript">
    function CheckAll(chkCheckAll) {
        var arrObj = document.getElementsByName("chkChoose");
        var hdnArrHosp = document.getElementById('<%=hdnArrHosp.ClientID %>');
        var result = '';
        var count = 0;
        for (i = 0; i < arrObj.length; i++) {

            //if (hdnArrHosp.value.indexOf(('v' + arrObj[i].id + 'v')) < 0)
            arrObj[i].checked = chkCheckAll.checked;

            if (arrObj[i].checked) {
                result += arrObj[i].id + ';';
                count++;
            }
        }
        var lbltotal = document.getElementById('<%=lbltotalcus.ClientID %>');
        var hdnCusIDs = document.getElementById('<%=hdnCusIDs.ClientID %>');
        hdnCusIDs.value = result;
        lbltotal.innerHTML = count;
    }

    function AddValue() {
        var arrCheck = document.getElementsByName('chkChoose');
        var result = '';
        var count = 0;
        for (i = 0; i < arrCheck.length; i++) {
            var item = arrCheck[i];
            if (item.checked) {
                result += item.id + ';';
                count++;
            }
        }
        var lbltotal = document.getElementById('<%=lbltotalcus.ClientID %>');
        var hdnCusIDs = document.getElementById('<%=hdnCusIDs.ClientID %>');
        hdnCusIDs.value = result;
        lbltotal.innerHTML = count;
    }

    function CheckValid() {
        var hdnCusIDs = document.getElementById('<%=hdnCusIDs.ClientID %>');

        //alert(hdnCusIDs.value);

//        if (hdnCusIDs.value == '') {
//            alert('Select Action');
//            return false;
//        }
        return true;
    }
</script>
<asp:HiddenField ID="hdnArrHosp" Value='' runat="server" />
<asp:HiddenField ID="hdnCusIDs" Value='' runat="server" />
<div class="sb-box">
    <!-- Table block header [begin] -->
    <div class="header">
        <h3>
            Role Permission</h3>
        <asp:LinkButton ID="btnChooseCustomer" runat="server" CssClass="button small" OnClientClick="return CheckValid();"
            OnClick="btnChooseCustomer_Click"><span>Choose Action and Go Back</span></asp:LinkButton>
    </div>
    <div class=" clear">
    </div>
    <!-- Table block header [end] -->
    <div class="bcont">
        <asp:Label ID="lbltotalcus" runat="server" Text="0"></asp:Label>
        <div>
            <asp:GridView ID="gvRoleAction" runat="server" CssClass="infotable" AutoGenerateColumns="False"
                AlternatingRowStyle-CssClass="bg" Width="100%" DataKeyNames="ID">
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
                    <asp:TemplateField HeaderText="Choose Include Hosp" ItemStyle-CssClass="C">
                        <HeaderTemplate>
                            <input id="ckhAll" type="checkbox" onclick="CheckAll(this);" />
                        </HeaderTemplate>
                        <ItemTemplate>
                            <input id='<%#Eval("ID") %>' name="chkChoose" onclick="AddValue(this.id);" type='checkbox<%# BindCheckHosp(Eval("ID")) %>' />
                        </ItemTemplate>
                        <ItemStyle Wrap="True" Width="40px" CssClass="C"></ItemStyle>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
        <!-- table, pagination [end] -->
        <div class=" clear">
        </div>
    </div>
</div>
