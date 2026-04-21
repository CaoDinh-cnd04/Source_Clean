<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Chart_Column.ascx.cs" Inherits="MainProject.UserControl.Chart_Column" %>
<asp:Chart ID="chart" runat="server" Height="400px" Width="500px">
    <ChartAreas>
        <asp:ChartArea Name="ChartArea1" BorderColor="Transparent" BorderDashStyle="Solid"
            BackSecondaryColor="Transparent" BackColor="Transparent" ShadowColor="Transparent"
            BackGradientStyle="TopBottom">
            <AxisY2 IsLabelAutoFit="False">
                <MajorGrid LineColor="Transparent"></MajorGrid>
            </AxisY2>
            <AxisX2 IsLabelAutoFit="False">
            </AxisX2>
            <AxisY LineColor="Black" IsLabelAutoFit="False" IsMarginVisible="false">
                <LabelStyle Font="Trebuchet MS, 8pt"></LabelStyle>
                <MajorGrid LineColor="64, 165, 191, 228"></MajorGrid>
            </AxisY>
            <AxisX LineColor="Black" IsLabelAutoFit="False">
                <LabelStyle Font="Trebuchet MS, 8pt"></LabelStyle>
                <MajorGrid LineColor="64, 165, 191, 228"></MajorGrid>
            </AxisX>
            <Position Height="70" Width="95" X="4" Y="25" />
        </asp:ChartArea>
    </ChartAreas>
</asp:Chart>
