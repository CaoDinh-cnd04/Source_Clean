using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using PQT.API;

namespace MainProject.BLC
{
    public class MainProject_BLC_TRegion
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TRegion()
        {
            da = new MainProjectEntities();
        }
        public IList<TRegion> AllTRegion()
        {
            return da.TRegions.ToList();
        }

        public IList<regionTemp> AllTRegionTemp()
        {
            var listregion = AllParentRegion();

            IList<regionTemp> listtemp = new List<regionTemp>();
            foreach (var item in listregion)
            {
                listtemp.Add(new regionTemp() { RegionID = item.RegionID, RegionName = item.RegionName });
            }

            return listtemp;
        }

        public TRegion GetTRegion_byRegionName(string RegionName)
        {
            IList<TRegion> list = da.TRegions.Where(p => p.RegionName == RegionName && p.Status != (int)CommonStatus.Delete).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TRegion GetTRegion_byId(int RegionID)
        {
            IList<TRegion> list = da.TRegions.Where(p => p.RegionID == RegionID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public int Get_RegionID_By_Name(string p_regionName)
        {
            IList<TRegion> list = da.TRegions.Where(p => p.RegionName.ToLower().Replace(" ","") == p_regionName.ToLower().Replace(" ","")).ToList();
            if (list.Count() == 0)
                return 0;
            return list.First().RegionID;
        }


        public string Get_RegionName_By_ID(int p_regionID)
        {
            IList<TRegion> list = da.TRegions.Where(p => p.RegionID == p_regionID).ToList();
            if (list.Count() == 0)
                return "";
            return list.First().RegionName;
        }

        public int GetTotalRecord()
        {
            return da.TRegions.Count();
        }

        #region insert

        public void Create(string RegionName,  int SortOrder, int ParentID, int Status)
        {
            int countCheck = da.TRegions.Where(z => z.RegionName == RegionName && z.Status != (int)CommonStatus.Delete).ToList().Count;
            if (countCheck == 0)
            {
                var objEnt = new TRegion();
                objEnt.RegionName = RegionName;
                //objEnt.ParentID = ParentID;
                objEnt.SortOrder = SortOrder;
                objEnt.Status = Status;
                objEnt.ParentID = ParentID;

                da.TRegions.Add(objEnt);

                da.SaveChanges();
            }
            else
                PQT.API.MessageBox.Show("This name of item is exists",false);
        }

        
        public void Create(TRegion role)
        {
            da.TRegions.Add(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int RegionID, string RegionName, int ParentID,  int SortOrder, int Status)
        {
            var role = new TRegion();
            var objEnt = da.TRegions.Where(p => p.RegionID == RegionID).First();
            objEnt.RegionName = RegionName;
            objEnt.ParentID = ParentID;
            objEnt.SortOrder = SortOrder;
            objEnt.Status = Status;


            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int RegionID)
        {
            var existing = da.TRegions.Where(p => p.RegionID == RegionID).First();
            //da.TRegions.Remove(existing);
            existing.Status = (int)CommonStatus.Delete;

            da.SaveChanges();
        }
        #endregion

        #region

        public IList<TRegion> AllParentRegion()
        {
            return da.TRegions.Where(p => p.ParentID == 0 && p.Status == 1).ToList();
        }

        public IList<TRegion> AllParentRegionWithALL()
        {
            var list = da.TRegions.Where(p => p.ParentID == 0).ToList();
            list.Insert(0, new TRegion() { RegionID = 0, RegionName = "ALL" });
            return list;
        }

        #endregion
    }
}