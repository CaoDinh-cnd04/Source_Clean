<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="RenderModule.aspx.cs" Inherits="MainProject.RenderModule" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div id="divMsg" runat="Server" visible="false" class="C" style="height: 200px; padding-top: 200px;">
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red" Text="Label"></asp:Label>
    </div>
    <asp:Panel ID="Panel_Modules" runat="server">
    </asp:Panel>
    <script type="text/javascript">
        var arrObjInput = document.getElementsByTagName('img');
        for (i = 0; i < arrObjInput.length; i++) {
            _objInput = arrObjInput[i];
            if (_objInput.id.toString().indexOf('_popupImage') > 0)
                _objInput.style.display = 'none';
        }
    </script>
</asp:Content>
