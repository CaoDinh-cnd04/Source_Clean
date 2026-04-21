using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using System.Data;

namespace MainProject.BLC
{
    public class MainProject_BLC_A_HocVien
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_A_HocVien()
        {
            da = new MainProjectEntities();
        }
        public IList<A_HocVien> AllA_HocVien()
        {
            return da.A_HocVien.ToList();
        }

        public A_HocVien GetA_HocVien_byId(long Hoc_Vien_ID)
        {
            IList<A_HocVien> list = da.A_HocVien.Where(p => p.Hoc_Vien_ID == Hoc_Vien_ID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<A_HocVien> RowsA_HocVien(int p_page, int p_pageSize, string p_name)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_HocVien> list = da.A_HocVien.Where(z => z.Ten.Contains(p_name)).OrderByDescending(z => z.Ten).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }
        public DataSet RowsA_HocVien_Search(int p_page, int p_pageSize, string search_text, int is_public, int public_id, int status, int staff_id, int search_type, DateTime from_date, DateTime to_date)
        {
            string sql = string.Format(@"[A_Hoc_Vien_Rows_Search] @intPage={0}, @intPageSize={1}, @search_text='{2}', @is_public={3}, @public_id={4}, @status={5}, @staff_id={6}, @search_type={7}, @from_date='{8:yyyy-MM-dd} 00:00', @to_date='{9:yyyy-MM-dd} 23:59'",
              p_page, p_pageSize, search_text, is_public, public_id, status, staff_id, search_type, from_date, to_date);
            return (new ConnectSQL()).connect(sql);
        }
        public IList<A_HocVien> RowsA_HocVien_ByCustomer(int p_page, int p_pageSize, int cusID)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_HocVien> list = da.A_HocVien.Where(z => z.CustomerID == cusID).OrderByDescending(z => z.Ten).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }
        public DataSet RowsA_HocVien_ByKhoaHoc(int p_page, int p_pageSize, int KhoaHocID)
        {
            string sql = string.Format(@"[A_Hoc_Vien_Rows_ByKhoaHoc] {0},{1}, @khoahocid={2}",
              p_page, p_pageSize, KhoaHocID);
            return (new ConnectSQL()).connect(sql);
        }

        public int GetTotalRecord(string p_name)
        {
            return da.A_HocVien.Where(z => z.Ten.Contains(p_name)).Count();
        }
        public int GetTotalRecord_byCusID(int p_cusID)
        {
            return da.A_HocVien.Where(z => z.CustomerID == p_cusID).Count();
        }

        #region insert

        public void Create(string Ten, int Chuc_Vu, string Di_Dong, string Email, string Email2, DateTime Birthday, int gender, int Nguoi_Tao, long CustomerID, DateTime Create_Date)
        {
            var objEnt = new A_HocVien();
            objEnt.Ten = Ten;
            objEnt.Chuc_Vu = Chuc_Vu;
            objEnt.Di_Dong = Di_Dong;
            objEnt.Email = Email;
            objEnt.Nguoi_Tao = Nguoi_Tao;
            objEnt.CustomerID = CustomerID;
            objEnt.Create_Date = Create_Date;
            objEnt.Email2 = Email2;
            objEnt.Birthday = Birthday;
            objEnt.Gender = gender;


            da.A_HocVien.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(A_HocVien role)
        {
            da.A_HocVien.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(long Hoc_Vien_ID, string Ten, int Chuc_Vu, string Di_Dong, string Email, string Email2, DateTime Birthday, int gender, int Nguoi_Tao, long CustomerID, DateTime Create_Date)
        {
            var role = new A_HocVien();
            var objEnt = da.A_HocVien.Where(p => p.Hoc_Vien_ID == Hoc_Vien_ID).First();
            objEnt.Ten = Ten;
            objEnt.Chuc_Vu = Chuc_Vu;
            objEnt.Di_Dong = Di_Dong;
            objEnt.Email = Email;
            objEnt.Nguoi_Tao = Nguoi_Tao;
            objEnt.CustomerID = CustomerID;
            objEnt.Create_Date = Create_Date;
            objEnt.Email2 = Email2;
            objEnt.Birthday = Birthday;
            objEnt.Gender = gender;

            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(long Hoc_Vien_ID)
        {
            var existing = da.A_HocVien.Where(p => p.Hoc_Vien_ID == Hoc_Vien_ID).ToList();
            if (existing.Count > 0)
            {
                da.A_HocVien.DeleteObject(existing.First());
                da.SaveChanges();
            }
        }
        #endregion
    }
}