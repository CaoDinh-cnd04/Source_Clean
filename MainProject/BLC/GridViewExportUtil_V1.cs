using System;
using System.Collections.Generic;
using System.Text;
using System.IO;
using System.Windows.Forms;
using Microsoft.Office.Interop;
using Microsoft.VisualBasic;
using Microsoft.Office.Interop.Excel;
using System.Data;
using System.Reflection;
using System.Collections;
using System.Configuration;


/// <summary>
/// 
/// </summary>
public class GridViewExportUtil_V1
{
    public static void Export()
    {
           
    }

    public void dataTable2Excel(System.Data.DataTable pDataTable, DataGridView dgv, string pFullPath_toExport, string nameSheet)
    {
        string vFileName = Path.GetTempFileName();
        FileSystem.FileOpen(1, vFileName, OpenMode.Output, OpenAccess.Default, OpenShare.Default, -1);

        string sb = string.Empty;
        //si existe datagridview, tomar de él los nombres de columnas y la visibilidad de las mismas
        if (dgv != null)
        {
            foreach (DataColumn dc in pDataTable.Columns)
            {
                System.Windows.Forms.Application.DoEvents();
                string title = string.Empty;

                //recuperar el título que aparece en la grilla
                //Notar que debe haber sincronía con las columnas del detalle
                if (dgv.Columns[dc.Caption] != null)
                {
                    //Obtener el texto de cabecera de la grilla
                    title = dgv.Columns[dc.Caption].HeaderText;
                    sb += title + ControlChars.Tab;
                }
            }
        }
        else
        {
            //si no existe datagridview tomar el nombre de la columna del datatable
            foreach (DataColumn dc in pDataTable.Columns)
            {
                System.Windows.Forms.Application.DoEvents();
                string title = string.Empty;

                title = dc.Caption;
                sb += title + ControlChars.Tab;

            }
        }

        FileSystem.PrintLine(1, sb);

        int i = 0;
        //para cada fila de datos
        foreach (DataRow dr in pDataTable.Rows)
        {
            System.Windows.Forms.Application.DoEvents();
            i = 0;
            sb = string.Empty;
            //para cada columna de datos
            foreach (DataColumn dc in pDataTable.Columns)
            {
                //solo mostrar aquellas columnas q pertenezcan a la grilla
                //notar que debe haber sincronia con las columnas del la cabecera
                if (dgv != null && dgv.Columns[dc.Caption] != null)
                {
                    System.Windows.Forms.Application.DoEvents();
                    //Linea q genera la impresión del registro
                    sb = sb + (Information.IsDBNull(dr[i]) ? string.Empty : FormatCell(dr[i])) + ControlChars.Tab;

                }
                else if (dgv == null)
                {
                    System.Windows.Forms.Application.DoEvents();
                    //Linea q genera la impresión del registro
                    sb = sb + (Information.IsDBNull(dr[i]) ? string.Empty : FormatCell(dr[i])) + ControlChars.Tab;
                }
                i++;
            }
            FileSystem.PrintLine(1, sb);
        }
        FileSystem.FileClose(1);
        TextToExcel(vFileName, pFullPath_toExport, nameSheet);
    }

    private string FormatCell(Object cell)
    {
        string TextToParse = Convert.ToString(cell);
        return TextToParse.Replace(",", string.Empty);
    }

    /// <summary>
    /// Exporta un determinado texto en cadena a excel
    /// </summary>
    /// <param name="pFileName">Filename del archivo exportado</param>
    /// <param name="pFullPath_toExport">Ruta del archivo exportado</param>
    /// <param name="nameSheet">nombre de la hoja</param>
    /// <param name="showExcel">Mostrar excel?</param>
    private void TextToExcel(string pFileName, string pFullPath_toExport, string nameSheet)
    {
        System.Globalization.CultureInfo vCultura = System.Threading.Thread.CurrentThread.CurrentCulture;
        System.Threading.Thread.CurrentThread.CurrentCulture = System.Globalization.CultureInfo.CreateSpecificCulture("en-US");
        Microsoft.Office.Interop.Excel.Application Exc = new Microsoft.Office.Interop.Excel.Application();
        Exc.Workbooks.OpenText(pFileName, Missing.Value, 1,
            XlTextParsingType.xlDelimited,
            XlTextQualifier.xlTextQualifierNone,
            Missing.Value, Missing.Value,
            Missing.Value, true,
            Missing.Value, Missing.Value,
            Missing.Value, Missing.Value,
            Missing.Value, Missing.Value,
            Missing.Value, Missing.Value, Missing.Value);

        Workbook Wb = Exc.ActiveWorkbook;
        Worksheet Ws = (Worksheet)Wb.ActiveSheet;
        Ws.Name = nameSheet;

        try
        {
            //Formato de cabecera
            Ws.get_Range(Ws.Cells[1, 1], Ws.Cells[Ws.UsedRange.Rows.Count, Ws.UsedRange.Columns.Count]).AutoFormat(XlRangeAutoFormat.xlRangeAutoFormatClassic1, Missing.Value, Missing.Value, Missing.Value, Missing.Value, Missing.Value, Missing.Value);
        }
        catch
        {
            //Ws.get_Range(Ws.Cells[1, 1], Ws.Cells[Ws.UsedRange.Rows.Count, Ws.UsedRange.Columns.Count]);
        }

        string tempPath = Path.GetTempFileName();

        pFileName = tempPath.Replace("tmp", "xls");

        File.Delete(pFileName);

        if (File.Exists(pFullPath_toExport))
        {
            File.Delete(pFullPath_toExport);
        }
        Exc.ActiveWorkbook.SaveAs(pFullPath_toExport, 1, null, null, null, null, XlSaveAsAccessMode.xlNoChange, null, null, null, null, null);

        Exc.Workbooks.Close();

        System.Runtime.InteropServices.Marshal.ReleaseComObject(Ws);
        Ws = null;

        System.Runtime.InteropServices.Marshal.ReleaseComObject(Wb);
        Wb = null;

        Exc.Quit();

        System.Runtime.InteropServices.Marshal.ReleaseComObject(Exc);
        Exc = null;
        GC.Collect();
        GC.WaitForPendingFinalizers();
        GC.Collect();
        System.Threading.Thread.CurrentThread.CurrentCulture = vCultura;

    }
}
