using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TProduct_CIFPrice_1
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TProduct_CIFPrice_1()
        {
            da = new MainProjectEntities();
        }
        public IList<TProduct_CIFPrice> AllTProduct_CIFPrice()
        {
            return da.TProduct_CIFPrice.ToList();
        }

        public TProduct_CIFPrice GetTProduct_CIFPrice_byId(DateTime BeginDate, DateTime EndDate, int ProductID)
        {
            IList<TProduct_CIFPrice> list = da.TProduct_CIFPrice.Where(p => p.BeginDate == BeginDate && p.EndDate == EndDate && p.ProductID == ProductID  ).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public IList<TProduct_CIFPrice> RowsTProduct_CIFPrice(int p_page, int p_pageSize)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<TProduct_CIFPrice> list = da.TProduct_CIFPrice.OrderByDescending(z => z.BeginDate).Skip(preCount).Take(p_pageSize).ToList();
            return list;
        }


        public int GetTotalRecord()
        {
            return da.TProduct_CIFPrice.Count();
        }

        #region insert

        public void Create()
        {
            var objEnt = new TProduct_CIFPrice();
            

            da.TProduct_CIFPrice.AddObject(objEnt);
            da.SaveChanges();
        }

        public void Create(TProduct_CIFPrice role)
        {
            da.TProduct_CIFPrice.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(int ProductID, float CIFPrice, DateTime BeginDate, DateTime EndDate)
        {
            var role = new TProduct_CIFPrice();
            var objEnt = da.TProduct_CIFPrice.Where(p => p.BeginDate == BeginDate && p.EndDate == EndDate && p.ProductID == ProductID  ).First();
            
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(DateTime BeginDate, DateTime EndDate, int ProductID)
        {
            var existing = da.TProduct_CIFPrice.Where(p => p.BeginDate == BeginDate && p.EndDate == EndDate && p.ProductID == ProductID  ).First();
            da.TProduct_CIFPrice.DeleteObject(existing);
            da.SaveChanges();
        }
        #endregion
    }
}