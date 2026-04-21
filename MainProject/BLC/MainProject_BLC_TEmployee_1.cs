using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TEmployee
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TEmployee()
        {
            da = new MainProjectEntities();
        }
        public IList<TEmployee> AllTEmployee()
        {
            return da.TEmployees.ToList();
        }

        public TEmployee GetTEmployee_byId(int EmployeeID)
        {
            IList<TEmployee> list = da.TEmployees.Where(p => p.EmployeeID == EmployeeID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<TEmployee> RowsTEmployee(int p_page, int p_pageSize)
        {
            return da.RowsTEmployee(p_page, p_pageSize).ToList();
        }

        public int GetTotalRecord()
        {
            return da.TEmployees.Count();
        }

        #region insert

        public void Create(string EmployeeName, string Tel, string Phone, string Address1, string Address2, int TeamID, DateTime InputingDate, int JobTitleID, int PositionID)
        {
            int countCheck = da.TEmployees.Where(z => z.EmployeeName == EmployeeName).ToList().Count;
            if (countCheck == 0)
            {
                var objEnt = new TEmployee();
                objEnt.EmployeeName = EmployeeName;
                objEnt.Tel = Tel;
                objEnt.Phone = Phone;
                objEnt.Address1 = Address1;
                objEnt.Address2 = Address2;
                objEnt.TeamID = TeamID;
                objEnt.InputingDate = InputingDate;
                objEnt.JobTitleID = JobTitleID;
                objEnt.PositionID = PositionID;


                da.TEmployees.AddObject(objEnt);
                da.SaveChanges();
            }
            else
                PhuocMinh.API.MessageBox.Show("This name of item is exists");
        }

        public void Create(TEmployee role)
        {
            da.TEmployees.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int EmployeeID, string EmployeeName, string Tel, string Phone, string Address1, string Address2, int TeamID, DateTime InputingDate, int JobTitleID, int PositionID)
        {
            var role = new TEmployee();
            var objEnt = da.TEmployees.Where(p => p.EmployeeID == EmployeeID).First();
            objEnt.EmployeeName = EmployeeName;
            objEnt.Tel = Tel;
            objEnt.Phone = Phone;
            objEnt.Address1 = Address1;
            objEnt.Address2 = Address2;
            objEnt.TeamID = TeamID;
            objEnt.InputingDate = InputingDate;
            objEnt.JobTitleID = JobTitleID;
            objEnt.PositionID = PositionID;

            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int EmployeeID)
        {
            var existing = da.TEmployees.Where(p => p.EmployeeID == EmployeeID).First();
            da.TEmployees.DeleteObject(existing);
            da.SaveChanges();
        }
        #endregion
    }
}