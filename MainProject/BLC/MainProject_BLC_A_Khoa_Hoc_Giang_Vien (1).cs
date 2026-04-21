using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_A_Khoa_Hoc_Giang_Vien
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_A_Khoa_Hoc_Giang_Vien()
        {
            da = new MainProjectEntities();
        }
        public IList<A_Khoa_Hoc_Giang_Vien> AllA_Khoa_Hoc_Giang_Vien()
        {
            return da.A_Khoa_Hoc_Giang_Vien.ToList();
        }

        public A_Khoa_Hoc_Giang_Vien GetA_Khoa_Hoc_Giang_Vien_byId(long ID)
        {
            IList<A_Khoa_Hoc_Giang_Vien> list = da.A_Khoa_Hoc_Giang_Vien.Where(p => p.ID == ID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<A_Khoa_Hoc_Giang_Vien> RowsA_Khoa_Hoc_Giang_Vien(int p_page, int p_pageSize, int p_khoa_hoc_id)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_Khoa_Hoc_Giang_Vien> list = da.A_Khoa_Hoc_Giang_Vien.Where(z => z.Khoa_Hoc_ID == p_khoa_hoc_id).OrderByDescending(z => z.ID).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }

        public int GetTotalRecord(int p_khoa_hoc_id)
        {
            return da.A_Khoa_Hoc_Giang_Vien.Where(z => z.Khoa_Hoc_ID == p_khoa_hoc_id).Count();
        }

        #region insert

        public void Create(long ID, int Giang_Vien_ID, int Khoa_Hoc_ID, decimal Giang_Phi, int Trang_Thai_Thanh_Toan, DateTime Ngay_Thanh_Toan, string Ghi_Chu, string Danh_gia_Tieu_Chi_1, string Danh_gia_Tieu_Chi_2, string Danh_gia_Tieu_Chi_3)
        {
            var objEnt = new A_Khoa_Hoc_Giang_Vien();
            objEnt.ID = ID;
			objEnt.Giang_Vien_ID = Giang_Vien_ID;
			objEnt.Khoa_Hoc_ID = Khoa_Hoc_ID;
			objEnt.Giang_Phi = Giang_Phi;
			objEnt.Trang_Thai_Thanh_Toan = Trang_Thai_Thanh_Toan;
			objEnt.Ngay_Thanh_Toan = Ngay_Thanh_Toan;
			objEnt.Ghi_Chu = Ghi_Chu;
			objEnt.Danh_gia_Tieu_Chi_1 = Danh_gia_Tieu_Chi_1;
			objEnt.Danh_gia_Tieu_Chi_2 = Danh_gia_Tieu_Chi_2;
			objEnt.Danh_gia_Tieu_Chi_3 = Danh_gia_Tieu_Chi_3;
			

            da.A_Khoa_Hoc_Giang_Vien.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(A_Khoa_Hoc_Giang_Vien role)
        {
            da.A_Khoa_Hoc_Giang_Vien.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(long ID, int Giang_Vien_ID, int Khoa_Hoc_ID, decimal Giang_Phi, int Trang_Thai_Thanh_Toan, DateTime Ngay_Thanh_Toan, string Ghi_Chu, string Danh_gia_Tieu_Chi_1, string Danh_gia_Tieu_Chi_2, string Danh_gia_Tieu_Chi_3)
        {
            var role = new A_Khoa_Hoc_Giang_Vien();
            var objEnt = da.A_Khoa_Hoc_Giang_Vien.Where(p => p.ID == ID  ).First();
            objEnt.ID = ID;
			objEnt.Giang_Vien_ID = Giang_Vien_ID;
			objEnt.Khoa_Hoc_ID = Khoa_Hoc_ID;
			objEnt.Giang_Phi = Giang_Phi;
			objEnt.Trang_Thai_Thanh_Toan = Trang_Thai_Thanh_Toan;
			objEnt.Ngay_Thanh_Toan = Ngay_Thanh_Toan;
			objEnt.Ghi_Chu = Ghi_Chu;
			objEnt.Danh_gia_Tieu_Chi_1 = Danh_gia_Tieu_Chi_1;
			objEnt.Danh_gia_Tieu_Chi_2 = Danh_gia_Tieu_Chi_2;
			objEnt.Danh_gia_Tieu_Chi_3 = Danh_gia_Tieu_Chi_3;
			
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(long ID)
        {
            var existing = da.A_Khoa_Hoc_Giang_Vien.Where(p => p.ID == ID  ).ToList();
            if (existing.Count > 0)
            {
                da.A_Khoa_Hoc_Giang_Vien.DeleteObject(existing.First());
                da.SaveChanges();
            }
        }
        #endregion
    }
}