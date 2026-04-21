using System;
using System.Data;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MainProject.DAC;
using MainProject.BLC;
using System.Collections.Generic;
using System.Text;
using iTextSharp.text.pdf;

/// <summary>
/// 
/// </summary>
public class GridViewExportUtil
{
    static MainProject_BLC_Constant blc_const = new MainProject_BLC_Constant();
    
    /// <summary>
    /// 
    /// </summary>
    /// <param name="fileName"></param>
    /// <param name="gv"></param>
    public static void Export(string fileName, GridView gv)
    {
        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.AddHeader(
            "content-disposition", string.Format("attachment; filename={0}", fileName));
        HttpContext.Current.Response.ContentType = "application/ms-excel";

        using (StringWriter sw = new StringWriter())
        {
            using (HtmlTextWriter htw = new HtmlTextWriter(sw))
            {
                //  Create a form to contain the grid
                Table table = new Table();

                //  add the header row to the table
                if (gv.HeaderRow != null)
                {
                    GridViewExportUtil.PrepareControlForExport(gv.HeaderRow);
                    table.Rows.Add(gv.HeaderRow);
                }

                //  add each of the data rows to the table
                foreach (GridViewRow row in gv.Rows)
                {
                    GridViewExportUtil.PrepareControlForExport(row);
                    table.Rows.Add(row);
                }

                //  add the footer row to the table
                if (gv.FooterRow != null)
                {
                    GridViewExportUtil.PrepareControlForExport(gv.FooterRow);
                    table.Rows.Add(gv.FooterRow);
                }

                //  render the table into the htmlwriter
                table.RenderControl(htw);

                //  render the htmlwriter into the response
                HttpContext.Current.Response.Write(sw.ToString());
                HttpContext.Current.Response.End();
            }
        }
    }

    /// <summary>
    /// Replace any of the contained controls with literals
    /// </summary>
    /// <param name="control"></param>
    private static void PrepareControlForExport(Control control)
    {
        for (int i = 0; i < control.Controls.Count; i++)
        {
            Control current = control.Controls[i];
            if (current is LinkButton)
            {
                control.Controls.Remove(current);
                control.Controls.AddAt(i, new LiteralControl((current as LinkButton).Text));
            }
            else if (current is ImageButton)
            {
                control.Controls.Remove(current);
                control.Controls.AddAt(i, new LiteralControl((current as ImageButton).AlternateText));
            }
            else if (current is HyperLink)
            {
                control.Controls.Remove(current);
                control.Controls.AddAt(i, new LiteralControl((current as HyperLink).Text));
            }
            else if (current is DropDownList)
            {
                control.Controls.Remove(current);
                control.Controls.AddAt(i, new LiteralControl((current as DropDownList).SelectedItem.Text));
            }
            else if (current is CheckBox)
            {
                control.Controls.Remove(current);
                control.Controls.AddAt(i, new LiteralControl((current as CheckBox).Checked ? "True" : "False"));
            }

            if (current.HasControls())
            {
                GridViewExportUtil.PrepareControlForExport(current);
            }
        }
    }   

    public static void Export(string fileName, DataTable dt)
    {
        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.Buffer = true;
        HttpContext.Current.Response.Charset = "utf-8";
        HttpContext.Current.Response.ContentEncoding = Encoding.Unicode;
        HttpContext.Current.Response.BinaryWrite(Encoding.Unicode.GetPreamble());  

        HttpContext.Current.Response.AddHeader("content-disposition", attachment);

        HttpContext.Current.Response.ContentType = "application/csv";
       // HttpContext.Current.Response.ContentType = "application/vnd.ms-excel [official], application/msexcel, application/x-msexcel, application/x-ms-excel, application/vnd.ms-excel, application/x-excel, application/x-dos_ms_excel, application/xls";

        string tab = "";
        //HttpContext.Current.Response.Write("hello aaaa\n");
        foreach (DataColumn dc in dt.Columns)
        {

            HttpContext.Current.Response.Write(tab + dc.ColumnName);

            tab = "\t";

        }

        HttpContext.Current.Response.Write("\n");
        HttpContext.Current.Response.Flush();

        int i;

        foreach (DataRow dr in dt.Rows)
        {

            tab = "";

            for (i = 0; i < dt.Columns.Count; i++)
            {
                string currentText = dr[i].ToString();
                currentText = currentText.Trim();
                if (dr[i].ToString().ToLower() == "true")
                    currentText = "Yes";
                else if (dr[i].ToString().ToLower() == "false")
                    currentText = "No";

                if (currentText.Contains("\r\n"))
                    currentText = currentText.Replace("\r\n", ". ");
                if (currentText.Contains("\n"))
                    currentText = currentText.Replace("\n", ". ");

                else if (blc_const.IsDatetime(currentText, false))
                {
                    System.Globalization.CultureInfo _cultureInfo = new System.Globalization.CultureInfo("en-us");
                    currentText = Convert.ToDateTime(currentText, _cultureInfo).ToString("yyyy/MM/dd HH:mm:ss");
                   // currentText = Convert.ToDateTime(currentText).ToString("yyyy/MM/dd HH:mm:ss");
                }

                HttpContext.Current.Response.Write(tab + currentText);

                tab = "\t";

            }

            HttpContext.Current.Response.Write("\n");
            HttpContext.Current.Response.Flush();
        }

        HttpContext.Current.Response.End();

    }

    public static void Export_PDF(string fileName, DataTable datatable)
    {
        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.Buffer = true;
        HttpContext.Current.Response.Charset = "utf-8";
        HttpContext.Current.Response.ContentEncoding = Encoding.Unicode;
        HttpContext.Current.Response.BinaryWrite(Encoding.Unicode.GetPreamble());

        HttpContext.Current.Response.ContentType = "application/pdf";
        HttpContext.Current.Response.AddHeader("content-disposition", attachment);
        HttpContext.Current.Response.Cache.SetCacheability(HttpCacheability.NoCache);


        iTextSharp.text.Document pdfDoc = new iTextSharp.text.Document(iTextSharp.text.PageSize.A4, 10f, 10f, 10f, 0f);
        PdfWriter.GetInstance(pdfDoc, HttpContext.Current.Response.OutputStream);
        pdfDoc.Open();

        PdfPTable table = new PdfPTable(datatable.Columns.Count);
        for (int j = 0; j < datatable.Columns.Count; j++)
        {
            table.AddCell(new iTextSharp.text.Phrase(datatable.Columns[j].Caption));
        }
        for (int i = 0; i < datatable.Rows.Count; i++)
        {
            for (int j = 0; j < datatable.Columns.Count; j++)
            {
                table.AddCell(new iTextSharp.text.Phrase(datatable.Rows[i][j].ToString()));
            }
        }
        pdfDoc.Add(table);

        //     document.Add(new Paragraph(this.TextBox1.Text.ToString()));                  
        //     iTextSharp.text.Image jpeg = iTextSharp.text.Image.GetInstance(Server.MapPath("pic015.jpg"));　
        //     document.Add(jpeg);


        pdfDoc.Close();

        HttpContext.Current.Response.Write(pdfDoc);
        HttpContext.Current.Response.End();

    }


    public static void Export_Source_Date_VN(string fileName, DataTable dt)
    {
        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.Buffer = true;
        HttpContext.Current.Response.Charset = "utf-8";
        HttpContext.Current.Response.ContentEncoding = Encoding.Unicode;
        HttpContext.Current.Response.BinaryWrite(Encoding.Unicode.GetPreamble());

        HttpContext.Current.Response.AddHeader("content-disposition", attachment);

        HttpContext.Current.Response.ContentType = "application/csv";
        // HttpContext.Current.Response.ContentType = "application/vnd.ms-excel [official], application/msexcel, application/x-msexcel, application/x-ms-excel, application/vnd.ms-excel, application/x-excel, application/x-dos_ms_excel, application/xls";

        string tab = "";
        //HttpContext.Current.Response.Write("hello aaaa\n");
        foreach (DataColumn dc in dt.Columns)
        {

            HttpContext.Current.Response.Write(tab + dc.ColumnName);

            tab = "\t";

        }

        HttpContext.Current.Response.Write("\n");
        HttpContext.Current.Response.Flush();

        int i;

        foreach (DataRow dr in dt.Rows)
        {

            tab = "";

            for (i = 0; i < dt.Columns.Count; i++)
            {
                string currentText = dr[i].ToString();
                currentText = currentText.Trim();
                if (dr[i].ToString().ToLower() == "true")
                    currentText = "Yes";
                else if (dr[i].ToString().ToLower() == "false")
                    currentText = "No";

                else if (blc_const.IsDatetime(currentText, true))
                {
                    System.Globalization.CultureInfo _cultureInfo = new System.Globalization.CultureInfo("vi-vn");
                    currentText = Convert.ToDateTime(currentText, _cultureInfo).ToString("yyyy/MM/dd HH:mm:ss");
                    //currentText = Convert.ToDateTime(currentText).ToString("yyyy/MM/dd HH:mm:ss");
                }

                HttpContext.Current.Response.Write(tab + currentText);

                tab = "\t";

            }

            HttpContext.Current.Response.Write("\n");
            HttpContext.Current.Response.Flush();
        }

        HttpContext.Current.Response.End();

    }

    public static void Export_Source_Date_VN_withTitle(string fileName, DataTable dt, String strTitle)
    {
        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.Clear();
        HttpContext.Current.Response.Buffer = true;
        HttpContext.Current.Response.Charset = "utf-8";
        HttpContext.Current.Response.ContentEncoding = Encoding.Unicode;
        HttpContext.Current.Response.BinaryWrite(Encoding.Unicode.GetPreamble());

        HttpContext.Current.Response.AddHeader("content-disposition", attachment);

        HttpContext.Current.Response.ContentType = "application/csv";
        // HttpContext.Current.Response.ContentType = "application/vnd.ms-excel [official], application/msexcel, application/x-msexcel, application/x-ms-excel, application/vnd.ms-excel, application/x-excel, application/x-dos_ms_excel, application/xls";

        string tab = "";
        if (strTitle != null && strTitle.Trim().Length > 0)
            HttpContext.Current.Response.Write(strTitle + "\n\n");
        //HttpContext.Current.Response.Write("hello aaaa\n");
        foreach (DataColumn dc in dt.Columns)
        {

            HttpContext.Current.Response.Write(tab + dc.ColumnName);

            tab = "\t";

        }

        HttpContext.Current.Response.Write("\n");
        HttpContext.Current.Response.Flush();

        int i;

        foreach (DataRow dr in dt.Rows)
        {

            tab = "";

            for (i = 0; i < dt.Columns.Count; i++)
            {
                string currentText = dr[i].ToString();
                currentText = currentText.Replace("\r", " ").Replace("\n", " ");
                currentText = currentText.Trim();
                if (dr[i].ToString().ToLower() == "true")
                    currentText = "Yes";
                else if (dr[i].ToString().ToLower() == "false")
                    currentText = "No";

                else if (blc_const.IsDatetime(currentText, true))
                {
                    System.Globalization.CultureInfo _cultureInfo = new System.Globalization.CultureInfo("vi-vn");
                    currentText = Convert.ToDateTime(currentText, _cultureInfo).ToString("yyyy/MM/dd HH:mm:ss");
                    //currentText = Convert.ToDateTime(currentText).ToString("yyyy/MM/dd HH:mm:ss");
                }

                HttpContext.Current.Response.Write(tab + currentText);

                tab = "\t";

            }

            HttpContext.Current.Response.Write("\n");
            HttpContext.Current.Response.Flush();
        }

        HttpContext.Current.Response.End();

    }

    public static void ExportWithTitle(string fileName, DataTable dt, String strTitle)
    {

        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.ClearContent();

        HttpContext.Current.Response.AddHeader("content-disposition", attachment);

        HttpContext.Current.Response.ContentType = "application/vnd.ms-excel";

        string tab = "";
        if (strTitle != null && strTitle.Trim().Length > 0)
            HttpContext.Current.Response.Write(strTitle + "\n\n");
        foreach (DataColumn dc in dt.Columns)
        {

            HttpContext.Current.Response.Write(tab + dc.ColumnName);

            tab = "\t";

        }

        HttpContext.Current.Response.Write("\n");
        HttpContext.Current.Response.Flush();

        int i;

        foreach (DataRow dr in dt.Rows)
        {

            tab = "";

            for (i = 0; i < dt.Columns.Count; i++)
            {
                string currentText = dr[i].ToString();
                if (dr[i].ToString().ToLower() == "true")
                    currentText = "Yes";
                else if (dr[i].ToString().ToLower() == "false")
                    currentText = "No";

                else if (blc_const.IsDatetime(currentText))
                {
                    System.Globalization.CultureInfo _cultureInfo = new System.Globalization.CultureInfo("en-US");
                    currentText = Convert.ToDateTime(currentText, _cultureInfo).ToString("yyyy/MM/dd HH:mm:ss");
                    //currentText = Convert.ToDateTime(currentText).ToString("yyyy/MM/dd HH:mm:ss");
                }

                HttpContext.Current.Response.Write(tab + currentText);

                tab = "\t";

            }

            HttpContext.Current.Response.Write("\n");
            HttpContext.Current.Response.Flush();
        }

        HttpContext.Current.Response.End();


    }

    public static void ExportWithTitle_NoDate(string fileName, DataTable dt, String strTitle)
    {

        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.ClearContent();

        HttpContext.Current.Response.AddHeader("content-disposition", attachment);

        HttpContext.Current.Response.ContentType = "application/vnd.ms-excel";

        string tab = "";
        if (strTitle != null && strTitle.Trim().Length > 0)
            HttpContext.Current.Response.Write(strTitle + "\n\n");
        foreach (DataColumn dc in dt.Columns)
        {

            HttpContext.Current.Response.Write(tab + dc.ColumnName);

            tab = "\t";

        }

        HttpContext.Current.Response.Write("\n");
        HttpContext.Current.Response.Flush();

        int i;

        foreach (DataRow dr in dt.Rows)
        {

            tab = "";

            for (i = 0; i < dt.Columns.Count; i++)
            {
                string currentText = dr[i].ToString();
                if (dr[i].ToString().ToLower() == "true")
                    currentText = "Yes";
                else if (dr[i].ToString().ToLower() == "false")
                    currentText = "No";                

                HttpContext.Current.Response.Write(tab + currentText);

                tab = "\t";

            }

            HttpContext.Current.Response.Write("\n");
            HttpContext.Current.Response.Flush();
        }

        HttpContext.Current.Response.End();


    }

    public static void ExportWithTitle(string fileName, DataTable dt, String strTitle, bool p_is_VN_DateTime)
    {

        string attachment = string.Format("attachment; filename={0}", fileName);

        HttpContext.Current.Response.ClearContent();

        HttpContext.Current.Response.AddHeader("content-disposition", attachment);

        HttpContext.Current.Response.ContentType = "application/vnd.ms-excel";

        string tab = "";
        if (strTitle != null && strTitle.Trim().Length > 0)
            HttpContext.Current.Response.Write(strTitle + "\n\n");
        foreach (DataColumn dc in dt.Columns)
        {

            HttpContext.Current.Response.Write(tab + dc.ColumnName);

            tab = "\t";

        }

        HttpContext.Current.Response.Write("\n");

        int i;

        foreach (DataRow dr in dt.Rows)
        {

            tab = "";

            for (i = 0; i < dt.Columns.Count; i++)
            {
                string currentText = dr[i].ToString();
                currentText = currentText.Replace("\r", " ").Replace("\n", " ");
                if (dr[i].ToString().ToLower() == "true")
                    currentText = "Yes";
                else if (dr[i].ToString().ToLower() == "false")
                    currentText = "No";

                else if (blc_const.IsDatetime(currentText, p_is_VN_DateTime))
                {
                    System.Globalization.CultureInfo _cultureInfo = new System.Globalization.CultureInfo(p_is_VN_DateTime ? "vi-vn" : "en-us");
                    currentText = Convert.ToDateTime(currentText, _cultureInfo).ToString("yyyy/MM/dd HH:mm:ss");
                   // currentText = Convert.ToDateTime(currentText).ToString("yyyy/MM/dd HH:mm:ss");
                }

                HttpContext.Current.Response.Write(tab + currentText);

                tab = "\t";

            }

            HttpContext.Current.Response.Write("\n");

        }

        HttpContext.Current.Response.End();

    }

   
}
