using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;
using MainProject.BLC;
using MainProject.DAC;

namespace MainProject
{
    public class Global : System.Web.HttpApplication
    {

        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup

        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {
           
        }

        void Application_End(object sender, EventArgs e)
        {
            //  Code that runs on application shutdown

        }

        void Application_Error(object sender, EventArgs e)
        {
            // Code that runs when an unhandled error occurs

        }

        void Session_Start(object sender, EventArgs e)
        {
            // Code that runs when a new session is started
//            ConnectSQL db = new ConnectSQL();
//            string sqlUpdatePrice = string.Format(@"update S set S.SDPrice =(select top 1 P1.STDPrice from TProduct_STDPrice AS P1 where P1.ProductID = S.ProductID AND S.InvoiceDate between P1.BeginDate and P1.EndDate Order by P1.EndDate Desc) 
//                                                    , S.CIFPrice = (select top 1 P1.CIFPrice from TProduct_CIFPrice AS P1 where P1.ProductID = S.ProductID AND S.InvoiceDate between P1.BeginDate and P1.EndDate Order by P1.EndDate Desc)
//                                            from TSalling as S where S.InvoiceDate > {0:yyyy-MM-dd}", DateTime.Now.AddMonths(-3));

            //db.ConnectAndExcule(sqlUpdatePrice);
        }

        void Session_End(object sender, EventArgs e)
        {
            // Code that runs when a session ends. 
            // Note: The Session_End event is raised only when the sessionstate mode
            // is set to InProc in the Web.config file. If session mode is set to StateServer 
            // or SQLServer, the event is not raised.

        }

    }
}
