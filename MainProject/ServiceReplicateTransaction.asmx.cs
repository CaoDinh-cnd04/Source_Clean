using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using MainProject.BLC;

namespace MainProject
{
    /// <summary>
    /// Summary description for ServiceReplicateTransaction
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class ServiceReplicateTransaction : System.Web.Services.WebService
    {
        //ReplicateTransaction replicate = new ReplicateTransaction();

        //[WebMethod]
        //public void CreateTransaction()
        //{
        //    replicate.CreateTransaction();
        //}

        //[WebMethod]
        //public void DropTransaction()
        //{
        //    replicate.DropTransaction();
        //}

        //[WebMethod]
        //public string CheckStatusTransaction()
        //{
        //    return replicate.CheckStatusTransaction();
        //}
    }
}
