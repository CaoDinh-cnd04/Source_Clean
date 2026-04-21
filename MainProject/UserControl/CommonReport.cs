using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using PQT.API;
using Telerik.WebControls;

namespace MainProject.UserControl
{
    public class CommonReport : CommonUserControl
    {

        #region Common



        public bool ShowLabelWithName
        {
            get;
            set;
        }

        public bool ShowLegend
        {
            get;
            set;
        }

        public bool ShowLabel
        {
            get;
            set;
        }

        public ChartSeriesType ChartType
        {
            get;
            set;
        }

        public ChartType CustomerChartType
        {
            get;
            set;
        }

        public DateTime FromDate
        {
            get;
            set;
        }

        public DateTime ToDate
        {
            get;
            set;
        }

        public string ChartTitle
        {
            get;
            set;
        }

        public int ReportType
        {
            get;
            set;
        }

        public int CustomerTypeID
        {
            get;
            set;
        }

        public string CustomerTypeIDs
        {
            get ;
            set;
        }

        public string ProductIDs
        {
            get;
            set;
        }

        public int ProductGroupID
        {
            get;
            set;
        }

        public int IsPromote
        {
            get;
            set;
        }

        public Report_By ReportBy
        {
            get;
            set;
        }

        #endregion

        #region GEO

        public GeoType GeoType
        {
            get;
            set;
        }

        public int GeoID
        {
            get;
            set;
        }

        public string GeoName
        {
            get;
            set;
        }

        #endregion

        #region Sector

      

        public string SectorIDs
        {
            get
                ;
            set;
        }

        public string SectorName
        {
            get;
            set;
        }


        #endregion

    }
}