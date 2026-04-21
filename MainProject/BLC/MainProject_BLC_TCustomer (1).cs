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
        public DataSet Rows_Customer(int p_page, int p_pageSize, int source_id, int tiem_nang_id, int area_id, int ter_id, int cust_type_id, int search_type, string search_text)
        {
            string sql = string.Format("[p_TCustomer_Row] {0},{1},{2},{3},{4},{5},N'{6}', {7}, {8}",
                p_page, p_pageSize, area_id, ter_id, cust_type_id, search_type, search_text, source_id, tiem_nang_id);
            return (new ConnectSQL()).connect(sql);
        }


        #endregion

        #region insert
        public void Create(TCustomer ent)
        {
            da.TCustomers.AddObject(ent);
            da.SaveChanges();
        }
        public void Add(TCustomer ent)
        {
            var existing = da.TCustomers.FirstOrDefault(p => p.CustomerID == ent.CustomerID);
            if (existing == null)
            {
                da.TCustomers.AddObject(ent);
            }
            da.SaveChanges();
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
                da.TCustomers.DeleteObject(existing);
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
            return da.TCustomer_NguoiLienLac.SingleOrDefault(p => p.ID == ID);
        }

        public bool Nguoi_Lien_Lac_Delete(long ID)
        {
            var existing = da.TCustomer_NguoiLienLac.FirstOrDefault(p => p.ID == ID);
            if (existing != null)
            {
                da.TCustomer_NguoiLienLac.DeleteObject(existing);
                da.SaveChanges();
            }
            return true;

        }

        public bool Nguoi_Lien_Lac_Save(TCustomer_NguoiLienLac ent)
        {
            object entcheck = da.TCustomer_NguoiLienLac.SingleOrDefault(p => p.ID == ent.ID);
            if (entcheck == null)
                da.TCustomer_NguoiLienLac.AddObject(ent);
            da.SaveChanges();
            return true;
        }


        #endregion

    }
}