using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TEmployeeToRep
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TEmployeeToRep()
        {
            da = new MainProjectEntities();
        }
        public IList<TEmployeeToRep> AllTEmployeeToRep()
        {
            return da.TEmployeeToReps.ToList();
        }

        public TEmployeeToRep GetTEmployeeToRep_byId(int EmployeeID, int RepID)
        {
            IList<TEmployeeToRep> list = da.TEmployeeToReps.Where(p => p.EmployeeID == EmployeeID && p.RepID == RepID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<TEmployeeToRep> RowsTEmployeeToRep(int p_page, int p_pageSize)
        {
            return null;//da.RowsTEmployeeToRep(p_page, p_pageSize).ToList();
        }

        public int GetTotalRecord()
        {
            return da.TEmployeeToReps.Count();
        }

        #region insert

        public void Create()
        {
            var objEnt = new TEmployeeToRep();
            

            da.TEmployeeToReps.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(TEmployeeToRep role)
        {
            da.TEmployeeToReps.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int RepID, int EmployeeID, DateTime FromDate, DateTime ToDate, int Status)
        {
            var role = new TEmployeeToRep();
            var objEnt = da.TEmployeeToReps.Where(p => p.EmployeeID == EmployeeID && p.RepID == RepID  ).First();
            
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int EmployeeID, int RepID)
        {
            var existing = da.TEmployeeToReps.Where(p => p.EmployeeID == EmployeeID && p.RepID == RepID  ).First();
            da.TEmployeeToReps.DeleteObject(existing);
            da.SaveChanges();
        }
        #endregion
    }
}