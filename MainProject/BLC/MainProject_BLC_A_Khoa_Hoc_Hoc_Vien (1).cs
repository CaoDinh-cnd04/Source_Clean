using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_A_Khoa_Hoc_Hoc_Vien
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_A_Khoa_Hoc_Hoc_Vien()
        {
            da = new MainProjectEntities();
        }
        public IList<A_Khoa_Hoc_Hoc_Vien> AllA_Khoa_Hoc_Hoc_Vien()
        {
            return da.A_Khoa_Hoc_Hoc_Vien.ToList();
        }

        public A_Khoa_Hoc_Hoc_Vien GetA_Khoa_Hoc_Hoc_Vien_byId(long ID)
        {
            IList<A_Khoa_Hoc_Hoc_Vien> list = da.A_Khoa_Hoc_Hoc_Vien.Where(p => p.ID == ID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<A_Khoa_Hoc_Hoc_Vien> RowsA_Khoa_Hoc_Hoc_Vien(int p_page, int p_pageSize, int p_khoa_hoc_id)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_Khoa_Hoc_Hoc_Vien> list = da.A_Khoa_Hoc_Hoc_Vien.Where(z => z.Khoa_Hoc_ID == p_khoa_hoc_id).OrderByDescending(z => z.ID).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }

        public int GetTotalRecord(int p_khoa_hoc_id)
        {
            return da.A_Khoa_Hoc_Hoc_Vien.Where(z => z.Khoa_Hoc_ID == p_khoa_hoc_id).Count();
        }

        #region insert

        public void Create(long ID, int Khoa_Hoc_ID, long Hoc_Vien_ID, decimal Phi_Hoc_P, int Trinh_Trang_Dong_Phi_P, int Tinh_Trang_Hoc, int ID_Khoa_Hoc_Chuyen_P, int Nhan_Vien_Tu_Van)
        {
            var objEnt = new A_Khoa_Hoc_Hoc_Vien();
            objEnt.ID = ID;
			objEnt.Khoa_Hoc_ID = Khoa_Hoc_ID;
			objEnt.Hoc_Vien_ID = Hoc_Vien_ID;
			objEnt.Phi_Hoc_P = Phi_Hoc_P;
			objEnt.Trinh_Trang_Dong_Phi_P = Trinh_Trang_Dong_Phi_P;
			objEnt.Tinh_Trang_Hoc = Tinh_Trang_Hoc;
			objEnt.ID_Khoa_Hoc_Chuyen_P = ID_Khoa_Hoc_Chuyen_P;
			objEnt.Nhan_Vien_Tu_Van = Nhan_Vien_Tu_Van;
			

            da.A_Khoa_Hoc_Hoc_Vien.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(A_Khoa_Hoc_Hoc_Vien role)
        {
            da.A_Khoa_Hoc_Hoc_Vien.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(long ID, int Khoa_Hoc_ID, long Hoc_Vien_ID, decimal Phi_Hoc_P, int Trinh_Trang_Dong_Phi_P, int Tinh_Trang_Hoc, int ID_Khoa_Hoc_Chuyen_P, int Nhan_Vien_Tu_Van)
        {
            var role = new A_Khoa_Hoc_Hoc_Vien();
            var objEnt = da.A_Khoa_Hoc_Hoc_Vien.Where(p => p.ID == ID  ).First();
            objEnt.ID = ID;
			objEnt.Khoa_Hoc_ID = Khoa_Hoc_ID;
			objEnt.Hoc_Vien_ID = Hoc_Vien_ID;
			objEnt.Phi_Hoc_P = Phi_Hoc_P;
			objEnt.Trinh_Trang_Dong_Phi_P = Trinh_Trang_Dong_Phi_P;
			objEnt.Tinh_Trang_Hoc = Tinh_Trang_Hoc;
			objEnt.ID_Khoa_Hoc_Chuyen_P = ID_Khoa_Hoc_Chuyen_P;
			objEnt.Nhan_Vien_Tu_Van = Nhan_Vien_Tu_Van;
			
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(long ID)
        {
            var existing = da.A_Khoa_Hoc_Hoc_Vien.Where(p => p.ID == ID  ).ToList();
            if (existing.Count > 0)
            {
                da.A_Khoa_Hoc_Hoc_Vien.DeleteObject(existing.First());
                da.SaveChanges();
            }
        }
        #endregion
    }
}