using DocumentFormat.OpenXml.Packaging;
using DocumentFormat.OpenXml.Wordprocessing;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Text;
using System.Web;
using OpenXmlPowerTools;

namespace MainProject
{
    public class Doc_XML
    {
        public static void ReplaceTextInWord(string filePath, Dictionary<string, string> data)
        {
            using (WordprocessingDocument doc = WordprocessingDocument.Open(filePath, true))
            {
                //var body = doc.MainDocumentPart.Document.Body;

                foreach (var item in data)
                {
                    // 🔥 BỎ QUA KEY / VALUE KHÔNG HỢP LỆ
                    if (string.IsNullOrWhiteSpace(item.Key))
                        continue;

                    if (item.Value == null)
                        continue;

                    TextReplacer.SearchAndReplace(
                        doc,
                        item.Key,
                        item.Value,
                        false
                    );
                }
                doc.MainDocumentPart.Document.Save();
            }
        }
    }
}