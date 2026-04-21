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
    public partial class Chart_Column : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public void DataBind_Chart()
        {
            decimal min_abs = decimal.MaxValue;
            decimal tmp_value_abs = 0;
            decimal min = decimal.MaxValue;
            decimal max = 0;
            decimal tmp_value = 0;

            //Init Chart
            chart.Series.Clear();

            if (this.Chart_Width != null) chart.Width = this.Chart_Width;
            if (this.Chart_Height!= null) chart.Height = this.Chart_Height;

            Series s0 = new Series("chart");
            s0.ChartType = SeriesChartType.Column;
            s0.Points.Clear();

            s0.YValueType = ChartValueType.String;

            //Bind Chart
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

                string text_name = dr[this.DataTextField].ToString();
                double value= (double)Convert.ToDecimal(dr[this.DataValueField]);
                //value = Math.Round(value, 0);

                string label_format = string.IsNullOrEmpty(this.Label_Format) ? "N0" : this.Label_Format;

                dataPoint.SetValueY(Math.Round(value, 2));
                dataPoint.Label = value.ToString(label_format); //dataPoint.YValues[0].ToString("N2");
                labelString = string.Format("{0} \r\n {1:N0}", text_name, dataPoint.YValues[0]);
                chart.ChartAreas[0].AxisX.CustomLabels.Add(i + 0.5, i + 1.5, text_name);

                dataPoint.Name = text_name;
                if (this.ShowLabelWithName)
                    dataPoint.Label = labelString;
                if (!this.ShowLabel)
                    dataPoint.Label = "";

                dataPoint.Color = _color;
                dataPoint.BackGradientStyle = GradientStyle.LeftRight;
                dataPoint.BackSecondaryColor = Utility.Get_Near_Color(_color);
                s0.Points.Add(dataPoint);

                tmp_value_abs = Math.Abs((decimal)(value));
                tmp_value = (decimal)(value);

                if (min_abs > tmp_value_abs)
                    min_abs = tmp_value_abs;
                if (min > tmp_value)
                    min = tmp_value;
                if (max < tmp_value)
                    max = tmp_value;

                i++;
            }

            chart.Series.Add(s0);
            chart.Titles.Add(this.ChartTitle);
            chart.Titles[0].Font = new Font("Arial", 15);
            chart.Titles[0].ForeColor = Color.DarkBlue;

            string intervalUplift = BindAxisLabelChart(chart, chart.ChartAreas[0].AxisY, (double)min_abs, min, max, 30, true, "{0}");
            chart.Titles.Add(intervalUplift);
            chart.Titles[1].Docking = this.Legend_Docking;
            chart.Series[0]["PixelPointWidth"] = "15";
        }

        private string BindAxisLabelChart(Chart p_chart, Axis p_Axis, double min_abs, decimal min, decimal max, int p_Angle, bool p_bind_Zero_Label, string format_label)
        {
            double interval = GetInterval(min_abs);
            double interval_name_value = 0;
            string interval_name = GetInterval_ForName(min_abs, out interval_name_value);

            decimal space_max = min < 0 ? max - min : max;
            double space_Value = (double)(space_max / 10);

            int tmp = (int)Math.Round((space_Value / interval), 0);
            tmp = tmp == 0 ? 1 : tmp;
            space_Value = tmp * interval;

            while (space_Value > (double)(max - min) && (max - min) != 0)
            {
                space_Value = space_Value / 2;
            }

            if (space_Value == 0.0)
                space_Value = tmp * interval;

            space_Value = GetInterval(space_Value) * 10;


            p_Axis.Interval = space_Value;

            double current_value = 0;
            double max_y = (double)max;
            if (min < 0)
            {
                int a = (int)(min / (decimal)space_Value);
                a = a - 2;
                current_value = a * space_Value;
            }

            max_y = ((int)(max_y / space_Value) + 1) * space_Value;

            p_Axis.Minimum = current_value > 0 ? 0 : current_value;
            p_Axis.Maximum = max_y;

            if (p_Angle != 0)
                p_Axis.LabelStyle.Angle = p_Angle;

            p_Axis.LabelStyle.Interval = space_Value;
            p_Axis.LineWidth = 2;

            CustomLabel cusLabel = null;
            if (!string.IsNullOrEmpty(interval_name) || p_Angle == 0)
            {
                while (current_value <= max_y)
                {
                    if ((p_bind_Zero_Label && current_value == 0) || current_value != 0)
                    {
                        string labelYAxis = string.Format(format_label, (double)(current_value / interval_name_value));
                        cusLabel = new CustomLabel();
                        cusLabel.FromPosition = current_value + (interval * -0.5);
                        cusLabel.ToPosition = current_value + (interval * 2.5);
                        cusLabel.Text = labelYAxis;
                        p_Axis.CustomLabels.Add(cusLabel);
                    }
                    current_value += space_Value;
                }

            }

            return interval_name;
        }


        protected double GetInterval(double min)
        {
            int i = 0;
            while (min > 10)
            {
                min = min / 10;
                i++;
            }
            string strResult = "1";
            for (int j = 1; j <= i; j++)
            {
                strResult += "0";
            }
            return Convert.ToDouble(strResult);
        }

        protected string GetInterval_ForName(double min, out double interval_name)
        {
            if (min > 1000000000)
            {
                interval_name = 1000000000;
                return "tỉ";
            }
            else if (min > 1000000)
            {
                interval_name = 1000000;
                return "triệu";
            }
            else if (min > 1000)
            {
                interval_name = 1000;
                return "nghìn";
            }
            else
            {
                interval_name = 1;
                return "";
            }
        }



        public string DataValueField { get; set; }
        public string DataTextField { get; set; }
        public DataTable DataSource { get; set; }

        public bool ShowLabelWithName { get; set; }
        public bool ShowLabel{ get; set; }
        public string ChartTitle { get; set; }
        public Unit Chart_Width { get; set; }
        public Unit Chart_Height { get; set; }
        public Docking Legend_Docking { get; set; }
        public string Legend_Style { get; set; }
        public string Label_Format { get; set; }

    }
}