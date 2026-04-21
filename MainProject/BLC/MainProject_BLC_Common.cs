using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using PQT.API;
using System.Data;

namespace MainProject.BLC
{
    public class MainProject_BLC_Common
    {
        private MainProjectEntities da = null;
        public MainProject_BLC_Common()
        {
            da = new MainProjectEntities();
        }

        public DataSet Notes_Monthly_By_Visit_Report(int type, int region_id, int sector_id, DateTime start_date, DateTime end_date)
        {
            string sql = string.Format(@"[iSmart_Notes_Monthly_By_Visit_Report] @region_id = {0}, @sector_id = {1}, @dStart='{2:yyyy-MM-dd} 00:00', @dend='{3:yyyy-MM-dd} 23:59', @type={4}"
                , region_id, sector_id, start_date, end_date, type);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Notes_Monthly_By_AM_Report(int region_id, DateTime start_date, DateTime end_date)
        {
            string sql = string.Format(@"[iSmart_Notes_By_Area_Manager_Report] @region_id = {0}, @dStart='{1:yyyy-MM-dd} 00:00', @dend='{2:yyyy-MM-dd} 23:59'"
                , region_id,  start_date, end_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Notes_Report_Monthly_Notes_PER_SF_Report(DateTime start_date, DateTime end_date)
        {
            string sql = string.Format(@"[iSmart_Notes_Monthly_Per_SF_Report] @dStart='{0:yyyy-MM-dd}', @dend='{1:yyyy-MM-dd}'"
                , start_date, end_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Notes_Report_Note_Detail(int page, int pagesize, int type, int region_id, int sector_id, int product_id, DateTime start_date, DateTime end_date, int search_type, string search_text)
        {
            string sql = string.Format(@"[iSmart_Notes_Comment_Report] @intPage={0}, @intPageSize={1}, @intType={2}, @region_id={3}, @sector_id={4}, @product_id={5},
                    @dStart='{6:yyyy-MM-dd}', @dend='{7:yyyy-MM-dd}', @search_type={8}, @search_text=N'{9}'"
                , page, pagesize, type, region_id, sector_id, product_id, start_date, end_date, search_type, search_text);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Sync_Report(int type, int region_id, string sector, DateTime start_date, DateTime end_date)
        {
            if (sector == "ALL")
                sector = "";
            string sql = string.Format(@"[iSmart_Sync_Monthly_Report] @type_id={0}, @region_id={1}, @sector='{2}', 
                    @dstart='{3:yyyy-MM-dd}', @dEnd='{4:yyyy-MM-dd 23:59}'"
                , type, region_id, sector, start_date, end_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Notes_Report_Who_Take_Notes_Report(DateTime start_date, DateTime end_date, int region_id)
        {
            string sql = string.Format(@"[iSmart_Notes_Who_Take_Notes_Report] @dStart='{0:yyyy-MM-dd}', @dend='{1:yyyy-MM-dd}', @region_id={2}"
                , start_date, end_date, region_id);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Dual_Call_Time_Spent_Report(int AM_id, DateTime start_date, DateTime end_date)
        {
            string sql = string.Format(@"[iSmart_Dual_Call_Time_Spent_Report] @AM_id = {0}, @start_month='{1:yyyy-MM-dd} 00:01', @end_month='{2:yyyy-MM-dd} 23:59'"
                , AM_id, start_date, end_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Activity_AM_Time_Spent_Per_Activity_Report(int region_id, int sector_id, DateTime start_date, DateTime end_date)
        {
            string sql = string.Format(@"[iSmart_Activity_AM_Time_Spent_Report] @region_id = {0}, @sector_id = {1}, @dStart='{2:yyyy-MM-dd} 00:00', @dend='{3:yyyy-MM-dd} 23:59'"
                , region_id, sector_id, start_date, end_date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet AM_Get(int AM_id, DateTime date)
        {
            string sql = string.Format(@"[iSmart_Get_AM_With_Date_Rows] @AM_id = {0}, @date='{1:yyyy-MM-dd}'", AM_id, date);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet AM_Get_ALL(int AM_id)
        {
            string sql = string.Format(@"[iSmart_Get_AM_Rows] @AM_id = {0}", AM_id);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Notes_Report_Detail_No_Of_Notes_Popup(int rep_id, int region_id, int sector_id, int product_id, DateTime start_date, DateTime end_date, int search_type, string search_text)
        {
            string sql = string.Format(@"[iSmart_Notes_Comment_Popup_Report] @rep_id={0}, @region_id={1}, @sector_id={2}, @product_id={3},  @dStart='{4:yyyy-MM-dd}', @dend='{5:yyyy-MM-dd}', @search_type={6}, @search_text=N'{7}'"
                , rep_id, region_id, sector_id, product_id, start_date, end_date, search_type, search_text);
            return (new ConnectSQL()).connect(sql);
        }



        public string AM_Get_Name_By_Sector_ID(int sector_id)
        {
            string sql = string.Format(@"select top 1 AM.[NAME OF AM] from AM where AM.Sector_ID = {0}", sector_id);
            return (new ConnectSQL()).connect(sql).Tables[0].Rows[0][0].ToString();
        }

        public string Get_Sector_By_AM_ID(int am_id)
        {
            string sql = string.Format(@"select top 1 AM.Sector from AM where AM.AM_id = {0}", am_id);
            return (new ConnectSQL()).connect(sql).Tables[0].Rows[0][0].ToString();
        }

        /// <summary>
        /// Region_Get
        /// </summary>
        /// <param name="region_id">-1 get all</param>
        /// <param name="Permission_RegionIDs">'' get all</param>
        /// <returns></returns>
        public DataSet Region_Get(int region_id, string Permission_RegionIDs)
        {
            string sql = string.Format(@"[iSmart_Get_Region_Rows] @region_id = {0}, @Permission_RegionIDs='{1}'", region_id, Permission_RegionIDs.Trim(','));
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Region_Get_All(int region_id, string Permission_RegionIDs)
        {
            string sql = string.Format(@"[iSmart_Get_Region_Rows] @region_id = {0}, @Permission_RegionIDs='{1}', @view_nation=1", region_id, Permission_RegionIDs.Trim(','));
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Product_Get()
        {
            string sql = string.Format(@"[iSmart_Get_Product_Rows]");
            return (new ConnectSQL()).connect(sql);
        }

        /// <summary>
        /// Sector_Get
        /// </summary>
        /// <param name="region_ids">'' get all</param>
        /// <param name="sector_id">-1 get all</param>
        /// <param name="Permission_SectorIDs">'' get all</param>
        /// <returns></returns>
        public DataSet Sector_Get(string @region_ids, int sector_id, string Permission_SectorIDs)
        {
            if (@region_ids == "-1") @region_ids = "";
            string sql = string.Format(@"[iSmart_Get_Sector_Rows] @region_ids = '{0}', @sector_id = {1}, @Permission_SectorIDs='{2}'", @region_ids, sector_id, Permission_SectorIDs.Trim(','));
            return (new ConnectSQL()).connect(sql);
        }

        public IList<regionTemp> AllTRegionTemp()
        {
            var listregion = Region_Get_All(-1, "");

            IList<regionTemp> listtemp = new List<regionTemp>();
            foreach (DataRow item in listregion.Tables[0].Rows)
            {
                listtemp.Add(new regionTemp() { RegionID = Convert.ToInt32(item["SEC_IDCUSTOM"]), RegionName = item["SEC_SHORTNAME"].ToString() });
            }

            return listtemp;
        }

        public IList<sectorTemp> AllTSectorTemp()
        {
            var listregion = Sector_Get("", -1, "");

            IList<sectorTemp> listtemp = new List<sectorTemp>();
            foreach (DataRow item in listregion.Tables[0].Rows)
            {
                listtemp.Add(new sectorTemp() { SectorID = Convert.ToInt32(item["SEC_IDCUSTOM"]), SectorName = item["SEC_SHORTNAME"].ToString() });
            }

            return listtemp;
        }

        #region Log Visit
        public void Log_Visit_Create(string report_key, int user_id)
        {
            string sql = string.Format(@"[p_TLogVisit_Create] @report_key = '{0}', @user_id={1}", report_key, user_id);
            (new ConnectSQL()).ConnectAndExcule(sql);
        }

        public DataSet Log_Visit_Who_Visit(int page, int pagesize, DateTime start_date, DateTime end_date, int search_type, string search_text)
        {
            string sql = string.Format(@"[iSmart_Statistics_Who_Visit_Report] @intPage={0}, @intPageSize={1}, 
                    @dStart='{2:yyyy-MM-dd 00:00:00}', @dend='{3:yyyy-MM-dd 23:59:59}', @search_type={4}, @search_text=N'{5}'"
                , page, pagesize, start_date, end_date, search_type, search_text);
            return (new ConnectSQL()).connect(sql);
        }

        public DataSet Log_Visit_Visit_Report_Detail(DateTime start_date, DateTime end_date, int user_id)
        {
            string sql = string.Format(@"[iSmart_Statistics_Visit_Report_Detail_Report] @dStart='{0:yyyy-MM-dd}', @dend='{1:yyyy-MM-dd}', @user_id={2}"
                , start_date, end_date, user_id);
            return (new ConnectSQL()).connect(sql);
        }

        
        #endregion
    }
}