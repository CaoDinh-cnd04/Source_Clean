<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Chart_Pie.ascx.cs" Inherits="MainProject.UserControl.Chart_Pie" %>
<asp:Chart ID="chartPie" runat="server" Height="500px" Width="500px">
    <ChartAreas>
        <asp:ChartArea Name="ChartArea1" BorderColor="Transparent" BorderDashStyle="Solid"
            BackSecondaryColor="Transparent" BackColor="Transparent" ShadowColor="Transparent"
            BackGradientStyle="TopBottom">
            <AxisY2 IsLabelAutoFit="False">
                <MajorGrid LineColor="Transparent"></MajorGrid>
            </AxisY2>
            <AxisX2 IsLabelAutoFit="False">
            </AxisX2>
            <Area3DStyle Rotation="10" Perspective="10" Inclination="15" IsRightAngleAxes="False"
                WallWidth="0" IsClustered="False"></Area3DStyle>
            <AxisY LineColor="Black" IsLabelAutoFit="False" IsMarginVisible="false">
                <LabelStyle Font="Trebuchet MS, 8.25pt, style=Bold"></LabelStyle>
                <MajorGrid LineColor="64, 165, 191, 228"></MajorGrid>
            </AxisY>
            <AxisX LineColor="Black" IsLabelAutoFit="False">
                <LabelStyle Font="Trebuchet MS, 8.25pt, style=Bold"></LabelStyle>
                <MajorGrid LineColor="64, 165, 191, 228"></MajorGrid>
            </AxisX>
            <Position Height="80" Width="100" X="0" Y="10" />
        </asp:ChartArea>
    </ChartAreas>
</asp:Chart>
