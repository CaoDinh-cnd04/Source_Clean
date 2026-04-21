using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TArea
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TArea()
        {
            da = new MainProjectEntities();
        }
        public IList<TArea> GetTArea_ByRegionID(int RegionID)
        {
            if (RegionID == -1)
                return da.TAreas.Where(z => z.Status != 3).OrderBy(z => z.AreaName).ToList();
            return da.TAreas.Where(p => p.RegionID == RegionID && p.Status != 3).OrderBy(z => z.AreaName).ToList();
        }

        public IList<TArea> All_Area()
        {
            return da.TAreas.Where(p => p.Status != 3).ToList();
        }

        public TArea GetTArea_byId(int AreaID)
        {
            IList<TArea> list = da.TAreas.Where(p => p.AreaID == AreaID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TArea GetTArea_byAreaName(string AreaName)
        {
            IList<TArea> list = da.TAreas.Where(p => p.AreaName.ToLower().Equals(AreaName.ToLower()) && p.Status != 3).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public int Get_AreaID_byAreaName(string AreaName)
        {

            IList<TArea> list = da.TAreas.Where(p => p.AreaName.ToLower().Equals(AreaName.ToLower()) && p.Status != 3).ToList();
            if (list.Count() == 0)
                return 0;
            return list.First().AreaID;
        }

        public int GetTotalRecord()
        {
            return da.TAreas.Count();
        }

        #region insert

        public int Create(string AreaName, int RegionID, int SortOrder, int Status)
        {
            int countCheck = da.TAreas.Where(z => z.AreaName == AreaName).ToList().Count;
            if (countCheck == 0)
            {
                var objEnt = new TArea();
                objEnt.AreaName = AreaName;
                objEnt.RegionID = RegionID;
                objEnt.SortOrder = SortOrder;
                objEnt.Status = Status;


                da.TAreas.Add(objEnt);
                da.SaveChanges();
                return objEnt.AreaID;
            }
            else
            {
                PQT.API.MessageBox.Show("This name of item is exists", false);
                return 0;
            }
        }

        public void Create(TArea role)
        {
            da.TAreas.Add(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int AreaID, string AreaName, int RegionID, int SortOrder, int Status)
        {
            var role = new TArea();
            var objEnt = da.TAreas.Where(p => p.AreaID == AreaID).First();
            objEnt.AreaName = AreaName;
            objEnt.RegionID = RegionID;
            objEnt.SortOrder = SortOrder;
            objEnt.Status = Status;

            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int AreaID)
        {
            var existing = da.TAreas.Where(p => p.AreaID == AreaID).First();
            //da.TAreas.Remove(existing);
            existing.Status = Convert.ToInt32(CommonStatus.Delete);

            da.SaveChanges();
        }
        #endregion

        public IList<TArea> AllTAreaByRegionListID(string p_regionListID)
        {
            IList<TArea> list = da.TAreas.ToList();
            return list.Where(p => (p_regionListID.Contains(p.RegionID.ToString() + ",")) && p.Status != 3).OrderBy(z => z.AreaName).ToList();
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="p_regionID">0 get all area</param>
        /// <returns></returns>
        public IList<TArea> AllTAreaByRegionID(int p_regionID)
        {
            return da.TAreas.Where(p => (p.RegionID == p_regionID || p_regionID == 0) && p.Status != 3).OrderBy(z=>z.AreaName).ToList();
        }

        public IList<TArea> AllTAreaByRegionID_With_ALL(int p_regionID)
        {
            var list = da.TAreas.Where(p => (p.RegionID == p_regionID || p_regionID == 0) && p.Status != 3).OrderBy(z => z.AreaName).ToList();
            list.Insert(0, new TArea() { AreaID = 0, AreaName = "ALL" });
            return list;
        }

        #region Count
        public int Area_Count(int intRegion, int intStatus, string strKeyWord)
        {
            return da.Area_Count(intRegion, intStatus, strKeyWord).First().Value;
        }
        #endregion
    }
}