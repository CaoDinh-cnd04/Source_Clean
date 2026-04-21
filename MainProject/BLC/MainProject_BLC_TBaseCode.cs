using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TBaseCode
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TBaseCode()
        {
            da = new MainProjectEntities();
        }

        public IList<TBaseCode> All_BaseCode(int GroupID)
        {
            return da.TBaseCodes.Where(p => p.GroupID == GroupID).OrderBy(z => z.SortOrder).ThenBy(z => z.Name).ToList();
        }

        public IList<TBaseCode> All_BaseCode_By_Group_Keyword(string keyword)
        {
            TGroupBaseCode entGroup = da.TGroupBaseCodes.FirstOrDefault(p => p.KeyWord == keyword);
            if (entGroup != null)
            {
                return da.TBaseCodes.Where(p => p.GroupID == entGroup.GroupID).OrderBy(z => z.SortOrder).ThenBy(z => z.Name).ToList();
            }
            return null;
        }

        public TBaseCode GetBaseCode_byId(int BaseID)
        {
            return da.TBaseCodes.FirstOrDefault(p => p.BaseID == BaseID);
        }

        public string GetBaseCode_Name_byId(int BaseID)
        {
            var obj = da.TBaseCodes.FirstOrDefault(p => p.BaseID == BaseID);
            return obj != null ? obj.Name : "";
        }

        public TGroupBaseCode GetGroupBaseCode_byId(int GroupID)
        {
            return da.TGroupBaseCodes.FirstOrDefault(p => p.GroupID == GroupID);
        }

        public IList<TGroupBaseCode> All_GroupBaseCode_By_ParrentID(int ParrentID)
        {
            return da.TGroupBaseCodes.Where(z => z.ParentID == ParrentID).OrderBy(z => z.SortOrder).ThenBy(z => z.Name).ToList();
        }


        #region insert

        public void Create(TBaseCode ent)
        {
            da.TBaseCodes.Add(ent);
            da.SaveChanges();
        }

        public bool Add(TBaseCode ent)
        {
            try
            {
                var exists = da.TBaseCodes.FirstOrDefault(p => p.BaseID == ent.BaseID);
                if (exists == null)
                    da.TBaseCodes.Add(ent);
                da.SaveChanges();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        public void Create_Group(TGroupBaseCode ent)
        {
            da.TGroupBaseCodes.Add(ent);
            da.SaveChanges();
        }

        public bool Add_Group(TGroupBaseCode ent)
        {
            try
            {
                var exists = da.TGroupBaseCodes.FirstOrDefault(p => p.GroupID == ent.GroupID);
                if (exists == null)
                    da.TGroupBaseCodes.Add(ent);
                da.SaveChanges();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        #endregion

        #region Update

        public void Update()
        {
            da.SaveChanges();
        }

        #endregion

        #region delete

        public bool Delete(int BaseID)
        {
            var existing = da.TBaseCodes.FirstOrDefault(p => p.BaseID == BaseID);
            if (existing != null)
            {
                da.TBaseCodes.Remove(existing);
                da.SaveChanges();
            }
            return true;
        }

        public bool Delete_Group(int GroupID)
        {
            var existing = da.TGroupBaseCodes.FirstOrDefault(p => p.GroupID == GroupID);
            if (existing != null)
            {
                IList<TBaseCode> list = All_BaseCode(GroupID);
                foreach (TBaseCode ent in list)
                {
                    da.TBaseCodes.Remove(ent);
                }
                da.TGroupBaseCodes.Remove(existing);
                da.SaveChanges();
            }
            return true;
        }

        #endregion

    }
}