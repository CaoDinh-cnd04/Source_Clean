using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TMapCustomer_Name_Address
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TMapCustomer_Name_Address()
        {
            da = new MainProjectEntities();
        }
        public IList<TMapCustomer_Name_Address> AllTMapCustomer_Name_Address()
        {
            return da.TMapCustomer_Name_Address.ToList();
        }

        public TMapCustomer_Name_Address GetTMapCustomer_Name_Address_byId(long CustomerID, int DistributorID)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();
                IList<TMapCustomer_Name_Address> list = context.TMapCustomer_Name_Address
                    .Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID).ToList();

                if (list.Count() == 0)
                    return null;
                return list.First();
            }
        }

        public IList<TMapCustomer_Name_Address> RowsTMapCustomer_Name_Address(int p_page, int p_pageSize)
        {
            return null;//da.RowsTMapCustomer_Name_Address(p_page, p_pageSize).ToList();
        }

        public int GetTotalRecord()
        {
            return da.TMapCustomer_Name_Address.Count();
        }

        #region insert

        public void Create(long CustomerID, int DistributorID, string DistributorCustomerName, string DistributorCustomerAddress)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();
                var objEnt = new TMapCustomer_Name_Address();

                objEnt.DistributorID = DistributorID;
                objEnt.CustomerID = CustomerID;
                objEnt.DistributorCustomerName = DistributorCustomerName;
                objEnt.DistributorCustomerAddress = DistributorCustomerAddress;

                context.TMapCustomer_Name_Address.AddObject(objEnt);
                context.SaveChanges();
            }
        }

        public void Create(TMapCustomer_Name_Address role)
        {
            da.TMapCustomer_Name_Address.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update_NameAddress(long CustomerID, int DistributorID, string DistributorCustomerName, string DistributorCustomerAddress)
        {
            var role = new TMapCustomer_Name_Address();
            var objEnt = da.TMapCustomer_Name_Address.Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID).First();

            objEnt.DistributorCustomerName = DistributorCustomerName;
            objEnt.DistributorCustomerAddress = DistributorCustomerAddress;

            da.SaveChanges();
        }

        public void Update(long CustomerID, int DistributorID, string DistributorCustomerName, string DistributorCustomerAddress)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();

                var role = new TMapCustomer_Name_Address();
                var objEnt = GetTMapCustomer_Name_Address_byId(CustomerID, DistributorID);

                if (objEnt == null) return;

                if (objEnt.DistributorCustomerName.Equals(DistributorCustomerName) &&
                    objEnt.DistributorCustomerAddress.Equals(DistributorCustomerAddress)) return;

                objEnt.DistributorCustomerName = DistributorCustomerName;
                objEnt.DistributorCustomerAddress = DistributorCustomerAddress;

                context.SaveChanges();
            }
        }

        #endregion

        #region delete

        public void Delete(long CustomerID, int DistributorID)
        {
            var existing = da.TMapCustomer_Name_Address.Where(p => p.CustomerID == CustomerID && p.DistributorID == DistributorID).First();
            da.TMapCustomer_Name_Address.DeleteObject(existing);
            da.SaveChanges();
        }
        #endregion
    }
}