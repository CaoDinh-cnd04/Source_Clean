using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.IO;
using System.Web.UI.HtmlControls;
using System.Xml;
using System.Collections;
using System.Data;
using MainProject.BLC;
using MainProject.DAC;
//using Microsoft.Office.Core;
//using PowerPoint = Microsoft.Office.Interop.PowerPoint;
//using Graph = Microsoft.Office.Interop.Graph;
//using System.Runtime.InteropServices;
//using System.Reflection;
//using Microsoft.Office.Interop.Excel;

namespace MainProject
{
    public partial class ExportExcel_withImage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Form.Count > 0)
            {
                string reportName = Request.Form.Get(1);

                divData.InnerHtml = Request.Form.Get(0);

                string strFilenameImage = Request.Form.Get(2);

                Image img = new Image();
                img.ImageUrl = strFilenameImage;
                DataTable tbl = new DataTable();
                tbl.Columns.Add("IMG", typeof(Image));
                DataRow newrow = tbl.NewRow();
                newrow["IMG"] = img;
                tbl.Rows.Add(newrow);

                DataSet ds = new DataSet();

                var dsResult = (new ConnectSQL()).connect("select * from tresult");

                ds.Tables.Add(tbl);
                ds.Tables.Add(dsResult.Tables[0].Copy());
                ExcelHelper.ToExcel(ds, "test.xls", Page.Response);

            }

        }



        void exportexcel(string divHTML, string strImageformat, DataTable dt)
        {
            Context.Response.ClearContent();
            Context.Response.ClearHeaders();
            Context.Response.Buffer = true;
            EnableViewState = true;

            try
            {
                Context.Response.ContentType = "application/vnd.ms-excel";
                Context.Response.ContentEncoding = System.Text.Encoding.Default;
                Context.Response.AppendHeader("Content-Disposition", "attachment;filename=abc.xls");
                Context.Response.Write(convertoexel(divHTML, strImageformat, dt));
            }
            catch (Exception ex)
            {
                Context.Response.Write(ex.Message.ToString());
            }
            finally
            {
                Context.Response.Flush();
                Context.Response.Close();
                Context.Response.End();
            }
        }

        string convertoexel(string divHTML, string strImageformat, DataTable dt)
        {
            StringBuilder sb = new StringBuilder();

            //
            // Define the title color
            //
            string titleColor = "Navy";

            //
            // Going to define the excel styles
            //
            sb.Append("<html xmlns:o=\"urn:schemas-microsoft-com:office:office\" \n\r");
            sb.Append("xmlns:x=\"urn:schemas-microsoft-com:office:excel\" \n\r");
            sb.Append("xmlns=\"http://www.w3.org/TR/REC-html40\"> \n\r");
            sb.Append("<head> \n\r");
            sb.Append("<meta http-equiv=Content-Type content=\"text/html; charset=unicode\"> \n\r");
            sb.Append("<meta name=ProgId content=Excel.Sheet>");
            sb.Append("<meta name=Generator content=\"Microsoft Excel 11\"> \n\r");
            sb.Append("<link rel=File-List href=\"gopro_files/filelist.xml\"> \n\r");
            sb.Append("<link rel=Edit-Time-Data href=\"gopro_files/editdata.mso\"> \n\r");
            sb.Append("<link rel=OLE-Object-Data href=\"gopro_files/oledata.mso\"> \n\r");
            sb.Append("<style> \n\r");
            sb.Append("<!--table \n\r");
            sb.Append("{mso-displayed-decimal-separator:\"\\,\"; \n\r");
            sb.Append("	mso-displayed-thousand-separator:\" \";} \n\r");
            sb.Append("@page \n\r");
            sb.Append(" {margin:1.0in .75in 1.0in .75in; \n\r");
            sb.Append("	mso-header-margin:.5in; \n\r");
            sb.Append("	mso-footer-margin:.5in;} \n\r");
            sb.Append("tr \n\r");
            sb.Append("	{mso-height-source:auto;} \n\r");
            sb.Append(" col \n\r");
            sb.Append("	{mso-width-source:auto;} \n\r");
            sb.Append(" br \n\r");
            sb.Append(" {mso-data-placement:same-cell;} \n\r");
            sb.Append(".style0 \n\r");
            sb.Append("	{mso-number-format:General; \n\r");
            sb.Append("	text-align:general; \n\r");
            sb.Append(" vertical-align:bottom; \n\r");
            sb.Append("	white-space:nowrap; \n\r");
            sb.Append("	mso-rotate:0; \n\r");
            sb.Append(" mso-background-source:auto; \n\r");
            sb.Append(" mso-pattern:auto; \n\r");
            sb.Append("	color:windowtext; \n\r");
            sb.Append("	font-size:10.0pt; \n\r");
            sb.Append("	font-weight:400; \n\r");
            sb.Append("	font-style:normal; \n\r");
            sb.Append("	text-decoration:none; \n\r");
            sb.Append(" font-family:Arial; \n\r");
            sb.Append(" mso-generic-font-family:auto; \n\r");
            sb.Append(" mso-font-charset:204; \n\r");
            sb.Append("	border:none; \n\r");
            sb.Append(" mso-protection:locked visible; \n\r");
            sb.Append("	mso-style-name:Normal; \n\r");
            sb.Append("	mso-style-id:0;} \n\r");
            sb.Append("	td \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	padding-top:1px; \n\r");
            sb.Append("	padding-right:1px; \n\r");
            sb.Append("	padding-left:1px; \n\r");
            sb.Append("	mso-ignore:padding; \n\r");
            sb.Append("	color:windowtext; \n\r");
            sb.Append("	font-size:10.0pt; \n\r");
            sb.Append("	font-weight:400; \n\r");
            sb.Append("	font-style:normal; \n\r");
            sb.Append("	text-decoration:none; \n\r");
            sb.Append("	font-family:Arial; \n\r");
            sb.Append("	mso-generic-font-family:auto; \n\r");
            sb.Append("	mso-font-charset:204; \n\r");
            sb.Append("	mso-number-format:General; \n\r");
            sb.Append("	text-align:general; \n\r");
            sb.Append("	vertical-align:bottom; \n\r");
            sb.Append(" border:none; \n\r");
            sb.Append("	mso-background-source:auto; \n\r");
            sb.Append("	mso-pattern:auto; \n\r");
            sb.Append("	mso-protection:locked visible; \n\r");
            sb.Append("	white-space:nowrap; \n\r");
            sb.Append("	mso-rotate:0;} \n\r");
            sb.Append(".xl24 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	color:white; \n\r");
            sb.Append("	font-weight:700; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	text-align:center; \n\r");
            sb.Append("	vertical-align:middle; \n\r");
            sb.Append("	border:.5pt solid windowtext; \n\r");
            sb.Append("	background:" + titleColor + "; \n\r");
            sb.Append("	mso-pattern:auto none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl25 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	color:white; \n\r");
            sb.Append("	font-weight:700; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	text-align:center; \n\r");
            sb.Append("	vertical-align:middle; \n\r");
            sb.Append("	border-top:.5pt solid windowtext; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	background:blue; \n\r");
            sb.Append("	mso-pattern:auto none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl26 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:.5pt solid windowtext; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl27 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl28 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif;");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	mso-number-format:\"\\#\\,\\#\\#0\\.00\\\\ \\0022ëâ\\0022\"; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl29 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	mso-number-format:Standard; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append(" border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl30 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	mso-number-format:\"\\#\\,\\#\\#0\"; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl31 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	mso-number-format:\"dd\\\\\\.m\\\\\\.yyyy\\\\ \\0022y\\.\\0022\\;\\@\"; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append(".xl32 \n\r");
            sb.Append("	{mso-style-parent:style0; \n\r");
            sb.Append("	font-family:\"Arial\", sans-serif; \n\r");
            sb.Append("	mso-font-charset:0; \n\r");
            sb.Append("	mso-number-format:\"\\[$-409\\]h\\:mm\\\\ AM\\/PM\\;\\@\"; \n\r");
            sb.Append("	border-top:none; \n\r");
            sb.Append("	border-right:.5pt solid windowtext; \n\r");
            sb.Append("	border-bottom:.5pt solid windowtext; \n\r");
            sb.Append("	border-left:none; \n\r");
            sb.Append("	white-space:normal;} \n\r");
            sb.Append("--> \n\r");
            sb.Append("</style> \n\r");
            sb.Append("<!--[if gte mso 9]><xml> \n\r");
            sb.Append(" <x:ExcelWorkbook> \n\r");
            sb.Append(" <x:ExcelWorksheets> \n\r");

            sb.Append("  <x:ExcelWorksheet> \n\r");
            sb.Append("   <x:Name>Image</x:Name> \n\r");
            sb.Append("    <x:WorksheetOptions> \n\r");
            sb.Append("     <x:Print> \n\r");
            sb.Append("      <x:ValidPrinterInfo/> \n\r");
            sb.Append("      <x:PaperSizeIndex>9</x:PaperSizeIndex> \n\r");
            sb.Append("      <x:HorizontalResolution>600</x:HorizontalResolution> \n\r");
            sb.Append("      <x:VerticalResolution>600</x:VerticalResolution> \n\r");
            sb.Append("     </x:Print> \n\r");
            sb.Append("     <x:Selected/> \n\r");
            sb.Append("     <x:DoNotDisplayGridlines/> \n\r");
            sb.Append("     <x:Panes> \n\r");
            sb.Append("      <x:Pane> \n\r");
            sb.Append("       <x:Number>3</x:Number> \n\r");
            sb.Append("       <x:ActiveRow>17</x:ActiveRow> \n\r");
            sb.Append("       <x:ActiveCol>2</x:ActiveCol> \n\r");
            sb.Append("      </x:Pane> \n\r");
            sb.Append("     </x:Panes> \n\r");
            sb.Append("     <x:ProtectContents>False</x:ProtectContents> \n\r");
            sb.Append("     <x:ProtectObjects>False</x:ProtectObjects> \n\r");
            sb.Append("     <x:ProtectScenarios>False</x:ProtectScenarios> \n\r");
            sb.Append("    </x:WorksheetOptions> \n\r");
            sb.Append("   </x:ExcelWorksheet> \n\r");

            #region

            //sb.Append("  <x:ExcelWorksheet> \n\r"); 
            //sb.Append("   <x:Name>Image</x:Name> \n\r");
            //sb.Append("    <x:WorksheetOptions> \n\r");
            //sb.Append("<Table>");
            //string[] columnTypes = new string[dt.Columns.Count];

            //for (int i = 0; i < dt.Columns.Count; i++)
            //{
            //    string colType = dt.Columns[i].DataType.ToString().ToLower();

            //    if (colType.Contains("datetime"))
            //    {
            //        columnTypes[i] = "DateTime";
            //        sb.Append("<Column ss:StyleID='sDate'/>");

            //    }
            //    else if (colType.Contains("string"))
            //    {
            //        columnTypes[i] = "String";
            //        sb.Append("<Column ss:StyleID='sText'/>");

            //    }
            //    else
            //    {
            //        sb.Append("<Column />");

            //        if (colType.Contains("boolean"))
            //        {
            //            columnTypes[i] = "Boolean";
            //        }
            //        else
            //        {
            //            //default is some kind of number.
            //            columnTypes[i] = "Number";
            //        }

            //    }
            //}
            ////column headers
            //sb.Append("<Row>");
            //foreach (DataColumn col in dt.Columns)
            //{
            //    sb.Append("<Cell ss:StyleID='sText'><Data ss:Type='String'>");
            //    sb.Append(col.ColumnName);
            //    sb.Append("</Data></Cell>");
            //}
            //sb.Append("</Row>");
            ////data
            //bool missedNullColumn = false;
            //foreach (DataRow row in dt.Rows)
            //{
            //    sb.Append("<Row>");
            //    for (int i = 0; i < dt.Columns.Count; i++)
            //    {
            //        if (!row.IsNull(i))
            //        {
            //            if (missedNullColumn)
            //            {
            //                int displayIndex = i + 1;
            //                sb.Append("<Cell ss:Index='" + displayIndex.ToString() +
            //                           "'><Data ss:Type='" +
            //                           columnTypes[i] + "'>");
            //                missedNullColumn = false;
            //            }
            //            else
            //            {
            //                sb.Append("<Cell><Data ss:Type='" +
            //                           columnTypes[i] + "'>");
            //            }

            //            switch (columnTypes[i])
            //            {
            //                case "DateTime":
            //                    sb.Append(((DateTime)row[i]).ToString("s"));
            //                    break;
            //                case "Boolean":
            //                    sb.Append(((bool)row[i]) ? "1" : "0");
            //                    break;
            //                case "String":
            //                    sb.Append(row[i].ToString());
            //                    break;
            //                default:
            //                    sb.Append(row[i].ToString());
            //                    break;
            //            }

            //            sb.Append("</Data></Cell>");
            //        }
            //        else
            //        {
            //            missedNullColumn = true;
            //        }
            //    }
            //    sb.Append("</Row>");
            //}
            //sb.Append("</Table>");
            //sb.Append("     <x:ProtectContents>False</x:ProtectContents> \n\r");
            //sb.Append("     <x:ProtectObjects>False</x:ProtectObjects> \n\r");
            //sb.Append("     <x:ProtectScenarios>False</x:ProtectScenarios> \n\r");
            //sb.Append("    </x:WorksheetOptions> \n\r");
            //sb.Append("   </x:ExcelWorksheet> \n\r");

            #endregion

            #region
            sb.Append("  <x:ExcelWorksheet> \n\r");
            sb.Append("   <x:Name>Data</x:Name> \n\r");
            sb.Append("    <x:WorksheetOptions> \n\r");

            sb.Append("<Worksheet x:Name=data>");
            sb.Append("<Table>");
            string[] columnTypes = new string[dt.Columns.Count];

            for (int i = 0; i < dt.Columns.Count; i++)
            {
                string colType = dt.Columns[i].DataType.ToString().ToLower();

                if (colType.Contains("datetime"))
                {
                    columnTypes[i] = "DateTime";
                    sb.Append("<Column x:StyleID='sDate'/>");

                }
                else if (colType.Contains("string"))
                {
                    columnTypes[i] = "String";
                    sb.Append("<Column x:StyleID='sText'/>");

                }
                else
                {
                    sb.Append("<Column />");

                    if (colType.Contains("boolean"))
                    {
                        columnTypes[i] = "Boolean";
                    }
                    else
                    {
                        //default is some kind of number.
                        columnTypes[i] = "Number";
                    }

                }
            }
            //column headers
            sb.Append("<Row>");
            foreach (DataColumn col in dt.Columns)
            {
                sb.Append("<Cell x:StyleID='sText'><Data x:Type='String'>");
                sb.Append(col.ColumnName);
                sb.Append("</Data></Cell>");
            }
            sb.Append("</Row>");
            //data
            bool missedNullColumn = false;
            foreach (DataRow row in dt.Rows)
            {
                sb.Append("<Row>");
                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    if (!row.IsNull(i))
                    {
                        if (missedNullColumn)
                        {
                            int displayIndex = i + 1;
                            sb.Append("<Cell x:Index='" + displayIndex.ToString() +
                                       "'><Data x:Type='" +
                                       columnTypes[i] + "'>");
                            missedNullColumn = false;
                        }
                        else
                        {
                            sb.Append("<Cell><Data x:Type='" +
                                       columnTypes[i] + "'>");
                        }

                        switch (columnTypes[i])
                        {
                            case "DateTime":
                                sb.Append(((DateTime)row[i]).ToString("s"));
                                break;
                            case "Boolean":
                                sb.Append(((bool)row[i]) ? "1" : "0");
                                break;
                            case "String":
                                sb.Append(row[i].ToString());
                                break;
                            default:
                                sb.Append(row[i].ToString());
                                break;
                        }

                        sb.Append("</Data></Cell>");
                    }
                    else
                    {
                        missedNullColumn = true;
                    }
                }
                sb.Append("</Row>");
            }
            sb.Append("</Table></Worksheet>");

            sb.Append("    </x:WorksheetOptions> \n\r");
            sb.Append("   </x:ExcelWorksheet> \n\r");
            #endregion

            sb.Append("  </x:ExcelWorksheets> \n\r");
            sb.Append("  <x:WindowHeight>12660</x:WindowHeight> \n\r");
            sb.Append("  <x:WindowWidth>19020</x:WindowWidth> \n\r");
            sb.Append("  <x:WindowTopX>120</x:WindowTopX> \n\r");
            sb.Append("  <x:WindowTopY>105</x:WindowTopY> \n\r");
            sb.Append("  <x:ProtectStructure>False</x:ProtectStructure> \n\r");
            sb.Append("  <x:ProtectWindows>False</x:ProtectWindows> \n\r");
            sb.Append(" </x:ExcelWorkbook> \n\r");
            sb.Append("</xml><![endif]--> \n\r");
            sb.Append("</head> \n\r");
            sb.Append("<body link=blue vlink=purple> \n\r");

            // sb.Append(divHTML);

            sb.Append(strImageformat);

            sb.Append("</body> \n\r");
            sb.Append("</html> \n\r");


            //sb.Append("<body link=blue vlink=purple> \n\r");


            //sb.Append("</body> \n\r");
            //sb.Append("</html> \n\r");

            return sb.ToString();
        }

        //protected void Page_Load(object sender, EventArgs e)
        //{
        //    if (Request.Form.Count > 0)
        //    {
        //        string reportName = Request.Form.Get(1);

        //        divData.InnerHtml = Request.Form.Get(0);

        //        string strFilenameImage = Request.Form.Get(2);

        //        StringWriter sw = new StringWriter();
        //        HtmlTextWriter htw = new HtmlTextWriter(sw);
        //        divData.RenderControl(htw);

        //        Response.Clear();
        //        Response.ClearHeaders();
        //        Response.ClearContent();

        //        Response.Buffer = true;
        //        //Response.AddHeader("Content-disposition", "attachment; filename=Sheet1.csv"); 
        //        Response.AddHeader("content-disposition", "attachment;filename=" + reportName + ".xls");
        //        //Response.ContentType = "application/vnd.ms-excel";
        //        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";// '"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml" '"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" '"application/vnd.ms-excel" 

        //        String imagepath = "<img src=" + strFilenameImage + "/>";


        //        Response.Output.Write("\n<body>\n<html>");

        //        Response.Output.Write(sw);

        //        Response.Output.Write("<table width='800' height='900' align='center' style='text-align:center'");
        //        Response.Output.Write("<tr><td colspan='10' align='center'><div align='center' style='text-align:center'>" + imagepath + "</div></td></tr>");

        //        Response.Output.Write("</table>");

        //        Response.Output.Write("\n</body>\n</html>");


        //        Response.Flush();
        //        Response.End();

        //        #region test sheet

        //        //    Response.ClearContent();
        //        //    Response.ClearHeaders();
        //        //    Response.Buffer = true;
        //        //    Response.Charset = "";
        //        //    Response.ContentType = "application/vnd.ms-excel";
        //        //    Response.AddHeader("content-disposition",
        //        //             "attachment; filename=" + reportName + ".xls");

        //        //    using (XmlTextWriter x = new XmlTextWriter(Response.OutputStream, Encoding.UTF8))
        //        //    {
        //        //        //int sheetNumber = 0;
        //        //        x.WriteRaw("<?xml version=\"1.0\"?><?mso-application progid=\"Excel.Sheet\"?>");
        //        //        x.WriteRaw("<Workbook xmlns=\"urn:schemas-microsoft-com:office:spreadsheet\" ");
        //        //        x.WriteRaw("xmlns:o=\"urn:schemas-microsoft-com:office:office\" ");
        //        //        x.WriteRaw("xmlns:x=\"urn:schemas-microsoft-com:office:excel\">");
        //        //        x.WriteRaw("<Styles><Style ss:ID='sText'>" +
        //        //                   "<NumberFormat ss:Format='@'/></Style>");
        //        //        x.WriteRaw("<Style ss:ID='sDate'><NumberFormat" +
        //        //                   " ss:Format='[$-409]m/d/yy\\ h:mm\\ AM/PM;@'/>");
        //        //        x.WriteRaw("</Style></Styles>");

        //        //        //Data
        //        //        //x.WriteRaw("<Worksheet ss:Name='" + "Data" + "'>");
        //        //        //x.WriteRaw("<Table>");
        //        //        //x.WriteRaw(divData.InnerHtml);
        //        //        // x.WriteRaw("</Worksheet>");

        //        //        //Image 
        //        //        x.WriteRaw("<Worksheet ss:Name='" + "ChartImage" + "'>");
        //        //        x.WriteRaw("<Table>");
        //        //        x.WriteRaw(imagepath);
        //        //        x.WriteRaw("</Table></Worksheet>");
        //        //        x.WriteRaw("</Workbook>");
        //        //    }
        //        //    Response.End();
        //        #endregion
        //    }

        //}

        public void Convert(IEnumerable tables, string fileName)
        {
            Response.ClearContent();
            Response.ClearHeaders();
            Response.Buffer = true;
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader("content-disposition",
                     "attachment; filename=" + fileName + ".xls");

            using (XmlTextWriter x = new XmlTextWriter(Response.OutputStream, Encoding.UTF8))
            {
                int sheetNumber = 0;
                x.WriteRaw("<?xml version=\"1.0\"?><?mso-application progid=\"Excel.Sheet\"?>");
                x.WriteRaw("<Workbook xmlns=\"urn:schemas-microsoft-com:office:spreadsheet\" ");
                x.WriteRaw("xmlns:o=\"urn:schemas-microsoft-com:office:office\" ");
                x.WriteRaw("xmlns:x=\"urn:schemas-microsoft-com:office:excel\">");
                x.WriteRaw("<Styles><Style ss:ID='sText'>" +
                           "<NumberFormat ss:Format='@'/></Style>");
                x.WriteRaw("<Style ss:ID='sDate'><NumberFormat" +
                           " ss:Format='[$-409]m/d/yy\\ h:mm\\ AM/PM;@'/>");
                x.WriteRaw("</Style></Styles>");
                foreach (System.Data.DataTable dt in tables)
                {
                    sheetNumber++;
                    string sheetName = !string.IsNullOrEmpty(dt.TableName) ?
                           dt.TableName + sheetNumber.ToString() : "Sheet" + sheetNumber.ToString();
                    x.WriteRaw("<Worksheet ss:Name='" + sheetName + "'>");
                    x.WriteRaw("<Table>");
                    string[] columnTypes = new string[dt.Columns.Count];

                    for (int i = 0; i < dt.Columns.Count; i++)
                    {
                        string colType = dt.Columns[i].DataType.ToString().ToLower();

                        if (colType.Contains("datetime"))
                        {
                            columnTypes[i] = "DateTime";
                            x.WriteRaw("<Column ss:StyleID='sDate'/>");

                        }
                        else if (colType.Contains("string"))
                        {
                            columnTypes[i] = "String";
                            x.WriteRaw("<Column ss:StyleID='sText'/>");

                        }
                        //else if (colType.Contains("image"))
                        //{
                        //    columnTypes[i] = "String";
                        //    x.WriteRaw("<Column ss:StyleID='sText'/>");

                        //}
                        else
                        {
                            x.WriteRaw("<Column />");

                            if (colType.Contains("boolean"))
                            {
                                columnTypes[i] = "Boolean";
                            }
                            else
                            {
                                //default is some kind of number.
                                columnTypes[i] = "Number";
                            }

                        }
                    }
                    //column headers
                    x.WriteRaw("<Row>");
                    foreach (DataColumn col in dt.Columns)
                    {
                        x.WriteRaw("<Cell ss:StyleID='sText'><Data ss:Type='String'>");
                        x.WriteRaw(col.ColumnName);
                        x.WriteRaw("</Data></Cell>");
                    }
                    x.WriteRaw("</Row>");
                    //data
                    bool missedNullColumn = false;
                    foreach (DataRow row in dt.Rows)
                    {
                        x.WriteRaw("<Row>");
                        for (int i = 0; i < dt.Columns.Count; i++)
                        {
                            if (!row.IsNull(i))
                            {
                                if (missedNullColumn)
                                {
                                    int displayIndex = i + 1;
                                    x.WriteRaw("<Cell ss:Index='" + displayIndex.ToString() +
                                               "'><Data ss:Type='" +
                                               columnTypes[i] + "'>");
                                    missedNullColumn = false;
                                }
                                else
                                {
                                    x.WriteRaw("<Cell><Data ss:Type='" +
                                               columnTypes[i] + "'>");
                                }

                                switch (columnTypes[i])
                                {
                                    case "DateTime":
                                        x.WriteRaw(((DateTime)row[i]).ToString("s"));
                                        break;
                                    case "Boolean":
                                        x.WriteRaw(((bool)row[i]) ? "1" : "0");
                                        break;
                                    case "String":
                                        x.WriteString(row[i].ToString());
                                        //string strimgpath = ((System.Web.UI.WebControls.Image)row[i]).ImageUrl;

                                        //string str = (new Utilis()).ImageToBase64((new Utilis()).convertImage(strimgpath), System.Drawing.Imaging.ImageFormat.Jpeg);
                                        //x.WriteRaw(str);
                                        break;
                                    //case "Image":
                                    //    str = (new Utilis()).ImageToBase64((System.Drawing.Image)row[i], System.Drawing.Imaging.ImageFormat.Jpeg);
                                    //    x.WriteRaw(str);
                                    //    break;
                                    default:
                                        x.WriteString(row[i].ToString());
                                        break;
                                }

                                x.WriteRaw("</Data></Cell>");
                            }
                            else
                            {
                                missedNullColumn = true;
                            }
                        }
                        x.WriteRaw("</Row>");
                    }
                    x.WriteRaw("</Table></Worksheet>");
                }
                x.WriteRaw("</Workbook>");
            }
            Response.End();
        }



        public static bool saveImageByUrlToDisk(string url, string filename, string imageType)
        {
            //imageType = "";

            //WebResponse response = null;
            //Stream remoteStream = null;
            //StreamReader readStream = null;
            //try
            //{
            //    WebRequest request = WebRequest.Create(url);
            //    if (request != null)
            //    {
            //        response = request.GetResponse();
            //        if (response != null)
            //        {
            //            remoteStream = response.GetResponseStream();


            //            // analyze image type, image extension
            //            string content_type = response.Headers["Content-type"];

            //            imageType = content_type;

            //            if (content_type == "image/jpeg" || content_type == "image/jpg")
            //            {
            //                imageType = "jpg";
            //            }
            //            else if (content_type == "image/png")
            //            {
            //                imageType = "png";
            //            }
            //            else if (content_type == "image/gif")
            //            {
            //                imageType = "gif";
            //            }
            //            else
            //            {
            //                imageType = "";

            //                return false;
            //            }


            //            readStream = new StreamReader(remoteStream);

            //            Stream fw = File.Open(filename, FileMode.Create);

            //            //
            //            byte[] buf = new byte[256];
            //            int count = remoteStream.Read(buf, 0, 256);
            //            while (count > 0)
            //            {
            //                fw.Write(buf, 0, count);

            //                count = remoteStream.Read(buf, 0, 256);
            //            }

            //            fw.Close();
            //        }
            //    }
            //}
            //finally
            //{
            //    if (response != null) response.Close();
            //    if (remoteStream != null) remoteStream.Close();
            //}

            return true;
        }


    }
}