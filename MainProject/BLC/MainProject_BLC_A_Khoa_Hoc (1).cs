using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_A_Khoa_Hoc
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_A_Khoa_Hoc()
        {
            da = new MainProjectEntities();
        }
        public IList<A_Khoa_Hoc> AllA_Khoa_Hoc()
        {
            return da.A_Khoa_Hoc.ToList();
        }

        public A_Khoa_Hoc GetA_Khoa_Hoc_byId(int Khoa_Hoc_ID)
        {
            IList<A_Khoa_Hoc> list = da.A_Khoa_Hoc.Where(p => p.Khoa_Hoc_ID == Khoa_Hoc_ID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<A_Khoa_Hoc> RowsA_Khoa_Hoc(int p_page, int p_pageSize, string p_ma_khoa_hoc)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_Khoa_Hoc> list = da.A_Khoa_Hoc.Where(z => z.Ma_Khoa_Hoc.Contains(p_ma_khoa_hoc)).OrderByDescending(z => z.Ngay_Khai_Giang).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }

        public int GetTotalRecord(string p_ma_khoa_hoc)
        {
            return da.A_Khoa_Hoc.Where(z => z.Ma_Khoa_Hoc.Contains(p_ma_khoa_hoc)).Count();
        }

        #region insert

        public void Create()
        {
            var objEnt = new A_Khoa_Hoc();
            

            da.A_Khoa_Hoc.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(A_Khoa_Hoc role)
        {
            da.A_Khoa_Hoc.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int Khoa_Hoc_ID, int Loai, string Ten_Chuong_Trinh, string Ten_Viet_Tat, string Thoi_Gian_P, DateTime Ngay_Khai_Giang, DateTime Ngay_Ket_Thuc, string Ma_Khoa_Hoc, int Tinh_Trang, string Thoi_Luong, string Thoi_Gian_Hoc_I, string Dia_Diem_Hoc_I, string Thoi_Luong_Ho_Tro_I, string Dia_Chi_Hoc_I, decimal Gia_Tri, decimal Gia_Tri_Uu_Dai_P, decimal Gia_Tri_Dac_Biet_P1, decimal Gia_Tri_Dac_Biet_P2, decimal Gia_Tri_Dac_Biet_P3, int Nguoi_Tao, int Nguoi_Sua, DateTime Create_Date, DateTime Update_Date)
        {
            var role = new A_Khoa_Hoc();
            var objEnt = da.A_Khoa_Hoc.Where(p => p.Khoa_Hoc_ID == Khoa_Hoc_ID  ).First();
            
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int Khoa_Hoc_ID)
        {
            var existing = da.A_Khoa_Hoc.Where(p => p.Khoa_Hoc_ID == Khoa_Hoc_ID  ).ToList();
            if (existing.Count > 0)
            {
                da.A_Khoa_Hoc.DeleteObject(existing.First());
                da.SaveChanges();
            }
        }
        #endregion
    }
}