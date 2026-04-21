<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Report_YTD_Local_Sales.ascx.cs"
    Inherits="MainProject.Report_YTD_Local_Sales" %>
<%@ Register Assembly="PQT.Controls" Namespace="PQT.Controls" TagPrefix="pqt" %>
<div class="sb-box">
    <div class="header">
        <h3>
            YTD Local Sales
        </h3>
        <asp:LinkButton ID="btnExport" CssClass="button_export" OnClientClick="return ExporttoExcel_withTitle('tblData', 'div_title','YTD_Local_Sales');"
            runat="server">
                        <span>Export</span>
        </asp:LinkButton>
        <asp:LinkButton runat="server" OnClientClick="return PrintPreview_withTitle('tblData', 'div_title');"
            CssClass="button_Print" ID="LinkButton1">
                    <span>Print</span>
        </asp:LinkButton>
    </div>
    <div class=" clear">
    </div>
    <div id="div_title">
        <div class="C pd5">
            <h3>
                <b>LOCAL SALES - PRODUCT & CHANNEL</b>
                <div class="red pdT5">
                    <b>YTD
                        <asp:Literal ID="ltr_date" runat="server"></asp:Literal>
                        - SHARE BY PRODUCTS</b>
                </div>
            </h3>
        </div>
    </div>
    <div id="tblData" class="bcont">
        <table border="0" id="tblInfo" cellspacing="0" cellpadding="0" class="infotable">
            <asp:Repeater ID="rpt_channel" runat="server" OnItemDataBound="rpt_channel_ItemDataBound">
                <ItemTemplate>
                    <tr>
                        <th rowspan="2">
                            PRODUCT
                        </th>
                        <th colspan="3" class='bg_cust_type_<%#Eval("CustomerTypeName") %>'>
                            <%#Eval("CustomerTypeName") %>
                        </th>
                        <asp:Repeater ID="rpt_region_h1" runat="server">
                            <ItemTemplate>
                                <th colspan="3">
                                    <%#Eval("RegionName") %>
                                </th>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tr>
                    <tr>
                        <th class='bg_cust_type_<%#Eval("CustomerTypeName") %>'>
                            USD
                        </th>
                        <th class='bg_cust_type_<%#Eval("CustomerTypeName") %>'>
                            % Share
                        </th>
                        <th class='bg_cust_type_<%#Eval("CustomerTypeName") %>'>
                            Gr %
                        </th>
                        <asp:Repeater ID="rpt_region_h2" runat="server">
                            <ItemTemplate>
                                <th>
                                    USD
                                </th>
                                <th class="red">
                                    % Share
                                </th>
                                <th>
                                    Gr %
                                </th>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tr>
                    <asp:Repeater ID="rpt_product_group" runat="server" OnItemDataBound="rpt_product_group_ItemDataBound">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <%# Eval("ProductGroupName")%>
                                </td>
                                <td class='bg_cust_type_<%#this.Current_Cust_Type_Name %>'>
                                    <%# Get_USD(Eval("ProductGroupID"), this.Current_Cust_Type_ID, 0).ToString("N0")%>
                                </td>
                                <td class='bg_cust_type_<%#this.Current_Cust_Type_Name %>'>
                                    <%# Get_Share(Eval("ProductGroupID"), this.Current_Cust_Type_ID, 0).ToString("N1")%>
                                    %
                                </td>
                                <td class='bg_cust_type_<%#this.Current_Cust_Type_Name %>'>
                                    <%# Get_Growth(Eval("ProductGroupID"), this.Current_Cust_Type_ID, 0).ToString("N1")%>
                                    %
                                </td>
                                <asp:Repeater ID="rpt_region" runat="server">
                                    <ItemTemplate>
                                        <td>
                                            <%# Get_USD(this.Current_Product_Group_ID, "1,8,13", Eval("RegionID")).ToString("N0")%>
                                        </td>
                                        <td class="red">
                                            <%# Get_Share(this.Current_Product_Group_ID, "1,8,13", Eval("RegionID")).ToString("N1")%>
                                            %
                                        </td>
                                        <td>
                                            <%# Get_Growth(this.Current_Product_Group_ID, "1,8,13", Eval("RegionID")).ToString("N1")%>
                                            %
                                        </td>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <tr>
                        <td colspan="19">
                            &nbsp;
                        </td>
                    </tr>
                </ItemTemplate>
            </asp:Repeater>
        </table>
    </div>
</div>
<!-- Table block 'end' -->
