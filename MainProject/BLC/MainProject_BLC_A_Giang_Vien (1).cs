using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_A_Giang_Vien
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_A_Giang_Vien()
        {
            da = new MainProjectEntities();
        }
        public IList<A_Giang_Vien> AllA_Giang_Vien()
        {
            return da.A_Giang_Vien.ToList();
        }

        public A_Giang_Vien GetA_Giang_Vien_byId(int Giang_Vien_ID)
        {
            IList<A_Giang_Vien> list = da.A_Giang_Vien.Where(p => p.Giang_Vien_ID == Giang_Vien_ID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<A_Giang_Vien> RowsA_Giang_Vien(int p_page, int p_pageSize, string p_name)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_Giang_Vien> list = da.A_Giang_Vien.Where(z => z.Ten.Contains(p_name)).OrderByDescending(z => z.Ten).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }

        public int GetTotalRecord(string p_name)
        {
            return da.A_Giang_Vien.Where(z => z.Ten.Contains(p_name)).Count();
        }

        #region insert

        public void Create(string Ten, string Dien_Thoai, string CMND, string Tai_Khoan_Bank)
        {
            var objEnt = new A_Giang_Vien();
            objEnt.Ten = Ten;
			objEnt.Dien_Thoai = Dien_Thoai;
			objEnt.CMND = CMND;
			objEnt.Tai_Khoan_Bank = Tai_Khoan_Bank;
			objEnt.Create_Date = DateTime.Now;
			

            da.A_Giang_Vien.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(A_Giang_Vien role)
        {
            da.A_Giang_Vien.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int Giang_Vien_ID, string Ten, string Dien_Thoai, string CMND, string Tai_Khoan_Bank)
        {
            var role = new A_Giang_Vien();
            var objEnt = da.A_Giang_Vien.Where(p => p.Giang_Vien_ID == Giang_Vien_ID  ).First();
            objEnt.Ten = Ten;
			objEnt.Dien_Thoai = Dien_Thoai;
			objEnt.CMND = CMND;
			objEnt.Tai_Khoan_Bank = Tai_Khoan_Bank;
			
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int Giang_Vien_ID)
        {
            var existing = da.A_Giang_Vien.Where(p => p.Giang_Vien_ID == Giang_Vien_ID  ).ToList();
            if (existing.Count > 0)
            {
                da.A_Giang_Vien.DeleteObject(existing.First());
                da.SaveChanges();
            }
        }
        #endregion
    }
}