<%@ WebHandler Language="C#" Class="Upload" %>

using System;
using System.Web;
using System.IO;

public class Upload : IHttpHandler
{

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        context.Response.Expires = -1;
        try
        {
            HttpPostedFile postedFile = context.Request.Files["fileupload"];
            
            string folderPath = context.Request.QueryString["Folder_Upload_Path"];
            //folderPath = folderPath.Replace("/","\\");

            folderPath = context.Server.MapPath("/files/");
            
            //string savepath = "";
            //string tempPath = "";
            //tempPath = System.Configuration.ConfigurationManager.AppSettings["NewsImagePath"];
            //savepath = Path.Combine(context.Server.MapPath("~"), tempPath.Replace("/", "\\"));

            string filename = postedFile.FileName;
            if (Directory.Exists(folderPath))
            {
                //Directory.CreateDirectory(folderPath);
                postedFile.SaveAs(folderPath + @"\" + filename);
                context.Response.Write(folderPath + "/" + filename);
                context.Response.StatusCode = 200;
            }
            else {
                context.Response.Write("Please select folder to upload in File Manager page");
            }
        }
        catch (Exception ex)
        {
            context.Response.Write("Error: " + ex.Message);
        }
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }
}