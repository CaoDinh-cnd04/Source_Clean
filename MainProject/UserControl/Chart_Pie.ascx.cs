using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.DataVisualization.Charting;
using System.Drawing;
using PQT.API;
using System.Data;

namespace MainProject.UserControl
{
    public partial class Chart_Pie : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public void DataBind_Chart()
        {
            //Init Chart
            chartPie.Series.Clear();

            if (this.Chart_Width != null) chartPie.Width = this.Chart_Width;
            if (this.Chart_Height!= null) chartPie.Height = this.Chart_Height;

            Series s0 = new Series("chartPie");
            s0.ChartType = SeriesChartType.Pie;

            chartPie.Legends.Add("Legend Pie");
            Legend itemLegend = chartPie.Legends[0];

            Docking legend_docking = Docking.Right;
            if (this.Legend_Docking == "Bottom")
                legend_docking = Docking.Bottom;
            else if (this.Legend_Docking == "Top")
                legend_docking = Docking.Top;
            else if (this.Legend_Docking == "Left")
                legend_docking = Docking.Left;

            LegendStyle legend_style = LegendStyle.Column;
            if (this.Legend_Style == "Row")
                legend_style = LegendStyle.Row;
            else if (this.Legend_Style == "Table")
                legend_style = LegendStyle.Table;
           

            itemLegend.Docking = legend_docking;
            itemLegend.Alignment = StringAlignment.Center;
            itemLegend.LegendStyle = legend_style;

            s0.Points.Clear();

            //Bind Chart
            decimal total = this.Get_Total();
            int i = 0;
            string labelString = "";
            DataPoint dataPoint = null;
            Color[] arrColor = Utility.InitArrayColor();
            int[] arrName_Map_Color = new int[this.DataSource.Rows.Count];
            foreach (DataRow dr in this.DataSource.Rows)
            {
                arrName_Map_Color[i] = i;
                Color _color = arrColor[i >= arrColor.Length ? 0 : i];
                dataPoint = new DataPoint();

                decimal value = Utilis.TryParseDecimal(dr[this.DataValueField]);
                string text = dr[this.DataTextField].ToString();

                float percent = total != 0 ? (float)(value / total) : 0;
                double share_value = Math.Round(percent, 3) * 100;
                dataPoint.SetValueY(share_value);
                labelString = string.Format("{0} \r\n {1:N0}%", text, share_value);
                dataPoint.Label = share_value + "%";
                dataPoint.Name = text;
                if (this.ShowLabelWithName)
                    dataPoint.Label = labelString;
                if (!this.ShowLabel)
                    dataPoint.Label = "";
                dataPoint.LegendText = text;

                dataPoint.Color = _color;
                s0.Points.Add(dataPoint);
                i++;
            }

            chartPie.Series.Add(s0);
            chartPie.Titles.Add(this.ChartTitle);
            chartPie.Titles[0].Font = new Font("Arial", 15);
            chartPie.Titles[0].ForeColor = Color.DarkBlue;
        }

        public string DataValueField { get; set; }
        public string DataTextField { get; set; }
        public DataTable DataSource { get; set; }

        public bool ShowLabelWithName { get; set; }
        public bool ShowLabel{ get; set; }
        public string ChartTitle { get; set; }
        public Unit Chart_Width { get; set; }
        public Unit Chart_Height { get; set; }
        public string Legend_Docking { get; set; }
        public string Legend_Style{ get; set; }

        private decimal Get_Total()
        {
            decimal total = 0;
            foreach (DataRow dr in this.DataSource.Rows)
            {
                decimal value = Utilis.TryParseDecimal(dr[this.DataValueField]);
                total += value;
            }

            return total;
        }
    }
}