using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using PQT.API;
using PQT.Common;

namespace MainProject.BLC
{
    public class ConnectSQL
    {
        public DataSet connect(string sql)
        {
            string connetionString = null;
            SqlConnection connection;
            SqlCommand command;
            SqlDataAdapter adapter = new SqlDataAdapter();
            DataSet ds = new DataSet();

            string firstSql = null;

            //firstSql = "Your First SQL Statement Here";
            //secondSql = "Your Second SQL Statement Here";
            connetionString = Config.GetConfigValue_From_Config("connectionString");
            firstSql = sql; 
            connection = new SqlConnection(connetionString);
            command = new SqlCommand(firstSql, connection);

            try
            {
                connection.Open();
                command.CommandTimeout = 3600;
                adapter.SelectCommand = command;
                adapter.Fill(ds);

                adapter.Dispose();
                command.Dispose();
                connection.Close();

                return ds;
            }
            catch (SqlException ex)
            {
                MessageBox.Show(ex.Message, false);
            }
            finally
            {
                adapter.Dispose();
                command.Dispose();

                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }

            return ds;
        }

        public static DataSet connect_Static(string sql)
        {
            string connetionString = null;
            SqlConnection connection;
            SqlCommand command;
            SqlDataAdapter adapter = new SqlDataAdapter();
            DataSet ds = new DataSet();

            string firstSql = null;

            //firstSql = "Your First SQL Statement Here";
            //secondSql = "Your Second SQL Statement Here";
            connetionString = Config.GetConfigValue_From_Config("connectionString");
            firstSql = sql;
            connection = new SqlConnection(connetionString);
            command = new SqlCommand(firstSql, connection);

            try
            {
                connection.Open();
                command.CommandTimeout = 3600;
                adapter.SelectCommand = command;
                adapter.Fill(ds);

                adapter.Dispose();
                command.Dispose();
                connection.Close();

                return ds;
            }
            catch (SqlException ex)
            {
                MessageBox.Show(ex.Message, false);
            }
            finally
            {
                adapter.Dispose();
                command.Dispose();

                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }

            return ds;
        }

        SqlConnection connection = new SqlConnection();
        public void ExecuteAsynchronous(string sql)
        {

            string connectionstring = Config.GetConfigValue_From_Config("connectionString");
            connection = new SqlConnection(connectionstring + "async=true;");

            SqlCommand command = new SqlCommand(sql, connection);

            command.CommandType = CommandType.StoredProcedure;
            command.CommandTimeout = 3600;

            connection.Open();

        }


        

        private delegate void MyBindDelegate(DataTable table);

       
        public bool InsertDbByDataTable(DataTable tb, String tableName)
        {
            
            DataSet ds = new DataSet();
            string connetionString = Config.GetConfigValue_From_Config("connectionString");
            //String sql = "select * from " + tableName;
            SqlConnection connection = new SqlConnection(connetionString);
            try
            {
                connection.Open();
                using (SqlBulkCopy bulkcopy = new SqlBulkCopy(connection))
                {
                    bulkcopy.DestinationTableName = tableName;

                    foreach (DataColumn col in tb.Columns)
                    {
                        bulkcopy.ColumnMappings.Add(col.Caption, col.Caption);
                    }
                                  
                    try
                    {
                        bulkcopy.WriteToServer(tb);
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show(ex.Message);
                    }
                    connection.Close();
                }
            }
            catch (SqlException ex)
            {
                return false;
            }
            finally
            {
                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }

            return true;
        }



        public int ConnectAndExculeScala(string sql)
        {
            string connetionString = null;
            SqlConnection connection;
            SqlCommand command;
            int result = 0;
            string firstSql = null;

            connetionString = Config.GetConfigValue_From_Config("connectionString");
            firstSql = sql;
            connection = new SqlConnection(connetionString);

            try
            {
                connection.Open();
                command = new SqlCommand(firstSql, connection);
                command.CommandTimeout = 3600;
                object ol = command.ExecuteScalar();
                if (ol != null)
                    result = (int)ol;                

                command.Dispose();
                connection.Close();

                return result;
            }
            catch (SqlException ex)
            {
            }
            finally
            {
                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }
            return result;
        }

        public static int ConnectAndExculeScala_Static(string sql)
        {
            string connetionString = null;
            SqlConnection connection;
            SqlCommand command;
            int result = 0;
            string firstSql = null;

            connetionString = Config.GetConfigValue_From_Config("connectionString");
            firstSql = sql;
            connection = new SqlConnection(connetionString);

            try
            {
                connection.Open();
                command = new SqlCommand(firstSql, connection);
                command.CommandTimeout = 3600;
                object ol = command.ExecuteScalar();
                if (ol != null)
                    result = (int)ol;

                command.Dispose();
                connection.Close();

                return result;
            }
            catch (SqlException ex)
            {
            }
            finally
            {
                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }
            return result;
        }

        public bool ConnectAndExcule(string sql)
        {
            try
            {
                string connetionString = null;
                SqlCommand command;

                string firstSql = null;

                //connetionString = "Data Source=ServerName;Initial Catalog=DatabaseName;User ID=UserName;Password=Password";
                //firstSql = "Your First SQL Statement Here";
                //secondSql = "Your Second SQL Statement Here";
                connetionString = Config.GetConfigValue_From_Config("connectionString"); //"Data Source=PHUOCMINH-PC1;Initial Catalog=SERVIER;User ID=sa;Password=1234";
                firstSql = sql;// "p_TSallingPharmacy_Report12_DoctorSale 0";

                using (SqlConnection connection = new SqlConnection(connetionString))
                {
                    connection.Open();
                    command = new SqlCommand();
                    command.CommandTimeout = 3600;
                    command.Connection = connection;
                    command.CommandType = CommandType.Text;
                    command.CommandText = firstSql;
                    command.ExecuteNonQuery();
                    connection.Close();
                }
                return true;
            }
            catch(SqlException ex)
            {
                return false;
            }
            //if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
            //    connection.Close();
        }


        public bool ConnectAndExcule_WithParams(string sql, SqlParameter[] parameters)
        {
            try
            {
                string connetionString = Config.GetConfigValue_From_Config("connectionString");
                using (SqlConnection connection = new SqlConnection(connetionString))
                {
                    connection.Open();
                    using (SqlCommand command = new SqlCommand(sql, connection))
                    {
                        command.CommandType = CommandType.Text;
                        command.CommandTimeout = 3600;
                        if (parameters != null)
                            command.Parameters.AddRange(parameters);
                        command.ExecuteNonQuery();
                    }
                }
                return true;
            }
            catch (SqlException ex)
            {
                throw ex;
            }
        }
        public static bool ConnectAndExcule_Static(string sql)
        {
            try
            {
                string connetionString = null;
                SqlCommand command;

                string firstSql = null;

                //connetionString = "Data Source=ServerName;Initial Catalog=DatabaseName;User ID=UserName;Password=Password";
                //firstSql = "Your First SQL Statement Here";
                //secondSql = "Your Second SQL Statement Here";
                connetionString = Config.GetConfigValue_From_Config("connectionString"); //"Data Source=PHUOCMINH-PC1;Initial Catalog=SERVIER;User ID=sa;Password=1234";
                firstSql = sql;// "p_TSallingPharmacy_Report12_DoctorSale 0";

                using (SqlConnection connection = new SqlConnection(connetionString))
                {
                    connection.Open();
                    command = new SqlCommand();
                    command.CommandTimeout = 3600;
                    command.Connection = connection;
                    command.CommandType = CommandType.Text;
                    command.CommandText = firstSql;
                    command.ExecuteNonQuery();
                    connection.Close();
                }
                return true;
            }
            catch (SqlException ex)
            {
                return false;
            }
            //if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
            //    connection.Close();
        }

        public void isConnectAndExcule(string sql)
        {
            try
            {
                string connetionString = null;
                SqlConnection connection;
                SqlCommand command;

                string firstSql = null;

                //connetionString = "Data Source=ServerName;Initial Catalog=DatabaseName;User ID=UserName;Password=Password";
                //firstSql = "Your First SQL Statement Here";
                //secondSql = "Your Second SQL Statement Here";
                connetionString = Config.GetConfigValue_From_Config("connectionString"); //"Data Source=PHUOCMINH-PC1;Initial Catalog=SERVIER;User ID=sa;Password=1234";
                firstSql = sql;// "p_TSallingPharmacy_Report12_DoctorSale 0";
                connection = new SqlConnection(connetionString);

                connection.Open();

                command = new SqlCommand(firstSql, connection);
                command.CommandTimeout = 3600;
                command.ExecuteNonQuery();
                connection.Close();
            }
            finally
            {
                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }
        }

        public int execute_sql(string sql, SqlParameter[] parameters)
        {
            string connetionString = Config.GetConfigValue_From_Config("connectionString");
            SqlConnection connection = new SqlConnection(connetionString);
            SqlCommand command = new SqlCommand(sql, connection);
            command.CommandType = CommandType.StoredProcedure;
            command.CommandTimeout = 3600;

            if (parameters != null)
            {
                command.Parameters.AddRange(parameters);
            }

            int result = 0;
            try
            {
                connection.Open();
                result = command.ExecuteNonQuery();
            }
            catch (SqlException ex)
            {
                throw ex;
            }
            finally
            {
                command.Dispose();
                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }

            return result;
        }

        public void isConnectAndExcule_Dynamic(string sql, string serverName, string databaseName, string loginName, string loginPass)
        {
            string connetionString = null;
            connetionString = Config.GetConfigValue_From_Config("connectionStringDynamic");
            connetionString = connetionString.Replace("{SERVER_NAME}", serverName);
            connetionString = connetionString.Replace("{DATABASE_NAME}", databaseName);
            connetionString = connetionString.Replace("{LOGIN_USER}", loginName);
            connetionString = connetionString.Replace("{LOGIN_PASS}", loginPass);

            SqlConnection connection;
            connection = new SqlConnection(connetionString);
            string firstSql = null;
            firstSql = sql;
            SqlCommand command;
            command = new SqlCommand(firstSql, connection);
            try
            {

                connection.Open();
                command.CommandTimeout = 3600;
                command.ExecuteNonQuery();
                connection.Close();
            }
            finally
            {
                command.Dispose();

                if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                    connection.Close();
            }
        }

        public DataSet ExcecuteDS_Dynamic(string sql, string serverName, string databaseName, string loginName, string loginPass)
        {
            string connetionString = null;
            connetionString = Config.GetConfigValue_From_Config("connectionStringDynamic");
            connetionString = connetionString.Replace("{SERVER_NAME}", serverName);
            connetionString = connetionString.Replace("{DATABASE_NAME}", databaseName);
            connetionString = connetionString.Replace("{LOGIN_USER}", loginName);
            connetionString = connetionString.Replace("{LOGIN_PASS}", loginPass);

            SqlConnection connection;
            SqlCommand command;
            SqlDataAdapter adapter = new SqlDataAdapter();
            DataSet ds = new DataSet();

            string firstSql = null;
            firstSql = sql;

            bool isSuccess = false;
            int countfail = 0;
            while (!isSuccess && countfail < 3)
            {

                connection = new SqlConnection(connetionString);
                command = new SqlCommand(firstSql, connection);

                try
                {
                    connection.Open();
                    //connection.ConnectionTimeout = 3600;
                    command.CommandTimeout = 3600;
                    adapter.SelectCommand = command;
                    adapter.Fill(ds);
                    adapter.Dispose();
                    command.Dispose();

                    connection.Close();
                    isSuccess = true;

                    return ds;
                }
                catch
                {
                    countfail++;
                    //MessageBox.Show(ex.Message, false);
                }
                finally
                {
                    adapter.Dispose();
                    command.Dispose();

                    if (connection.State == ConnectionState.Connecting || connection.State == ConnectionState.Open)
                        connection.Close();
                }
            }

            return ds;
        }

    }

}