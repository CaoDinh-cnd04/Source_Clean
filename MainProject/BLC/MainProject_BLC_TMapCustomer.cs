using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TMapCustomer
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TMapCustomer()
        {
            da = new MainProjectEntities();
        }
        public IList<TMapCustomer> AllTMapCustomer()
        {
            return da.TMapCustomers.ToList();
        }

        public TMapCustomer GetTMapCustomer_byId(long CustomerID, int DistributorID)
        {
            IList<TMapCustomer> list = da.TMapCustomers.Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TMapCustomer GetTMapCustomer_byId(string DistributorCustomerID, int DistributorID)
        {
            IList<TMapCustomer> list = da.TMapCustomers.Where(p => p.DistributorCustomerID == DistributorCustomerID && p.DistributorID == DistributorID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TMapCustomer GetTMapCustomer_byId(long CustomerID)
        {
            IList<TMapCustomer> list = da.TMapCustomers.Where(p => p.CustomerID == CustomerID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<TMapCustomer> GetTMapCustomer_bycustId(long CustomerID)
        {
            return da.TMapCustomers.Where(p => p.CustomerID == CustomerID).ToList();
        }

        public IList<TMapCustomer> RowsTMapCustomer(int p_page, int p_pageSize)
        {
            return null;//da.RowsTMapCustomer(p_page, p_pageSize).ToList();
        }

        public int GetTotalRecord()
        {
            return da.TMapCustomers.Count();
        }

        #region Check Code_Servier

        public long CountDistCustID(string strPrefix)//HH0
        {
            //return da.TMapCustomers.Where(z => z.DistributorCustomerID != null).Count();
            //IList<TMapCustomer> list = da.p_TCustomer_Get_NewID(strPrefix)
            var item=da.p_TCustomer_Get_NewID(strPrefix);
            return item.First().Value;

            //var list = da.TMapCustomers.Where(p => p.DistributorCustomerID.Substring(0, strPrefix.Length - 1).Equals(strPrefix).ToList();
            //var list2 = list.Where(p => !p.DistributorCustomerID.Substring(strPrefix.Length).Equals(""));

            //var item = list2.Count() > 0 ? list2.Max(p => Convert.ToInt32(p.DistributorCustomerID.Substring(strPrefix.Length))) : 1;

            //return item;

            //return 0;
        }

        #endregion

        #region insert

        public void Create(long CustomerID, int DistributorID, string DistributorCustomerName, string DistributorCustomerID)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();

                var objEnt = new TMapCustomer();
                objEnt.CustomerID = CustomerID;
                objEnt.DistributorCustomerID = DistributorCustomerID;
                objEnt.DistributorID = DistributorID;
                objEnt.DistributorCustomerName = DistributorCustomerName;

                context.TMapCustomers.AddObject(objEnt);
                context.SaveChanges();
            }
        }

        public void Create(TMapCustomer role)
        {
            da.TMapCustomers.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(long CustomerID, int DistributorID, string DistributorCustomerID, string DistributorCustomerName)
        {
            var role = new TMapCustomer();
            var objEnt = da.TMapCustomers.Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID).First();

            objEnt.DistributorCustomerID = DistributorCustomerID;

            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int CustomerID, int DistributorID)
        {
            var existing = da.TMapCustomers.Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID).First();
            da.TMapCustomers.DeleteObject(existing);
            da.SaveChanges();
        }
        #endregion
    }
}