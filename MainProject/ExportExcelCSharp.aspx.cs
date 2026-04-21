using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.Office.Core;
using PowerPoint = Microsoft.Office.Interop.PowerPoint;
using Graph = Microsoft.Office.Interop.Graph;
using System.Runtime.InteropServices;
using System.IO;

namespace MainProject
{
    public partial class ExportExcelCSharp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Form.Count > 0)
            {
                string reportName = Request.Form.Get(1);

                //divData.InnerHtml = Request.Form.Get(0);

                string strFilenameImage = Request.Form.Get(2);
                string  width = Request.Form.Get(3);
                 string height = Request.Form.Get(4);

                 StartSlideShow(strFilenameImage, reportName, width,height);
            }
        }

        private void StartSlideShow(string strImagePath, string namechart, string width, string height)
        {
            String strTemplate, strPic, strPic1, strPic2;

            string folder = Server.MapPath("/Upload/Files/");
            if (!Directory.Exists(folder))
                Directory.CreateDirectory(folder);

            strTemplate = string.Format(@"{0}aa.ppt",folder);

            strPic = strImagePath;
            //strPic1 = @"C:\Users\Public\Pictures\Sample Pictures\Penguins.jpg";
            //strPic2 = @"C:\Users\Public\Pictures\Sample Pictures\Jellyfish.jpg";
            string[] arrImg = strPic.Split(';');
            string[] arrwidth = width.Split(';');
            string[] arrheight = height.Split(';');

            bool bAssistantOn;

            PowerPoint.Application objApp;
            PowerPoint.Presentations objPresSet;
            PowerPoint._Presentation objPres;
            PowerPoint.Slides objSlides;
            PowerPoint._Slide objSlide;
            PowerPoint.TextRange objTextRng;
            PowerPoint.Shapes objShapes;
            PowerPoint.Shape objShape;
            PowerPoint.SlideShowWindows objSSWs;
            PowerPoint.SlideShowTransition objSST;
            PowerPoint.SlideShowSettings objSSS;
            PowerPoint.SlideRange objSldRng;
            Graph.Chart objChart;

            //Create a new presentation based on a template.
            objApp = new PowerPoint.Application();
            objApp.Visible = MsoTriState.msoTrue;
            objPresSet = objApp.Presentations;
            //objPres = objPresSet.Open(strTemplate,
            //    MsoTriState.msoFalse, MsoTriState.msoTrue, MsoTriState.msoTrue);

            objPres = objApp.Presentations.Add();
            objSlides = objPres.Slides;

            //Build Slide #1:
            //Add text to the slide, change the font and insert/position a 
            //picture on the first slide.
            for (int i = 0; i < arrImg.Length; i++)
            {
                if (!string.IsNullOrEmpty(arrImg[i]) && !string.IsNullOrEmpty(arrwidth[i]) && !string.IsNullOrEmpty(arrheight[i]))
                {
                    //Image img = new Image();
                    //img.ImageUrl = arrImg[i];
                     
                    objSlide = objSlides.Add(i + 1, PowerPoint.PpSlideLayout.ppLayoutTitleOnly);
                    objTextRng = objSlide.Shapes[1].TextFrame.TextRange;
                    objTextRng.Text = namechart;
                    objTextRng.Font.Name = @"Calibri (Headings)";
                    objTextRng.Font.Size = 20;
                    string imagurl=string.Format(@"{0}{1}",folder,arrImg[i]);
                    objSlide.Shapes.AddPicture(imagurl, MsoTriState.msoFalse, MsoTriState.msoTrue,
                        10, 50, (float)Convert.ToInt32(arrwidth[i]), (float)Convert.ToInt32(arrheight[i]));
                }
            }

            //objSlide = objSlides.Add(2, PowerPoint.PpSlideLayout.ppLayoutTitleOnly);
            //objTextRng = objSlide.Shapes[1].TextFrame.TextRange;
            //objSlide.Shapes.AddPicture(strPic1, MsoTriState.msoFalse, MsoTriState.msoTrue,
            //    150, 150, 500, 350);

            //objSlide = objSlides.Add(3, PowerPoint.PpSlideLayout.ppLayoutTitleOnly);
            //objTextRng = objSlide.Shapes[1].TextFrame.TextRange;
            //objSlide.Shapes.AddPicture(strPic2, MsoTriState.msoFalse, MsoTriState.msoTrue,
            //    150, 150, 500, 350);
            //Build Slide #2:

            //Add text to the slide title, format the text. Also add a chart to the
            //slide and change the chart type to a 3D pie chart.
            //objSlide = objSlides.Add(2, PowerPoint.PpSlideLayout.ppLayoutTitleOnly);
            //objTextRng = objSlide.Shapes[1].TextFrame.TextRange;
            //objTextRng.Text = "My Chart";
            //objTextRng.Font.Name = "Comic Sans MS";
            //objTextRng.Font.Size = 48;
            //objChart = (Graph.Chart)objSlide.Shapes.AddOLEObject(150, 150, 480, 320,
            //    "MSGraph.Chart.8", "", MsoTriState.msoFalse, "", 0, "",
            //    MsoTriState.msoFalse).OLEFormat.Object;
            //objChart.ChartType = Graph.XlChartType.xl3DPie;
            //objChart.Legend.Position = Graph.XlLegendPosition.xlLegendPositionBottom;
            //objChart.HasTitle = true;
            //objChart.ChartTitle.Text = "Here it is...";

            ////Build Slide #3:
            ////Change the background color of this slide only. Add a text effect to the slide
            ////and apply various color schemes and shadows to the text effect.
            //objSlide = objSlides.Add(3, PowerPoint.PpSlideLayout.ppLayoutBlank);
            //objSlide.FollowMasterBackground = MsoTriState.msoFalse;
            //objShapes = objSlide.Shapes;
            //objShape = objShapes.AddTextEffect(MsoPresetTextEffect.msoTextEffect27,
            //  "The End", "Impact", 96, MsoTriState.msoFalse, MsoTriState.msoFalse, 230, 200);

            //Modify the slide show transition settings for all 3 slides in
            //the presentation.
            //int[] SlideIdx = new int[arrImg.Length];
            //for (int i = 0; i < arrImg.Length; i++)
            //    SlideIdx[i] = i + 1;

            //objSldRng = objSlides.Range(SlideIdx);
            //objSST = objSldRng.SlideShowTransition;
            //objSST.AdvanceOnTime = MsoTriState.msoTrue;
            //objSST.AdvanceTime = arrImg.Length;
            //objSST.EntryEffect = PowerPoint.PpEntryEffect.ppEffectBoxOut;

            //Prevent Office Assistant from displaying alert messages:
            //bAssistantOn = objApp.Assistant.On;
            //objApp.Assistant.On = false;

            //Run the Slide show from slides 1 thru 3.
            //objSSS = objPres.SlideShowSettings;
            //objSSS.StartingSlide = 1;
            //objSSS.EndingSlide = arrImg.Length;
            //objSSS.Run();

            //Wait for the slide show to end.
            //objSSWs = objApp.SlideShowWindows;
            //while (objSSWs.Count >= 1) System.Threading.Thread.Sleep(100);

            //Reenable Office Assisant, if it was on:
            //if (bAssistantOn)
            //{
            //    objApp.Assistant.On = true;
            //    objApp.Assistant.Visible = false;
            //}
            objPres.Save();
            Response.Write(strTemplate);
            objApp.Presentations[1].SaveAs(strTemplate);
            //Close the presentation without saving changes and quit PowerPoint.
            //objPres.Close();
            //objApp.Quit();
        }

    }
}