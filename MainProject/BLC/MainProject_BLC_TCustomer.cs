using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using System.Data;

namespace MainProject.BLC
{
    public class MainProject_BLC_TCustomer
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TCustomer()
        {
            da = new MainProjectEntities();
        }

        public TCustomer GetTCustomer_byId(long CustomerID)
        {
            return da.TCustomers.FirstOrDefault(p => p.CustomerID == CustomerID);
        }

        public IList<TCustomer> GetTCustomer_byCusName(string Cusname)
        {
            return da.TCustomers.Where(p => p.CustomerName.ToUpper() == Cusname.ToUpper()).ToList();
        }

        public IList<TCustomer> All_Customer()
        {
            return da.TCustomers.Where(z => z.Status == 1).OrderBy(p => p.CustomerName).ToList();
        }


        #region Report

        /// <summary>
        /// 
        /// </summary>
        /// <param name="p_page"></param>
        /// <param name="p_pageSize"></param>
        /// <param name="area_id">0 get all</param>
        /// <param name="ter_id">0 get all</param>
        /// <param name="cust_type_id">-1 get all</param>
        /// <param name="search_type">0 search all field</param>
        /// <param name="search_text"></param>
        /// <returns></returns>
        public DataSet Rows_Customer(int p_page, int p_pageSize, int source_id, int tiem_nang_id, int area_id, int ter_id, int cust_type_id, int linhvuc_id, int tinhtrang_id, int search_type, string search_text, int nhanvienchamsoc, DateTime from_date, DateTime to_date)
        {
            string sql = string.Format("[p_TCustomer_Row] {0},{1},{2},{3},{4},{5},N'{6}', {7}, {8}, {9},{10},{11},'{12:yyyy-MM-dd} 00:00','{13:yyyy-MM-dd} 23:59'",
                p_page, p_pageSize, area_id, ter_id, cust_type_id, search_type, search_text, source_id, tiem_nang_id, linhvuc_id, tinhtrang_id, nhanvienchamsoc, from_date, to_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Rows_Customer_NguoiLienHe(int p_page, int p_pageSize, int source_id, int tiem_nang_id, int area_id, int ter_id, int cust_type_id, int linhvuc_id, int tinhtrang_id, int search_type, string search_text, int nhanvienchamsoc, DateTime from_date, DateTime to_date)
        {
            string sql = string.Format("[p_TCustomer_NguoiLienHe_Rows] {0},{1},{2},{3},{4},{5},N'{6}', {7}, {8}, {9},{10},{11},'{12:yyyy-MM-dd} 00:00','{13:yyyy-MM-dd} 23:59'",
                p_page, p_pageSize, area_id, ter_id, cust_type_id, search_type, search_text, source_id, tiem_nang_id, linhvuc_id, tinhtrang_id, nhanvienchamsoc, from_date, to_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Rows_Customer_By_Name(string search_key)
        {
            DateTime from_date = Convert.ToDateTime("2016-01-01");
            DateTime to_date = Convert.ToDateTime("2099-01-01");
            return Rows_Customer(1, 1, -1, -1, 0, 0, -1, 0, -1, -1, search_key, -1, from_date, to_date);
        }


        #endregion

        #region insert
        public void Create(TCustomer ent)
        {
            da.TCustomers.Add(ent);
            da.SaveChanges();
        }
        public void Add(TCustomer ent)
        {
            var existing = da.TCustomers.FirstOrDefault(p => p.CustomerID == ent.CustomerID);
            if (existing == null)
            {
                da.TCustomers.Add(ent);
            }
            da.SaveChanges();
        }

        public int Count_Exist(string name)
        {
            string sql = string.Format("[p_TCustomer_Check_Exists] N'{0}'", name);
            return ConnectSQL.ConnectAndExculeScala_Static(sql);

            //string key_replace = "CỔ PHẦN|CÔNG TY CP|TỔNG CÔNG TY|CÔNG TY|CTY|TNHH|TRÁCH NHIỆM HỮU HẠN";
            //string[] arr = key_replace.ToLower().Split('|');
            //string name_key = name.ToLower();
            //foreach(string item in arr)
            //{
            //    name_key = name_key.Replace(item, "");
            //}
            //return da.TCustomers.Where(p => p.CustomerName.ToLower().Contains(name_key)).Count();
        }

        public bool Check_Cust_UserName_Exists(string p_UserName)
        {
            var existing = da.TCustomers.FirstOrDefault(p => p.Login_UserName == p_UserName);
            if (existing != null)
            {
                return true;
            }
            return false;
        }


        public TCustomer Get_Cust_UserName(string p_UserName)
        {
            return  da.TCustomers.FirstOrDefault(p => p.Login_UserName == p_UserName);
        }

        #endregion

        #region Update

        public void Update()
        {
            da.SaveChanges();
        }

        #endregion

        #region delete

        public bool Delete(long CustomerID, bool remove_in_db)
        {
            var existing = da.TCustomers.FirstOrDefault(p => p.CustomerID == CustomerID);
            if (remove_in_db)
            {
                var list1 = da.TCustomer_NguoiLienLac.Where(p => p.CustomerID == CustomerID).ToList();
                foreach(var item in list1)
                    da.TCustomer_NguoiLienLac.Remove(item);

                var list2 = da.TCustomer_NhatKyLamViec.Where(p => p.CustomerID == CustomerID).ToList();
                foreach (var item2 in list2)
                    da.TCustomer_NhatKyLamViec.Remove(item2);

                var list3 = da.A_HocVien.Where(p => p.CustomerID == CustomerID).ToList();
                foreach (var item3 in list3)
                    da.A_HocVien.Remove(item3);

                da.TCustomers.Remove(existing);
            }
            else
                existing.Status = 3;
            da.SaveChanges();

            return true;

        }

        #endregion

        #region Nguoi Lien Lac

        public IList<TCustomer_NguoiLienLac> Nguoi_Lien_Lac_Rows(int Customer_ID)
        {
            return da.TCustomer_NguoiLienLac.Where(p => p.CustomerID == Customer_ID).OrderByDescending(p => p.Create_Date).ToList();
        }

        public TCustomer_NguoiLienLac Nguoi_Lien_Lac_Row(long ID)
        {
            return da.TCustomer_NguoiLienLac.FirstOrDefault(p => p.ID == ID);
        }

        public bool Nguoi_Lien_Lac_Delete(long ID)
        {
            var existing = da.TCustomer_NguoiLienLac.FirstOrDefault(p => p.ID == ID);
            if (existing != null)
            {
                da.TCustomer_NguoiLienLac.Remove(existing);
                da.SaveChanges();
            }
            return true;

        }

        public bool Nguoi_Lien_Lac_Save(TCustomer_NguoiLienLac ent)
        {
            object entcheck = da.TCustomer_NguoiLienLac.FirstOrDefault(p => p.ID == ent.ID);
            if (entcheck == null)
                da.TCustomer_NguoiLienLac.Add(ent);
            da.SaveChanges();
            return true;
        }


        #endregion

        #region Nhat Ky Lam Viec

        public IList<TCustomer_NhatKyLamViec> Nhat_Ky_Lam_Viec_Rows(int Customer_ID, int page, int pagesize)
        {
            int skip = (page - 1) * pagesize;
            return da.TCustomer_NhatKyLamViec.Where(p => p.CustomerID == Customer_ID).OrderByDescending(p => p.Ngay).Skip(skip).Take(pagesize).ToList();
        }
        public int Nhat_Ky_Lam_Viec_Rows_count(int Customer_ID)
        {
            return da.TCustomer_NhatKyLamViec.Where(p => p.CustomerID == Customer_ID).OrderByDescending(p => p.Ngay).ToList().Count;
        }

        public TCustomer_NhatKyLamViec Nhat_Ky_Lam_Viec_Row(long ID)
        {
            return da.TCustomer_NhatKyLamViec.FirstOrDefault(p => p.ID == ID);
        }

        public void Update_Customer_Loai_KH_Tiem_Nang(TCustomer_NhatKyLamViec ent)
        {
            DateTime date = da.TCustomer_NhatKyLamViec.Where(p => p.CustomerID == ent.CustomerID).Max(p => p.Ngay);
            if (ent.Ngay == date)
            {
                TCustomer entCus = da.TCustomers.FirstOrDefault(p => p.CustomerID == ent.CustomerID);
                if (entCus != null)
                {
                    entCus.Tiem_Nang_ID = ent.Loai_KH.Value;
                    da.SaveChanges();
                }
            }
        }

        public bool Nhat_Ky_Lam_Viec_Delete(long ID)
        {
            var existing = da.TCustomer_NhatKyLamViec.FirstOrDefault(p => p.ID == ID);
            if (existing != null)
            {
                da.TCustomer_NhatKyLamViec.Remove(existing);
                da.SaveChanges();
            }
            return true;

        }

        public bool Nhat_Ky_Lam_Viec_Save(TCustomer_NhatKyLamViec ent)
        {
            object entcheck = da.TCustomer_NhatKyLamViec.FirstOrDefault(p => p.ID == ent.ID);
            if (entcheck == null)
                da.TCustomer_NhatKyLamViec.Add(ent);
            da.SaveChanges();
            return true;
        }


        #endregion

        #region Hoc Vien




        #endregion


      


    }
}