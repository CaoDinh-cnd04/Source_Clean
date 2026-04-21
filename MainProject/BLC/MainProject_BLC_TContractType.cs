using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using System.Data;

namespace MainProject.BLC
{
    public class MainProject_BLC_TContractType
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TContractType()
        {
            da = new MainProjectEntities();
        }

        public TContractType GetTContractType_byId(int HopDongID)
        {
            return da.TContractTypes.FirstOrDefault(p => p.Contract_Type_ID == HopDongID);
        }


        public IList<TContractType> All_ContractType()
        {
            return da.TContractTypes.OrderBy(p => p.Sort_Order).ToList();
        }


        #region insert
        public void Create(TContractType ent)
        {
            //da.TProduct_HopDong.Add(ent);
            da.TContractTypes.Add(ent);
            da.SaveChanges();
        }

        public long Add(TContractType ent)
        {
            var existing = da.TContractTypes.FirstOrDefault(p => p.Contract_Type_ID == ent.Contract_Type_ID);
            if (existing == null)
                Create(ent);
            else
            {
                da.SaveChanges();
            }

            return ent.Contract_Type_ID;
        }

        #endregion

        #region Update

        public void Update()
        {
            da.SaveChanges();
        }

        public void Update_TContractType(TContractType ent)
        {
            var existing = da.TContractTypes.FirstOrDefault(p => p.Contract_Type_ID == ent.Contract_Type_ID);
            if (existing != null)
            {
                existing.Contract_Type_Name = ent.Contract_Type_Name;
                existing.Sort_Order = ent.Sort_Order;
                existing.Option_1 = ent.Option_1;
                existing.Option_2 = ent.Option_2;
                da.SaveChanges();

            }
            else {
               Add_TContractType(ent);
            }
        }


        public void Add_TContractType(TContractType ent)
        {
               da.TContractTypes.Add(ent);
               da.SaveChanges();
        }


        #endregion

        #region delete

        public bool Delete(int contract_Type_ID)
        {
            TContractType existing = da.TContractTypes.FirstOrDefault(p => p.Contract_Type_ID == contract_Type_ID);

            da.TContractTypes.Remove(existing);
            da.SaveChanges();

            return true;

        }

        #endregion

    }
}