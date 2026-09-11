using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using Microsoft.ApplicationBlocks.Data;

/// <summary>
/// Summary description for db
/// </summary>
/// 

namespace NewDashboard
{
    public class db
    {
        protected SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Mydatabaseconnection"].ConnectionString);


        protected void OpenConnection()
        {
            if (con.State == ConnectionState.Closed)
                con.Open();
        }
        protected void CloseConnection()
        {
            if (con.State == ConnectionState.Open)
                con.Close();
        }
        public static string Connection()
        {
            string s = string.Empty;
            s = ConfigurationManager.ConnectionStrings["DataContext"].ConnectionString;
            return s;
        }

    }
}