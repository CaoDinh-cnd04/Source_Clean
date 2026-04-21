using MainProject.BLC;
using PQT.Common;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
//using Microsoft.Office.Interop.Excel;
using System.Net;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MainProject
{
    public partial class Export_Word : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Export();
            //if (Request.Form.Count > 0)
            //{
            //    string reportName = Request.Form.Get(1);

            //    divData.InnerHtml = Request.Form.Get(0);

            //    string strFilenameImage = Request.Form.Get(2);

            //    Image img = new Image();
            //    img.ImageUrl = strFilenameImage;
            //    DataTable tbl = new DataTable();
            //    tbl.Columns.Add("IMG", typeof(Image));
            //    DataRow newrow = tbl.NewRow();
            //    newrow["IMG"] = img;
            //    tbl.Rows.Add(newrow);

            //    DataSet ds = new DataSet();

            //    var dsResult = (new ConnectSQL()).connect("select * from tresult");

            //    ds.Tables.Add(tbl);
            //    ds.Tables.Add(dsResult.Tables[0].Copy());
            //    ExcelHelper.ToExcel(ds, "test.xls", Page.Response);

            //}
        }

        private DataSet GetData()
        {
            string sql = $"A_Nguoi_Mat_Export @id={Helper.ValidateParam("id", 0)}";
            return (new ConnectSQL().connect(sql));

        }
        private void Export()
        {

            DataSet ds = GetData(); // lấy từ SQL
            if (ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
                return;

            DataTable dt = ds.Tables[0];

            DataRow row = ds.Tables[0].Rows[0];

            //var data = new Dictionary<string, string>
            //{
            //    { "{{name}}", "Nguyễn Văn A" },
            //    { "{{birthday}}", "01/01/2000" },
            //    { "{{address}}", "Hà Nội" }
            //};

            Dictionary<string, string> data = new Dictionary<string, string>();

            foreach (DataColumn col in dt.Columns)
            {
                string key = "{{" + col.ColumnName + "}}";
                string value = row[col]?.ToString() ?? "";

                data[key] = value;
            }


            string templatePath = Server.MapPath($"/Upload/Template/DL.docx");
            string newFileName = $"DL_tmp.docx";
            string tempPath = Server.MapPath("~/Upload/Template/" + newFileName);

            if (File.Exists(tempPath))
                File.Delete(tempPath);

            File.Copy(templatePath, tempPath, true);

            Doc_XML.ReplaceTextInWord(tempPath, data);

            Response.Clear();
            Response.ContentType =
             "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
            Response.AddHeader("Content-Disposition", $"attachment; filename=DL_{DateTime.Now.ToString("yyyyMMddHHmmss")}.docx");
            Response.BinaryWrite(File.ReadAllBytes(tempPath));
            Response.End();

        }

    }
}