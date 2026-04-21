using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TTerritory
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TTerritory()
        {
            da = new MainProjectEntities();
        }
        public IList<TTerritory> AllTTerritory()
        {
            return da.TTerritories.ToList();
        }

        public IList<TTerritory> AllTTerritoryByAreaID(int p_areaID)
        {
            return da.TTerritories.Where(p => p.AreaID == p_areaID || p_areaID == 0).OrderBy(z => z.TerName).ToList();
        }

        public TTerritory GetTTerritory_byId(int TerID)
        {
            IList<TTerritory> list = da.TTerritories.Where(p => p.TerID == TerID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TTerritory GetTTerritory_byTerName(string TerName, int AreaID)
        {
            if (AreaID == 0) return null;

            IList<TTerritory> list = da.TTerritories.Where(p => p.TerName.ToLower().Equals(TerName.ToLower()) && p.AreaID == AreaID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        //public IList<TTerritory> RowsTTerritory(int p_page, int p_pageSize, string strArea, string strSearch, int intSortOption, int intSortType)
        //{
        //    return da.p_TTerritory_Rows(p_page, p_pageSize,strArea, strSearch ,intSortOption,intSortType).ToList();
        //}

        public int GetTotalRecord(string strArea, string strSearch)
        {
            return da.p_TTerritory_Count(strArea, strSearch).First().Value;
        }

        #region insert

        public int Create(string TerName, int AreaID)
        {
            int countCheck = da.TTerritories.Where(z => z.TerName == TerName).ToList().Count;
            if (countCheck == 0)
            {
                var objEnt = new TTerritory();
                objEnt.TerName = TerName;
                objEnt.AreaID = AreaID;

                da.TTerritories.Add(objEnt);
                da.SaveChanges();

                return objEnt.TerID;
            }
            else
            {
                PQT.API.MessageBox.Show("This name of item is exists",false);
                return 0;

            }
        }

        public void Create(TTerritory role)
        {
            da.TTerritories.Add(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int TerID, string TerName, int AreaID)
        {
            var role = new TTerritory();
            var objEnt = da.TTerritories.Where(p => p.TerID == TerID).First();
            objEnt.TerName = TerName;
            objEnt.AreaID = AreaID;

            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int TerID)
        {
            if (da.TTerritories.Where(p => p.TerID == TerID).Count() > 0)
            {
                var existing = da.TTerritories.Where(p => p.TerID == TerID).First();
                da.TTerritories.Remove(existing);

                da.SaveChanges();
            }

        }
        #endregion
    }
}