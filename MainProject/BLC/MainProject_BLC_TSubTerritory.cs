using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TSubTerritory
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TSubTerritory()
        {
            da = new MainProjectEntities();
        }

        #region Bind list

        public IList<TSubTerritory> AllTSubTerritory()
        {
            return da.TSubTerritories.ToList();
        }

        public IList<TSubTerritory> AllTSubTerritoryByTerID(int p_terID)
        {
            return da.TSubTerritories.Where(p => p.TerID == p_terID || p_terID == 0).ToList();
        }

        #endregion

        public TSubTerritory GetTSubTerritory_byId(int SubTerID)
        {
            IList<TSubTerritory> list = da.TSubTerritories.Where(p => p.SubTerID == SubTerID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        //public IList<TSubTerritory> RowsTSubTerritory(int p_page, int p_pageSize, string strTer, string strSearch, int intSortOption, int intSortType)
        //{
        //    return da.p_TSubTerritory_Rows(p_page, p_pageSize,strTer,strSearch,intSortOption,intSortType).ToList();
        //}

        public int GetTotalRecord(string strTer, string strSearch)
        {
            return da.p_TSubTerritory_Count(strTer, strSearch).First().Value;
        }

        #region insert

        public int Create(string SubTerName, int TerID)
        {
            var objEnt = new TSubTerritory();
            objEnt.SubTerName = SubTerName;
			objEnt.TerID = TerID;
			

            da.TSubTerritories.Add(objEnt);
            da.SaveChanges();
            return objEnt.SubTerID;
        }

        public void Create(TSubTerritory role)
        {
            da.TSubTerritories.Add(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int SubTerID, string SubTerName, int TerID)
        {
            var role = new TSubTerritory();
            var objEnt = da.TSubTerritories.Where(p => p.SubTerID == SubTerID  ).First();
            objEnt.SubTerName = SubTerName;
			objEnt.TerID = TerID;
			
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int SubTerID)
        {
            try
            {
                var existing = da.TSubTerritories.Where(p => p.SubTerID == SubTerID).First();
                da.TSubTerritories.Remove(existing);


                da.SaveChanges();
            }
            catch (System.Exception ex)
            {

            }

        }
        #endregion
    }
}