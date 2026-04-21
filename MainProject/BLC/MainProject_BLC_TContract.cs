using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using System.Data;

namespace MainProject.BLC
{
    public class MainProject_BLC_TContract
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TContract()
        {
            da = new MainProjectEntities();
        }

        public TContract GetTContract_byId(int ContractID)
        {
            return da.TContracts.FirstOrDefault(p => p.ContractID == ContractID);
        }


        public IList<TContract> All_Contract()
        {
            return da.TContracts.Where(z => z.Status == 1).OrderByDescending(p => p.Create_Date).ToList();
        }

        public DataSet RowsTContract(int page, int pagesize, int contractTypeID, int userID, int areaID, int terrID, int sortOption, int sortType, int searchType, string searchText, int status)
        {
            string sql = string.Format("[p_TContract_Rows] {0},{1},{2},{3},{4},{5},{6},{7},{8},N'{9}',{10}",
                page, pagesize, contractTypeID, userID, areaID, terrID, sortOption, sortType, searchType, searchText, status);
            return (new ConnectSQL()).connect(sql);

        }
        public DataSet CurrentIdentity(string TableName)
        {
            string sql = string.Format("SELECT IDENT_CURRENT('{0}') as Number",TableName);
            return (new ConnectSQL()).connect(sql);
        }

        #region Report

        public DataSet Rows_HopDong(int p_page, int p_pageSize, int status, int search_type, string search_text)
        {
            string sql = string.Format("[p_TProduct_HopDong_Rows] {0},{1},{2},{3},N'{4}'",
                p_page, p_pageSize, status, search_type, search_text);
            return (new ConnectSQL()).connect(sql);
        }


        #endregion


        #region insert
        public void Create(TContract ent)
        {
            //da.TProduct_HopDong.Add(ent);
            //ent.CreateDate = DateTime.Now;
            da.TContracts.Add(ent);
            da.SaveChanges();
        }
        public long Add(TContract ent)
        {
            var existing = da.TContracts.FirstOrDefault(p => p.ContractID == ent.ContractID);
            if (existing == null)
                Create(ent);
            else
            {
                da.SaveChanges();
            }

            return ent.ContractID;
        }



        #endregion

        #region Update

        public void Update()
        {
            da.SaveChanges();
        }


        #endregion

        #region delete

        public bool Delete(long HopDongID, bool remove_in_db)
        {
            TContract existing = da.TContracts.FirstOrDefault(p => p.ContractID == HopDongID);
            if (existing != null)
            {
                if (remove_in_db)
                {
                    da.TContracts.Remove(existing);
                }
                else
                    existing.Status = 4;
                da.SaveChanges();
            }
            return true;

        }

        #endregion

    }
}