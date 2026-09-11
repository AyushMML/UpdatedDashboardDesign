using System;
using System.Data;
using System.Data.SqlClient;
using Microsoft.ApplicationBlocks.Data;



namespace NewDashboard  // <--- ADD THIS LINE
{
    public class Inventory_System : db
    {
        DataSet ds;
        SqlParameter[] param;

        public Inventory_System()
        {
        }

        // ==========================
        // Dashboard Main Data
        // ==========================

        public DataSet INV_DashboardInvoiceCounttest1_New(
            string UserCode,
            string Region,
            string productID,
            string branchid,
            string RegionName)
        {
            param = new SqlParameter[5];

            param[0] = new SqlParameter("@UserCode", UserCode);
            param[1] = new SqlParameter("@RegionID", Region);
            param[2] = new SqlParameter("@productID", productID);
            param[3] = new SqlParameter("@branchid", branchid);
            param[4] = new SqlParameter("@RegionName", RegionName);

            return SqlHelper.ExecuteDataset(
                con,
                CommandType.StoredProcedure,
                "INV_DashboardInvoiceCounttest1_New",
                param);
        }

        // ==========================
        // Total Branch Count
        // ==========================

        public DataSet GetTotalBranches(string UserCode)
        {
            param = new SqlParameter[1];

            param[0] = new SqlParameter("@UserCode", UserCode);

            return SqlHelper.ExecuteDataset(
                con,
                CommandType.StoredProcedure,
                "USP_GetTotalBranches",
                param);
        }

        // ==========================
        // Product Graph
        // ==========================

        public DataTable DashboardCountNew(
            string UserCode,
            string regionID,
            string branchID,
            string product)
        {
            param = new SqlParameter[4];

            param[0] = new SqlParameter("@UserCode", UserCode);
            param[1] = new SqlParameter("@regionID", regionID);
            param[2] = new SqlParameter("@branchID", branchID);
            param[3] = new SqlParameter("@product", product);

            DataSet ds = SqlHelper.ExecuteDataset(
                con,
                CommandType.StoredProcedure,
                "DashboardCountNew",
                param);

            if (ds != null && ds.Tables.Count > 0)
                return ds.Tables[0];

            return new DataTable();
        }

        // ==========================
        // Vendor Graph
        // ==========================

        public DataTable vendorProductsCharts_New(
            int UserCode,
            string branchID,
            string regionID,
            string product)
        {
            param = new SqlParameter[4];

            param[0] = new SqlParameter("@UserCode", UserCode);
            param[1] = new SqlParameter("@branchID", branchID);
            param[2] = new SqlParameter("@regionID", regionID);
            param[3] = new SqlParameter("@product", product);

            DataSet ds = SqlHelper.ExecuteDataset(
                con,
                CommandType.StoredProcedure,
                "vendorProductsCharts_New",
                param);

            if (ds != null && ds.Tables.Count > 0)
                return ds.Tables[0];

            return new DataTable();
        }
    }
}
