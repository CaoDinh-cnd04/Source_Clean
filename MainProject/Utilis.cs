using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using Telerik.WebControls;
using PQT.API;
using System.Reflection;
using System.IO;

namespace MainProject
{
    public class Utilis
    {
        public string ImageToBase64(Image image, System.Drawing.Imaging.ImageFormat format)
        {
            using (MemoryStream ms = new MemoryStream())
            {
                // Convert Image to byte[]
                image.Save(ms, format);
                byte[] imageBytes = ms.ToArray();

                // Convert byte[] to Base64 String
                string base64String = Convert.ToBase64String(imageBytes);
                return base64String;
            }
        }

        public System.Drawing.Image convertImage(string imgpath)
        {
            System.Drawing.Image img = System.Drawing.Image.FromFile(@"C:\Users\Public\Pictures\Sample Pictures\Koala.jpg");
            System.IO.FileStream fs = new System.IO.FileStream(@"C:\Users\Public\Pictures\Sample Pictures\Desert.jpg", System.IO.FileMode.Open);
            img.Save(fs, System.Drawing.Imaging.ImageFormat.Jpeg);
            byte[] imageAsBytes = new byte[fs.Length];
            fs.Read(imageAsBytes, 0, imageAsBytes.Length);
            fs.Close();

            return img;
        }

        public static DataTable LINQToDataTable<T>(IEnumerable<T> varlist)
        {
            DataTable dtReturn = new DataTable();

            // column names 
            PropertyInfo[] oProps = null;

            if (varlist == null) return dtReturn;

            foreach (T rec in varlist)
            {
                // Use reflection to get property names, to create table, Only first time, others will follow 
                if (oProps == null)
                {
                    oProps = ((Type)rec.GetType()).GetProperties();
                    foreach (PropertyInfo pi in oProps)
                    {
                        Type colType = pi.PropertyType;

                        if ((colType.IsGenericType) && (colType.GetGenericTypeDefinition() == typeof(Nullable<>)))
                        {
                            colType = colType.GetGenericArguments()[0];
                        }

                        dtReturn.Columns.Add(new DataColumn(pi.Name, colType));
                    }
                }

                DataRow dr = dtReturn.NewRow();

                foreach (PropertyInfo pi in oProps)
                {
                    dr[pi.Name] = pi.GetValue(rec, null) == null ? DBNull.Value : pi.GetValue
                    (rec, null);
                }

                dtReturn.Rows.Add(dr);
            }
            return dtReturn;
        }

        public static DataTable LINQToDataTable_No_Add_Type_Column<T>(IEnumerable<T> varlist)
        {
            DataTable dtReturn = new DataTable();

            // column names 
            PropertyInfo[] oProps = null;

            if (varlist == null) return dtReturn;

            foreach (T rec in varlist)
            {
                // Use reflection to get property names, to create table, Only first time, others will follow 
                if (oProps == null)
                {
                    oProps = ((Type)rec.GetType()).GetProperties();
                    foreach (PropertyInfo pi in oProps)
                    {
                        //Type colType = pi.PropertyType;

                        //if ((colType.IsGenericType) && (colType.GetGenericTypeDefinition() == typeof(Nullable<>)))
                        //{
                        //    colType = colType.GetGenericArguments()[0];
                        //}

                        dtReturn.Columns.Add(new DataColumn(pi.Name));
                    }
                }

                DataRow dr = dtReturn.NewRow();

                foreach (PropertyInfo pi in oProps)
                {
                    dr[pi.Name] = pi.GetValue(rec, null) == null ? DBNull.Value : pi.GetValue
                    (rec, null);
                }

                dtReturn.Rows.Add(dr);
            }
            return dtReturn;
        }


        //public static DataTable ConvertToDataSet<T>(IList<T> list, String strColummns)
        //{
        //    if (list == null || list.Count <= 0)
        //    {
        //        return null;
        //    }
        //    DataTable dt = new DataTable(typeof(T).Name);
        //    DataColumn column;
        //    DataRow row;
        //    System.Reflection.PropertyInfo[] myPropertyInfo = typeof(T).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
        //    try
        //    {
        //        //if (myPropertyInfo.Count() > 0)
        //        //{
        //        //    // Create Table

        //        //}
        //        foreach (T t in list)
        //        {
        //            if (t == null)
        //            {
        //                continue;
        //            }
        //            row = dt.NewRow();
        //            for (int i = 0, j = myPropertyInfo.Length; i < j; i++)
        //            {
        //                System.Reflection.PropertyInfo pInfo = myPropertyInfo[i];
        //                string name = pInfo.Name;
        //                if (strColummns.Contains("%$" + name + "$%") && dt.Columns[name] == null)
        //                {
        //                    //column = new DataColumn(name != null ? name : "", typeof(string));
        //                    try
        //                    {
        //                        column = new DataColumn(name != null ? name : "", pInfo.PropertyType);
        //                    }
        //                    catch
        //                    {
        //                        column = new DataColumn(name != null ? name : "", typeof(string));
        //                    }
        //                    dt.Columns.Add(column);
        //                    row[name] = string.Format("{0}", pInfo.GetValue(t, null));
        //                }                       
        //            }
        //            dt.Rows.Add(row);
        //        }
        //    }
        //    catch
        //    {

        //    }
        //   return dt;
        //}

        public static DataSet ConvertToDataSet<T>(IList<T> list)
        {
            if (list == null || list.Count <= 0)
            {
                return null;
            }
            DataSet ds = new DataSet();
            DataTable dt = new DataTable(typeof(T).Name);
            DataColumn column;
            DataRow row;
            System.Reflection.PropertyInfo[] myPropertyInfo = typeof(T).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
            try
            {
                //if (myPropertyInfo.Count() > 0)
                //{
                //    // Create Table

                //}
                foreach (T t in list)
                {
                    if (t == null)
                    {
                        continue;
                    }
                    row = dt.NewRow();
                    for (int i = 0, j = myPropertyInfo.Length; i < j - 4; i++)
                    {
                        System.Reflection.PropertyInfo pInfo = myPropertyInfo[i];
                        string name = pInfo.Name;
                        if (dt.Columns[name] == null)
                        {
                            column = new DataColumn(name != null ? name : "", typeof(string));
                            //try
                            //{
                            //    column = new DataColumn(name != null ? name : "", pInfo.PropertyType);
                            //}
                            //catch
                            //{
                            //    column = new DataColumn(name != null ? name : "", typeof(string));
                            //}
                            dt.Columns.Add(column);
                        }
                        try
                        {
                            row[name] = string.Format("{0:N0}", pInfo.GetValue(t, null));
                        }
                        catch
                        {
                            row[name] = "";// string.Format("{0}", pInfo.GetValue(t, null));
                        }
                    }
                    dt.Rows.Add(row);
                }
            }
            catch
            {

            }
            ds.Tables.Add(dt);
            return ds;
        }



        public static IList<T> Device_And_SubTract_List_Data<T, T_F, T_B_F>(IList<T> list, IList<T_B_F> list_Brick_Full, IList<T_F> list_full, string listIndex, int divice_num)
        {
            if (list == null || list.Count <= 0 || list_Brick_Full == null || list_Brick_Full.Count <= 0 || list_full == null || list_full.Count <= 0)
            {
                return null;
            }

            System.Reflection.PropertyInfo[] myPropertyInfo = typeof(T).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
            System.Reflection.PropertyInfo[] myPropertyInfo_full = typeof(T_F).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
            System.Reflection.PropertyInfo[] myPropertyInfo_brick_full = typeof(T_B_F).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
            int index = 0;
            foreach (T t in list)
            {
                if (t == null)
                {
                    continue;
                }

                for (int i = 0, j = myPropertyInfo.Length; i < j; i++)
                {
                    System.Reflection.PropertyInfo pInfo = myPropertyInfo[i];
                    System.Reflection.PropertyInfo pInfo_full = myPropertyInfo_full[i];
                    System.Reflection.PropertyInfo pInfo_brick_full = myPropertyInfo_brick_full[i];
                    string name = pInfo.Name.ToLower();
                    if (listIndex.ToLower().Contains("|" + name + "|"))
                    {
                        decimal value_device = (decimal)pInfo_full.GetValue(list_full[index], null) - (decimal)pInfo_brick_full.GetValue(list_Brick_Full[index], null);
                        value_device = value_device / divice_num + (decimal)pInfo.GetValue(t, null);

                        pInfo.SetValue(list[index], value_device, null);
                    }
                }
                index++;
            }
            return list;

        }

        public static IList<T_F> Device_List_Data<T_F, T_B_F>(IList<T_B_F> list_Brick_Full, IList<T_F> list_full, string listIndex, int divice_num)
        {
            if (list_Brick_Full == null || list_Brick_Full.Count <= 0 || list_full == null || list_full.Count <= 0)
            {
                return null;
            }

            System.Reflection.PropertyInfo[] myPropertyInfo_full = typeof(T_F).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
            System.Reflection.PropertyInfo[] myPropertyInfo_brick_full = typeof(T_B_F).GetProperties(System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Instance);
            int index = 0;
            foreach (T_B_F t in list_Brick_Full)
            {
                if (t == null)
                {
                    continue;
                }

                for (int i = 0, j = myPropertyInfo_brick_full.Length; i < j; i++)
                {
                    System.Reflection.PropertyInfo pInfo_full = myPropertyInfo_full[i];
                    System.Reflection.PropertyInfo pInfo_brick_full = myPropertyInfo_brick_full[i];
                    string name = pInfo_brick_full.Name.ToLower();
                    if (listIndex.ToLower().Contains("|" + name + "|"))
                    {
                        decimal value_device = (decimal)pInfo_full.GetValue(list_full[index], null) - (decimal)pInfo_brick_full.GetValue(list_Brick_Full[index], null);
                        value_device = value_device / divice_num;

                        pInfo_full.SetValue(list_full[index], value_device, null);
                    }
                }
                index++;
            }
            return list_full;

        }

        public static int TryParseInt(object p_source)
        {
            int result = 0;
            if (p_source == DBNull.Value || p_source == null)
                return result;
            int.TryParse(p_source.ToString(), out result);
            return result;
        }
        public static int TryParseInt(object p_source, int default_value)
        {
            if (p_source == DBNull.Value || p_source == null)
                return default_value;
            int.TryParse(p_source.ToString(), out default_value);
            return default_value;
        }

        public static long TryParseLong(object p_source)
        {
            long result = 0;
            if (p_source == DBNull.Value || p_source == null)
                return result;
            long.TryParse(p_source.ToString(), out result);
            return result;
        }

        public static decimal TryParseDecimal(object p_source)
        {
            decimal result = 0;
            if (p_source == DBNull.Value || p_source == null)
                return result;
            decimal.TryParse(p_source.ToString(), out result);
            return result;
        }

        public static DateTime TryParseDate(object p_source)
        {
            DateTime result = Convert.ToDateTime("1900-01-01");
            if (p_source == DBNull.Value || p_source == null)
                return result;
            DateTime.TryParse(p_source.ToString(), out result);
            return result;
        }

        public static double TryParseDouble(object p_source)
        {
            double result = 0;
            if (p_source == DBNull.Value || p_source == null)
                return result;
            double.TryParse(p_source.ToString(), out result);
            return result;
        }

        public static bool Delete_File_By_Server_Path(string serer_file_path)
        {
            try
            {
                string physycal_path = HttpContext.Current.Server.MapPath(serer_file_path);
                if (File.Exists(physycal_path))
                    File.Delete(physycal_path);

                string[] file_name_arr = physycal_path.Split('.');

                string file_medium = file_name_arr[0] + "_mediumSize." + file_name_arr[1];
                //HttpContext.Current.Response.Write(file_medium);
                if (File.Exists(file_medium))
                    File.Delete(file_medium);
                string file_small = file_medium.Replace("_mediumSize", "_smallSize");
                if (File.Exists(file_small))
                    File.Delete(file_small);

                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        public static DataTable Add_Total_Column(DataTable p_source, int p_fromColumn)
        {
            int countColumn = p_source.Columns.Count;
            p_source.Columns.Add(new DataColumn("Total", typeof(decimal)));
            decimal total = 0;
            for (int i = 0; i < p_source.Rows.Count; i++)
            {
                total = 0;
                for (int j = p_fromColumn; j < countColumn; j++)
                {
                    total += Utilis.TryParseDecimal(p_source.Rows[i][j]);
                }
                p_source.Rows[i]["Total"] = total;
            }
            return p_source;
        }

       
    }



    public static class ChartUtilis
    {
        static int[] colors = Enum.GetValues(typeof(System.Drawing.KnownColor)) as int[];
        static int len = colors.Length;
        static Random rand = new Random();
        public static Color CreateRandomColor_2()
        {
            return Color.FromKnownColor((KnownColor)colors[rand.Next(len - 1)]);
        }

        public static Color CreateRandomColor_1()
        {
            return Color.FromArgb(rand.Next(255), rand.Next(255), rand.Next(255));
        }
        public static Color CreateRandomColor()
        {
            return Color.FromArgb(rand.Next(200), rand.Next(200), rand.Next(200));
        }

        public static ChartSeries InitSerial(RadChart p_chart, int p_index, ChartSeriesType p_chartType, string p_titleSerial)
        {
            ChartSeries s0 = p_chart.GetChartSeries(p_index);

            // If it doesn't exist - create and set it.
            if (s0 == null)
                s0 = p_chart.CreateSeries(p_titleSerial, Color.Blue, p_chartType);

            s0.Type = p_chartType;
            s0.ShowLabels = true;
            s0.LabelAppearance.Background.MainColor = Color.White;
            s0.LabelAppearance.Background.BorderColor = Color.Black;
            s0.LabelAppearance.TextColor = Color.Black;


            return s0;
        }

    }

    public enum Trang_Thai_Duyet : int
    {
        Chua_Duyet = 1,
        Admin_Duyet=2,
        Ke_Toan_Duyet=3
    }

    public enum CommonStatus : int
    {
        Inactive = 0,
        Active,
        Invalid,
        Delete
    }

    public enum GeoType : int
    {
        Nation = 0,
        Region,
        Area,
        Ter,
        SubTer,
    }

    public enum Khoa_Hoc_Type : int
    {
        Public = 1,
        InHouse = 2
    }

    public enum ChartType : int
    {
        Pie = 1,
        Bar,
        Growth,
        Uplift
    }

    public enum SectorType : int
    {
        Sector = 1,
        Sector_KAS,
        Sector_HKAS,
        Sector_PKAS
    }

    public enum Report_By : int
    {
        Geo = 0,
        Sector,
        Product_Geo,
        Product_Sector,
        Team,
        Customer_Type
    }
}

public  class CommonEntity
{
    public long ID { get; set; }
    public string Name { get; set; }
    public string Option1 { get; set; }
    public string Option2 { get; set; }
}

public static class XVNET
{
    public static string Format_Number(object p_value)
    {
        return MainProject.Utilis.TryParseDouble(p_value).ToString();
    }
}
public enum DataType : int
{
    HTML = 0,
    Text = 1
}