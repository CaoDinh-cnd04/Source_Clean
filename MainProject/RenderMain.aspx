<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RenderMain.aspx.cs" Inherits="MainProject.RenderMain" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div id="divMsg" runat="Server" visible="false" class="C" style="height: 200px; padding-top: 200px;">
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" Text="Label"></asp:Label>
    </div>
    <asp:Panel ID="Panel_Modules" runat="server">
    </asp:Panel>
    <script type="text/javascript">

        function ShowPopupCalendar(p_id) {
            var new_id = p_id.toString().replace('_TextBox', '');
            new_id = new_id.replace('_dateInput', '_popupButton');
            var popupBtn = document.getElementById(new_id);
            if (popupBtn != null)
                popupBtn.click()
        }

    </script>

</asp:Content>
