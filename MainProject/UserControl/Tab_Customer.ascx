<%@ Control Language="C#" EnableViewState="true" AutoEventWireup="true" CodeBehind="Tab_Customer.ascx.cs"
    Inherits="MainProject.UserControl.Tab_Customer" %>

<div class="tab_page">
    <ul>
        <li><a href='/RenderMain.aspx?muid=CustomerEntry&ID=<%=this.Customer_ID%>'  class='<%=this.Tab == 1?"active":"" %>'>Thông tin</a> </li>
        <%--<li><a href='/RenderMain.aspx?muid=CustomerEntry_NguoiLienLac&ID=<%=this.Customer_ID%>&tab=2' style='display:<%=this.Customer_ID != 0?"":"none"%>' class='<%=this.Tab == 2?"active":"" %>'>Người liên lạc</a></li>--%>
        <li><%--<a href='/RenderMain.aspx?muid=CustomerEntry_NhatKyLamViec&ID=<%=this.Customer_ID%>&tab=3' style='display:<%=this.Customer_ID != 0?"":"none"%>'  class='<%=this.Tab == 3?"active":"" %>'>Nhật ký làm việc</a>--%> </li>
        <li><a href='/RenderMain.aspx?muid=CustomerEntry_NguoiMat&ID=<%=this.Customer_ID%>&tab=4' style='display:<%=this.Customer_ID != 0?"":"none"%>'  class='<%=this.Tab == 4?"active":"" %>'>Người mất</a> </li>
    </ul>
</div>
<div class="clear">
</div>
