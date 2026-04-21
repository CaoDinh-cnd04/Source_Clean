using System;
using System.Collections.Generic;
using System.Linq;
using MainProject.DAC;
using System.Web;

namespace MainProject.BLC
{
    public class MainProject_BLC_MapCustomer
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_MapCustomer()
        {
            da = new MainProjectEntities();
        }

        public IList<TMapCustomer> GetAll()
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();

                return context.TMapCustomers.ToList();
            }
        }

        public TCustomer GetCustomer_byOldCustomerID(string oldCustomerID, int DistributorID)
        {
            var mapcustomer = GetTMapCustomer_byOldCustomerID(oldCustomerID, DistributorID);
            if (mapcustomer == null)
                return null;
            var customer = (new MainProject_BLC_TCustomer()).GetTCustomer_byId(
                mapcustomer.CustomerID);
            if (customer == null)
                return null;
            return customer;
        }

        public TMapCustomer GetTMapCustomer_byOldCustomerID(string oldCustomerID, int DistributorID)
        {
            IList<TMapCustomer> list = new List<TMapCustomer>();
            if (DistributorID != 0)
                list = GetAll()
                    .Where(p => p.DistributorCustomerID.Equals(oldCustomerID) && p.DistributorID == DistributorID).ToList();
            else
                list = GetAll()
                        .Where(p => p.DistributorCustomerID.Equals(oldCustomerID)).ToList();

            if (list.Count() == 0)
                return null;

            return list.First();
        }

        public TMapCustomer GetTMapCustomer_byCustomerID(long CustomerID)
        {
            var list = da.TMapCustomers.Where(p => p.CustomerID != null)
                .Where(p => p.CustomerID == CustomerID);
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TMapCustomer GetTMapCustomer_byCustomerID_DistributorID(long CustomerID, int DistributorID)
        {
            var list = da.TMapCustomers.Where(p => p.CustomerID != null)
                .Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID);
            if (list.Count() == 0)
                return null;
            return list.First();
        }
    }
}