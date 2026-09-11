using System;
using System.Data;
using System.Web.UI;
//using Inventory_System;


namespace NewDashboard
{
    public partial class Dashboardnew : Page
    {
//        DataSet ds = new DataSet();
//        Inventory_System ISS = new Inventory_System();

//        protected void Page_Load(object sender, EventArgs e)
//        {
//            if (!IsPostBack)
//            {


//                Data();
//            }
//        }

//        protected void Data()
//        {
//            string RegionName = "0";
//            string branchID = "0";

//            //if (Session["RoleID"].ToString() == "9")
//            //{
//            //    branchID = Session["BranchID"].ToString();
//            //    branchID = branchID.Substring(1);
//            //}

//            if (Session["RoleID"] != null &&
//Session["RoleID"].ToString() == "9")
//            {
//                branchID = Session["BranchID"].ToString();
//                branchID = branchID.Substring(1);
//            }


//            string productID = "0";

//            //string UserCode = Session["UserCode"].ToString();

//            //DataSet dsBranch = ISS.GetTotalBranches(UserCode);

//            //string Region = Session["RCode"].ToString() == "R000"
//            //    ? "0"
//            //    : Session["RCode"].ToString();

//            string UserCode =
//Session["UserCode"] == null
//? "1"
//: Session["UserCode"].ToString();

//            DataSet dsBranch = ISS.GetTotalBranches(UserCode);


//            string Region =
//            Session["RCode"] == null
//            ? "0"
//            : (Session["RCode"].ToString() == "R000"
//            ? "0"
//            : Session["RCode"].ToString());


//            ds = ISS.INV_DashboardInvoiceCounttest1_New(
//                UserCode,
//                Region,
//                productID,
//                branchID,
//                RegionName);

//            if (ds.Tables.Count > 0 &&
//                ds.Tables[0].Rows.Count > 0)
//            {

//                //

//                DataRow inv = ds.Tables[0].Rows[0];
//                DataRow sale = ds.Tables[1].Rows[0];
//                DataRow mtd = ds.Tables[2].Rows[0];
//                DataRow custEsc = ds.Tables[3].Rows[0];
//                DataRow branchEsc = ds.Tables[4].Rows[0];
//                DataRow orders = ds.Tables[5].Rows[0];
//                DataRow payment = ds.Tables[6].Rows[0];
//                DataRow recon = ds.Tables[7].Rows[0];
//                DataRow deptRecon = ds.Tables[8].Rows[0];
//                DataRow supRecon = ds.Tables[9].Rows[0];
//                DataRow coStock = ds.Tables[10].Rows[0];
//                DataRow handover = ds.Tables[12].Rows[0];
//                DataRow pickup = ds.Tables[13].Rows[0];
//                DataRow outcome = ds.Tables[14].Rows[0];

//                //

//                lblLable1.Text = inv["total_Invstock"].ToString();

//                lblLable2.Text = orders["Total_Order"].ToString();

//                int bEscal =
// branchEsc["Total_BEscal"] == DBNull.Value
// ? 0
// : Convert.ToInt32(branchEsc["Total_BEscal"]);

//                int cEscal =
//                custEsc["Total_CEscal"] == DBNull.Value
//                ? 0
//                : Convert.ToInt32(custEsc["Total_CEscal"]);

//                lblLable3.Text = (bEscal + cEscal).ToString();

//                string totalBranches = "0";

//                if (dsBranch != null &&
//                dsBranch.Tables.Count > 0 &&
//                dsBranch.Tables[0].Rows.Count > 0)
//                {
//                    totalBranches =
//                    dsBranch.Tables[0]
//                    .Rows[0]["BranchCount"]
//                    .ToString();
//                }

//                lblLable4.Text = totalBranches;

//                LabelBackFTD.Text = mtd["FTD"].ToString();
//                LabelBackMTD.Text = mtd["MTD"].ToString();
//                LabelBackYTD.Text = mtd["YTD"].ToString();

//                lblTotalStock.Text = inv["total_Invstock"].ToString();
//                lblCPPBranchStock.Text = inv["CPP_Branch_Stock"].ToString();
//                lblCSRStock.Text = inv["PIS_CSR_Stock"].ToString();
//                lblRNRStock.Text = inv["PIS_RNR_Stock"].ToString();
//                lblExtraAvailblStok.Text = inv["Pis_ExtraAvailableStock"].ToString();
//                lblDamageAvlbStock.Text = inv["Pis_DamageAvailableStock"].ToString();

//                lblTotalOrder.Text = orders["Total_Order"].ToString();
//                lblPendingOrder.Text = orders["pending_order"].ToString();
//                lblDelvOrder.Text = orders["delivered_order"].ToString();
//                lblDamageStockByVendor.Text = orders["damaged_stock_by_vendor"].ToString();

//                lblAvailableStock.Text = sale["available_stock"].ToString();

//                lblCoStock.Text =
//                coStock["CO Available Quantity"].ToString();

//                lblCash.Text = payment["Cash_order"].ToString();
//                lblUPI.Text = payment["UPI_Order"].ToString();
//                lblLoan.Text = payment["Loan_Order"].ToString();

//                lblBEscal.Text = branchEsc["Total_BEscal"].ToString();
//                lblBOpenEscal.Text = branchEsc["OpenBscal"].ToString();
//                lblBClosedEscal.Text = branchEsc["ClosedBscal"].ToString();

//                lblCEscal.Text = custEsc["Total_CEscal"].ToString();
//                lblCOpenEscal.Text = custEsc["OpenEscal"].ToString();
//                lblCClosedEscal.Text = custEsc["ClosedEscal"].ToString();

//                lblStockReplac.Text =
//                inv["Pis_ExtraAvailableStock_2"].ToString();

//                lblPickUpByVendor.Text =
//                pickup["PickUpBy_Vendor"].ToString();

//                lblCourByBranch.Text =
//                pickup["CourierBy_Branch"].ToString();

//            }
//        }
    }
}