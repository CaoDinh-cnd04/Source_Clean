using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;

namespace MainProject.BLC
{
    public class MainProject_BLC_TCustomerType
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_TCustomerType()
        {
            da = new MainProjectEntities();
        }
        public IList<TCustomerType> AllTCustomerType()
        {
            return da.TCustomerTypes.OrderBy(z => z.CustomerTypeName).ToList();
        }

        /// <summary>
        /// Get list TCustomerType with list customer type id
        /// </summary>
        /// <param name="p_ids"></param>
        /// <returns></returns>
        public IList<TCustomerType> AllTCustomerType_With_ListID(string p_ids)
        {
            List<int> arrIDs = p_ids.Split(',').ToList().ConvertAll<int>(s => Convert.ToInt32(s));

            return da.TCustomerTypes.Where(z => arrIDs.Contains(z.CustomerTypeID)).OrderBy(z => z.CustomerTypeName).ToList();
        }

        public TCustomerType GetTCustomerType_byId(int CustomerTypeID)
        {
            IList<TCustomerType> list = da.TCustomerTypes.Where(p => p.CustomerTypeID == CustomerTypeID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public TCustomerType GetTCustomerType_byKimdoCode(string KimdoCode)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();
                IList<TCustomerType> list = context.TCustomerTypes.Where(p => p.KimDoCode.Equals(KimdoCode)).ToList();
                if (list.Count() == 0)
                    return null;
                return list.First();
            }
        }

        public TCustomerType GetTCustomerType_byZulligCode(string ZulligCode)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();
                IList<TCustomerType> list = context.TCustomerTypes.Where(p => p.ZuelligCode.Contains(ZulligCode)).ToList();
                if (list.Count() == 0)
                    return null;
                return list.First();
            }
        }

        public TCustomerType GetTCustomerType_byCode(string Code)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();
                IList<TCustomerType> list = context.TCustomerTypes.Where(p => p.Code.Contains(Code)).ToList();
                if (list.Count() == 0)
                    return null;
                return list.First();
            }
        }

        public TCustomerType GetTCustomerType_byName(string Name)
        {
            using (MainProjectEntities context = new MainProjectEntities())
            {
                context.Connection.Open();
                IList<TCustomerType> list = context.TCustomerTypes.Where(p => p.CustomerTypeID != 13 &&
                    p.CustomerTypeName.Contains(Name.Substring(0, 3))).ToList();

                if (list.Count() == 0)
                    return null;
                return list.First();
            }
        }

        public int GetTotalRecord()
        {
            return da.TCustomerTypes.Count();
        }

        #region insert

        public void Create(string CustomerTypeName, string ZuelligCode, string KimDoCode, string ServierCode)
        {
            int countCheck = da.TCustomerTypes.Where(z => z.CustomerTypeName == CustomerTypeName).ToList().Count;
            if (countCheck == 0)
            {
                var objEnt = new TCustomerType();
                objEnt.CustomerTypeName = CustomerTypeName;
                objEnt.ZuelligCode = ZuelligCode;
                objEnt.KimDoCode = KimDoCode;
                objEnt.ServierCode = ServierCode;

                da.TCustomerTypes.AddObject(objEnt);
                da.SaveChanges();
            }
            else
                PQT.API.MessageBox.Show("This name of item is exists");
        }

        public void Create(TCustomerType role)
        {
            da.TCustomerTypes.AddObject(role);
            da.SaveChanges();
        }

        #endregion

        #region Update

        public void Update(string CustomerTypeName, int ParentID, int CustomerTypeID, string ZuelligCode, string KimDoCode, string ServierCode)
        {
            var role = new TCustomerType();
            var objEnt = da.TCustomerTypes.Where(p => p.CustomerTypeID == CustomerTypeID).First();
            objEnt.CustomerTypeName = CustomerTypeName;
            objEnt.ParentID = ParentID;
            objEnt.ZuelligCode = ZuelligCode;
            objEnt.KimDoCode = KimDoCode;
            objEnt.ServierCode = ServierCode;
            da.SaveChanges();
        }

        #endregion

        #region delete

        public void Delete(int CustomerTypeID)
        {
            var existing = da.TCustomerTypes.Where(p => p.CustomerTypeID == CustomerTypeID).First();
            da.TCustomerTypes.DeleteObject(existing);
            da.SaveChanges();
        }
        #endregion
    }
}