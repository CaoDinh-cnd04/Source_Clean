using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using MainProject.DAC;
using System.Data;
using System.Data.SqlClient;
using PQT.Common;

namespace MainProject.BLC
{
    public class MainProject_BLC_ChuaVanPhuc
    {
        private MainProjectEntities da = null;
        string connetionString = Config.GetConfigValue_From_Config("connectionString");
        public MainProject_BLC_ChuaVanPhuc()
        {
            da = new MainProjectEntities();
        }

        public DataSet RowsA_ViTri_O_Report(string lau_khuvuc)
        {
            string sql = $@"[A_ViTri_O_Report] @lau_khuvuc=N'{lau_khuvuc}'";

            return (new ConnectSQL()).connect(sql);
        }


        public DataSet RowsA_ViTri_O_Search(
             int p_page,
             int p_pageSize,
             string lau_khuvuc,
             int status,
             int search_type,
             string search_text,
             DateTime from_date,
             DateTime to_date
         )
        {
            string sql = $@"
                [A_ViTri_O_Search]
                @intPage={p_page},
                @intPageSize={p_pageSize},
                @lau_khuvuc=N'{lau_khuvuc}',
                @status={status},
                @search_type={search_type},
                @search_text=N'{search_text}',
                @from_date='{from_date:yyyy-MM-dd} 00:00',
                @to_date='{to_date:yyyy-MM-dd} 23:59'
            ";

            return (new ConnectSQL()).connect(sql);
        }

        public DataSet RowsA_NguoiMat_Search(
    int p_page,
    int p_pageSize,
    string search_text,
    int status,
    int staff_id,
    long Cust_id,
    int search_type,
    DateTime from_date,
    DateTime to_date)
        {
            string sql = $@"
        [A_Nguoi_Mat_Rows_Search]
            @intPage={p_page},
            @intPageSize={p_pageSize},
            @search_text=N'{search_text}',
            @status={status},
            @staff_id={staff_id},
            @cust_id={Cust_id},
            @search_type={search_type},
            @from_date='{from_date:yyyy-MM-dd} 00:00',
            @to_date='{to_date:yyyy-MM-dd} 23:59'
    ";

            return (new ConnectSQL()).connect(sql);
        }

        public IList<A_NguoiMat> RowsA_NguoiMat_ByCustomer(int p_page, int p_pageSize, int cusID)
        {
            int preCount = (p_page - 1) * p_pageSize;
            IList<A_NguoiMat> list = da.A_NguoiMat.Where(z => z.CustomerID == cusID).OrderByDescending(z => z.Ten).Skip(preCount).Take(preCount + p_pageSize).ToList();
            return list;
        }

        public int GetTotal_A_NguoiMat_Record_byCusID(int p_cusID)
        {
            return da.A_NguoiMat.Where(z => z.CustomerID == p_cusID).Count();
        }
        public A_NguoiMat GetA_NguoiMat_byId(long NguoiMat_ID)
        {
            IList<A_NguoiMat> list = da.A_NguoiMat.Where(p => p.NguoiMat_ID == NguoiMat_ID).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }

        public A_Vi_Tri_O GetA_Vi_Tri_O_byMaO(string _MaO)
        {
            IList<A_Vi_Tri_O> list = da.A_Vi_Tri_O.Where(p => p.Ma_O == _MaO).ToList();
            if (list.Count() == 0)
                return null;
            return list.First();
        }


        public void Create_Update_A_NguoiMat(A_NguoiMat objEnt, bool isNew)
        {
            if (isNew)
            {
                da.A_NguoiMat.Add(objEnt);
            }
            //else
            //{
            //    da.Entry(objEnt).State = EntityState.Modified;
            //}

            da.SaveChanges();
        }

        public void Delete_A_NguoiMat(long _NguoiMat_ID)
        {
            A_NguoiMat objEnt = GetA_NguoiMat_byId(_NguoiMat_ID);
            if (objEnt != null)
            {
                da.A_NguoiMat.Remove(objEnt);
                da.SaveChanges();
            }
        }



        public void SaveNguoiMatViTri(long nguoiMatID, string maO, int trangThaiNguoiMat, int trangThaiO, DateTime? ngayDatViTri, out string message)
        {
            using (SqlConnection conn = new SqlConnection(connetionString))
            using (SqlCommand cmd = new SqlCommand("NguoiMat_Save_NguoiMat_ViTri", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@NguoiMat_ID", nguoiMatID);
                cmd.Parameters.AddWithValue("@Ma_O_Moi", maO);
                cmd.Parameters.AddWithValue("@TrangThaiNguoiMat", trangThaiNguoiMat);
                cmd.Parameters.AddWithValue("@TrangThaiO", trangThaiO);
                cmd.Parameters.AddWithValue("@NgayDatViTri", (object)ngayDatViTri ?? DBNull.Value);
                //cmd.Parameters.AddWithValue("@Cust_ID", Cust_ID);

                SqlParameter pMsg = new SqlParameter("@Message", SqlDbType.NVarChar, 200)
                {
                    Direction = ParameterDirection.Output
                };
                cmd.Parameters.Add(pMsg);

                conn.Open();
                cmd.ExecuteNonQuery();

                message = pMsg.Value.ToString();
            }
        }


        //public void GanViTriNguoiMat(long nguoiMatID, int nguoimat_trangthai, string maO,int trangthaio, DateTime ngaydatvitri) 
        //{
        //    using (SqlConnection conn = new SqlConnection(connetionString))
        //    using (SqlCommand cmd = new SqlCommand("NguoiMat_GanViTri", conn))
        //    {
        //        cmd.CommandType = CommandType.StoredProcedure;

        //        cmd.Parameters.AddWithValue("@NguoiMat_ID", nguoiMatID);
        //        cmd.Parameters.AddWithValue("@NguoiMat_TrangThai", nguoimat_trangthai);
        //        cmd.Parameters.AddWithValue("@Ma_O", maO);
        //        cmd.Parameters.AddWithValue("@TrangThaiO", trangthaio);
        //        cmd.Parameters.AddWithValue("@NgayDatViTri", ngaydatvitri);

        //        conn.Open();
        //        cmd.ExecuteNonQuery();
        //    }

        //}
        //public void DoiViTriO(long nguoiMatID, int nguoimat_trangthai, string maO, int trangthaio, DateTime ngaydatvitri)
        //{
        //    using (SqlConnection conn = new SqlConnection(connetionString))
        //    using (SqlCommand cmd = new SqlCommand("NguoiMat_DoiViTriO", conn))
        //    {
        //        cmd.CommandType = CommandType.StoredProcedure;

        //        cmd.Parameters.AddWithValue("@NguoiMat_ID", nguoiMatID);
        //        cmd.Parameters.AddWithValue("@NguoiMat_TrangThai", nguoimat_trangthai);
        //        cmd.Parameters.AddWithValue("@Ma_O_Moi", maO);
        //        cmd.Parameters.AddWithValue("@TrangThaiO", trangthaio);
        //        cmd.Parameters.AddWithValue("@NgayDatViTri", ngaydatvitri);

        //        conn.Open();
        //        cmd.ExecuteNonQuery();
        //    }

        //}

        //public void HuyViTriNguoiMat(long nguoiMatID, int nguoimat_trangthai) {

        //    using (SqlConnection conn = new SqlConnection(connetionString))
        //    using (SqlCommand cmd = new SqlCommand("NguoiMat_HuyViTri", conn))
        //    {
        //        cmd.CommandType = CommandType.StoredProcedure;
        //        cmd.Parameters.AddWithValue("@NguoiMat_ID", nguoiMatID);
        //        cmd.Parameters.AddWithValue("@NguoiMat_TrangThai", nguoimat_trangthai);

        //        conn.Open();
        //        cmd.ExecuteNonQuery();
        //    }


        //}

    }
}