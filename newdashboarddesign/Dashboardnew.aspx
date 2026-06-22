<%@ Page Title="IMS Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Dashboardnew.aspx.cs" Inherits="NewDashboard.Dashboardnew" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
<style>
    body {
    background: #061B4D;
    font-family: 'Segoe UI',sans-serif;
    color: white;
    overflow-x:hidden;
}

.main-wrapper{
    display:flex;
    min-height:100vh;
}

/* SIDEBAR */

.sidebar{
    width:260px;
    background:linear-gradient(
    180deg,
    #04133D,
    #02102E
    );

    position:fixed;
    left:0;
    top:0;
    bottom:0;

    padding:20px;
}

.logo{
    font-size:24px;
    font-weight:700;
    margin-bottom:40px;
}

.menu-item{
    display:flex;
    align-items:center;
    gap:15px;

    padding:14px;

    color:white;
    text-decoration:none;

    border-radius:12px;

    margin-bottom:10px;

    transition:.3s;
}

.menu-item:hover{
    background:#0D6EFD;
}

.menu-item i{
    width:25px;
}

/* CONTENT */

.content{
    margin-left:260px;
    width:calc(100% - 260px);
    padding:20px;
}

/* HERO */

.hero{
    background:
    linear-gradient(
    135deg,
    #082A7A,
    #021B58
    );

    border-radius:30px;
    width:100%;
    padding:40px;
    gap:45px;
/*    margin-left:-75px;*/

    display:flex;
    justify-content:space-between;
    align-items:center;

    min-height:400px;

    box-shadow:0 0 35px rgba(0,120,255,.2);
}

.hero-left h1{
    font-size:70px;
    margin:0;
}


.hero-left p{
    color:#B7CCFF;
    width:450px;
}

.hero-stats{
    display:flex;
    gap:20px;
    margin-top:30px;
}

.hero-card{
    background:rgba(255,255,255,.08);
    padding:18px;
    border-radius:15px;
    width:160px;
}

.hero-card span{
    display:block;
    font-size:28px;
    font-weight:700;
}

/* GLOW ORB */

/*.orb{
    width:280px;
    height:280px;
    border-radius:50%;

    background:
    conic-gradient(
    #00E1FF,
    #0066FF,
    #FFFFFF,
    #00E1FF
    );

    animation:spin 10s linear infinite;

    box-shadow:
    0 0 50px #00A2FF;
}

@keyframes spin{
    from{transform:rotate(0deg);}
    to{transform:rotate(360deg);}
}*/

/*after orb*/



.module-nav{
    display:flex;
    gap:15px;
    overflow-x:auto;
    padding-bottom:10px;
      width: 1000px;
      margin-right:170px;
}

.module-btn{
    border:none;
    background:#082A7A;
    color:white;
    padding:15px 25px;
    border-radius:15px;
}

.module-btn.active{
    background:#0D6EFD;
}


/* ==========================
   INVENTORY MODULE
========================== */

.inventory-layout{

    width:100%;
    margin-bottom:18px;
}

.inventory-module{

    width:100%;

    margin-top:25px;

    background:
    linear-gradient(
        135deg,
        rgba(255,255,255,.05),
        rgba(255,255,255,.02)
    );

    border-radius:30px;

    padding:30px;

    border:1px solid rgba(255,255,255,.08);
}

.module-header{

    display:flex;
    justify-content:space-between;
    align-items:center;

    margin-bottom:25px;
}

.module-title{

    font-size:32px;
    font-weight:700;

    color:white;
}

.module-subtitle{

    color:#AFC8FF;
}

/* INVENTORY CARDS */

.inventory-grid{

    display:grid;

    grid-template-columns:
    repeat(3,1fr);

    gap:20px;
}

.inventory-card{

    background:
    linear-gradient(
    135deg,
    rgba(255,255,255,.08),
    rgba(255,255,255,.03)
    );

    border-radius:22px;

    padding:25px;

    transition:.3s;

    border:1px solid rgba(255,255,255,.08);
}

.inventory-card:hover{

    transform:translateY(-8px);

    box-shadow:
    0 10px 30px rgba(0,191,255,.2);
}

.inventory-card i{

    font-size:30px;

    color:#3FB7FF;

    margin-bottom:15px;
}

.inventory-label{

    color:#B9D3FF;

    font-size:14px;
}

.inventory-value{

    font-size:34px;

    font-weight:700;

    margin-top:10px;
}

/* GRAPH SECTION */

.graph-panel{

    margin-top:35px;

    background:
    rgba(255,255,255,.04);

    border-radius:25px;

    padding:25px;
}

.graph-title{

    font-size:24px;

    margin-bottom:25px;
}

/* SIMPLE GRAPH */

.product-graph{

    height:350px;

    display:flex;

    justify-content:space-around;

    align-items:flex-end;

    gap:20px;
}

.graph-item{

    display:flex;

    flex-direction:column;

    align-items:center;

    justify-content:flex-end;

    height:100%;
}

.qty-label{

    margin-bottom:10px;

    color:white;

    font-weight:700;
}

.product-bar{

    width:60px;

    background:
    linear-gradient(
    180deg,
    #55D7FF,
    #0066FF
    );

    border-radius:18px 18px 0 0;

    box-shadow:
    0 0 20px rgba(0,191,255,.35);

    transition:.4s;
}

.product-bar:hover{

    transform:scaleY(1.05);
}

.product-name{

    margin-top:12px;

    color:#C5D8FF;

    font-size:13px;

    text-align:center;

    max-width:80px;


}



/* ==========================
   SLIDER PAGE
========================== */

.slider-page{


    margin-top:25px;

    background:
    linear-gradient(
    135deg,
    rgba(255,255,255,.05),
    rgba(255,255,255,.02)
    );

    border-radius:30px;

    padding:30px;
    margin-left:-70px;
    margin-bottom:18px;

    border:1px solid rgba(255,255,255,.08);

    display:none;
}

.slider-page.active{
    display:block;
}

.page-title{

    font-size:32px;

    font-weight:700;

    margin-bottom:10px;
}

.page-subtitle{

    color:#9FB9F5;

    margin-bottom:25px;
}

/* ORDER GRID */

.order-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(280px,1fr));

    gap:20px;
}

/* SALE GRID */

.sale-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(250px,1fr));

    gap:20px;
}

/* CARD */

.neo-card{

    background:
    linear-gradient(
    135deg,
    rgba(255,255,255,.08),
    rgba(255,255,255,.03)
    );

    border-radius:25px;

    padding:25px;

    transition:.3s;

    border:1px solid rgba(255,255,255,.06);
}

.neo-card:hover{

    transform:translateY(-8px);

    box-shadow:
    0 10px 25px rgba(0,191,255,.2);
}

.neo-card i{

    font-size:28px;

    color:#44C7FF;

    margin-bottom:15px;
}

.neo-label{

    color:#BFD2FF;

    font-size:14px;
}

.neo-value{

    font-size:34px;

    font-weight:700;

    margin-top:12px;
}


::-webkit-scrollbar{
    width:5px;
}

::-webkit-scrollbar-track{
    background:transparent;
}

::-webkit-scrollbar-thumb{
    background:rgba(255,255,255,.15);
    border-radius:20px;
}

::-webkit-scrollbar-thumb:hover{
    background:rgba(255,255,255,.35);
}

/*FTd*/
/*.hero-summary{
    width:220px;
    display:flex;
    flex-direction:column;
    gap:12px;
}

.date-box{
    background:rgba(255,255,255,.08);
    border-radius:16px;
    padding:15px;
    color:white;
}

.summary-item{
    background:rgba(255,255,255,.08);
    border-radius:14px;
    padding:12px 16px;
    color:white;

    display:flex;
    justify-content:space-between;
    align-items:center;
}
*/

.hero-summary{

    width:340px;
    margin-left:-10px;
    background:
    rgba(255,255,255,.08);

    border-radius:25px;

    padding:25px;

    backdrop-filter:blur(10px);

    border:
    1px solid rgba(255,255,255,.12);
}

.hero-summary-header{

    display:flex;

    justify-content:space-between;

    margin-bottom:25px;

    padding-bottom:15px;

    border-bottom:
    1px solid rgba(255,255,255,.08);
}

.hero-summary-header #currentDay{

    font-size:22px;

    font-weight:700;
}

.hero-summary-header #currentDate{

    color:#C8D8FF;

    font-size:14px;
}

#currentTime{

    font-size:24px;

    font-weight:700;
}

.hero-row{

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding:18px;

    margin-bottom:12px;

    border-radius:15px;

    background:
    rgba(255,255,255,.06);
}

.hero-row span{

    font-size:18px;

    font-weight:600;
}


/* DATE HEADER */


</style>

     <div class="main-wrapper">

 <!-- SIDEBAR HERE 
    <div class="sidebar">

    <div class="logo">
        IMS Dashboard
    </div>

    <asp:Repeater ID="rptMenu" runat="server">

        <ItemTemplate>

            <a class="menu-item"
               href='<%# Eval("PageURL") %>'>

                <i class='<%# Eval("Icon") %>'></i>

                <span>
                    <%# Eval("MenuName") %>
                </span>

            </a>

        </ItemTemplate>

    </asp:Repeater>

</div>


         <!--Hero section-->
   

    <div class="content">


        <div class="hero">

    <div class="hero-left">

        <h4>Welcome Back</h4>

        <h1>IMS Dashboard</h1>

        <p>
            Monitor inventory, sales,
            order placement and
            reconciliation across
            all branches.
        </p>

        <div class="hero-stats">

            <div class="hero-card">
                Total Stock
                <span>
                    <asp:Label ID="lblLable1"
                        runat="server">
                    </asp:Label>
                </span>
            </div>

            <div class="hero-card">
                Orders
                <span>
                    <asp:Label ID="lblLable2"
                        runat="server">
                    </asp:Label>
                </span>
            </div>

            <div class="hero-card">
                Escalations
                <span>
                    <asp:Label ID="lblLable3"
                        runat="server">
                    </asp:Label>
                </span>
            </div>

            <div class="hero-card">
                Branches
                <span>
                    <asp:Label ID="lblLable4"
                        runat="server">
                    </asp:Label>
                </span>
            </div>

        </div>

    </div>


   <!-- <div class="orb"></div>-->

            <div class="hero-summary">

    <div class="hero-summary-header">

        <div>
            <div id="currentDay"></div>
            <div id="currentDate"></div>
        </div>

        <div id="currentTime"></div>

    </div>

    <div class="hero-summary-body">

        <div class="hero-row">
            <span>FTD</span>
            <asp:Label ID="LabelBackFTD" runat="server"></asp:Label>
        </div>

        <div class="hero-row">
            <span>MTD</span>
            <asp:Label ID="LabelBackMTD" runat="server"></asp:Label>
        </div>

        <div class="hero-row">
            <span>YTD</span>
            <asp:Label ID="LabelBackYTD" runat="server"></asp:Label>
        </div>

    </div>

</div>



</div>

       

        <!-- Inventory Section -->
        <div class="inventory-layout">
        <div class="inventory-module">

    <div class="module-header">

        <div>

            <div class="module-title">
                Inventory Overview
            </div>

            <div class="module-subtitle">
                Complete Inventory Status Across Branches
            </div>

        </div>

    </div>

    <div class="inventory-grid">

        <div class="inventory-card">

            <i class="fa-solid fa-boxes-stacked"></i>

            <div class="inventory-label">
                Total Stock
            </div>

            <div class="inventory-value">
                <asp:Label ID="lblTotalStock"
                    runat="server"></asp:Label>
            </div>

        </div>

        <div class="inventory-card">

            <i class="fa-solid fa-warehouse"></i>

            <div class="inventory-label">
                CPP Branch Stock
            </div>

            <div class="inventory-value">
                <asp:Label ID="lblCPPBranchStock"
                    runat="server"></asp:Label>
            </div>

        </div>

        <div class="inventory-card">

            <i class="fa-solid fa-hand-holding-heart"></i>

            <div class="inventory-label">
                CSR Stock
            </div>

            <div class="inventory-value">
                <asp:Label ID="lblCSRStock"
                    runat="server"></asp:Label>
            </div>

        </div>

        <div class="inventory-card">

            <i class="fa-solid fa-trophy"></i>

            <div class="inventory-label">
                Midland RNR Stock
            </div>

            <div class="inventory-value">
                <asp:Label ID="lblRNRStock"
                    runat="server"></asp:Label>
            </div>

        </div>

        <div class="inventory-card">

            <i class="fa-solid fa-arrow-right-arrow-left"></i>

            <div class="inventory-label">
                Replacement Stock
            </div>

            <div class="inventory-value">
                <asp:Label ID="lblExtraAvailblStok"
                    runat="server"></asp:Label>
            </div>

        </div>

        <div class="inventory-card">

            <i class="fa-solid fa-triangle-exclamation"></i>

            <div class="inventory-label">
                Damage Stock
            </div>

            <div class="inventory-value">
                <asp:Label ID="lblDamageAvlbStock"
                    runat="server"></asp:Label>
            </div>

        </div>

    </div>
            </div>


        <!--floating summary-->


    

      </div> <!--inventory layout-->

         <!--Graph-->


         <div id="graphPage" class="slider-page">

    <div class="page-title">
        Product Wise Inventory
    </div>

    <div class="page-subtitle">
        Product Distribution
    </div>

    <div style="height:400px;
                display:flex;
                justify-content:center;
                align-items:center;
                font-size:30px;
                color:white;">

        Graph Will Come Here

    </div>

</div>
   

        <!--Order placement -->

        <div id="orderPage" class="slider-page">

    <div class="page-title">
        Order Placement
    </div>

    <div class="page-subtitle">
        Fresh Orders, Transit and Delivery Tracking
    </div>

    <div class="order-grid">

        <div class="neo-card">

            <i class="fa-solid fa-cart-shopping"></i>

            <div class="neo-label">
                Total Orders
            </div>

            <div class="neo-value">
                <asp:Label ID="lblTotalOrder"
                    runat="server">
                </asp:Label>
            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-truck-fast"></i>

            <div class="neo-label">
                In Transit
            </div>

            <div class="neo-value">
                <asp:Label ID="lblPendingOrder"
                    runat="server">
                </asp:Label>
            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-truck-ramp-box"></i>

            <div class="neo-label">
                Fresh Delivery
            </div>

            <div class="neo-value">
                <asp:Label ID="lblDelvOrder"
                    runat="server">
                </asp:Label>
            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-hammer"></i>

            <div class="neo-label">
                Damage Delivery
            </div>

            <div class="neo-value">
                <asp:Label ID="lblDamageStockByVendor"
                    runat="server">
                </asp:Label>
            </div>

        </div>

    </div>




</div>


                    <!--Sale inventory-->

        <div id="salePage" class="slider-page">

    <div class="page-title">
        Sale Inventory
    </div>

    <div class="page-subtitle">
        Sales Distribution and Customer Handover
    </div>

    <div class="sale-grid">

        <div class="neo-card">

            <i class="fa-solid fa-boxes-stacked"></i>

            <div class="neo-label">
                Total CPP Stock
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblOutstock"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-warehouse"></i>

            <div class="neo-label">
                Branch Available
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblAvailableStock"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-building"></i>

            <div class="neo-label">
                CO Stock
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblCoStock"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-users"></i>

            <div class="neo-label">
                Overall Handover
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblTotalHandover"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-user-check"></i>

            <div class="neo-label">
                Branch To Customer
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblBranchTOCustomer"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-building-user"></i>

            <div class="neo-label">
                CO To Customer
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblCOTOCust"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-money-bill-wave"></i>

            <div class="neo-label">
                Cash Orders
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblCash"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-qrcode"></i>

            <div class="neo-label">
                UPI Orders
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblUPI"
                    runat="server">
                </asp:Label>

            </div>

        </div>

        <div class="neo-card">

            <i class="fa-solid fa-file-signature"></i>

            <div class="neo-label">
                Loan Orders
            </div>

            <div class="neo-value">

                <asp:Label
                    ID="lblLoan"
                    runat="server">
                </asp:Label>

            </div>

        </div>

    </div>

</div>


        <!--Cpp esclation-->

        <div id="cppPage" class="slider-page">

    <div class="page-title">
        CPP Escalation
    </div>

    <div class="page-subtitle">
        Branch & Customer Escalation Tracking
    </div>

    <div class="sale-grid">

        <div class="neo-card">
            <i class="fa-solid fa-building-user"></i>
            <div class="neo-label">Branch Escalation</div>
            <div class="neo-value">
                <asp:Label ID="lblBEscal" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-lock-open"></i>
            <div class="neo-label">Branch Open</div>
            <div class="neo-value">
                <asp:Label ID="lblBOpenEscal" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-circle-check"></i>
            <div class="neo-label">Branch Closed</div>
            <div class="neo-value">
                <asp:Label ID="lblBClosedEscal" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-users"></i>
            <div class="neo-label">Customer Escalation</div>
            <div class="neo-value">
                <asp:Label ID="lblCEscal" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-folder-open"></i>
            <div class="neo-label">Customer Open</div>
            <div class="neo-value">
                <asp:Label ID="lblCOpenEscal" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-folder-closed"></i>
            <div class="neo-label">Customer Closed</div>
            <div class="neo-value">
                <asp:Label ID="lblCClosedEscal" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-arrow-rotate-right"></i>
            <div class="neo-label">Replacement Stock</div>
            <div class="neo-value">
                <asp:Label ID="lblStockReplac" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-truck"></i>
            <div class="neo-label">Vendor Pickup</div>
            <div class="neo-value">
                <asp:Label ID="lblPickUpByVendor" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-box"></i>
            <div class="neo-label">Courier By Branch</div>
            <div class="neo-value">
                <asp:Label ID="lblCourByBranch" runat="server"></asp:Label>
            </div>
        </div>

    </div>

</div>



        <!--Branch Recon-->

        <div id="bmReconPage" class="slider-page">

    <div class="page-title">
        Branch Reconciliation
    </div>

    <div class="page-subtitle">
        Branch Manager Reconciliation Status
    </div>

    <div class="order-grid">

        <div class="neo-card">
            <i class="fa-solid fa-building"></i>
            <div class="neo-label">Total Branches</div>
            <div class="neo-value">
                <asp:Label ID="lblTotalBranch" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-circle-check"></i>
            <div class="neo-label">Reconciliation Done</div>
            <div class="neo-value">
                <asp:Label ID="lblBDone" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-triangle-exclamation"></i>
            <div class="neo-label">Mismatch</div>
            <div class="neo-value">
                <asp:Label ID="lblBMismatch" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-scale-balanced"></i>
            <div class="neo-label">Tally</div>
            <div class="neo-value">
                <asp:Label ID="lblBTally" runat="server"></asp:Label>
            </div>
        </div>

    </div>

</div>


        <!--Department Reocn -->

        <div id="depReconPage" class="slider-page">

    <div class="page-title">
        Department Reconciliation
    </div>

    <div class="sale-grid">

        <div class="neo-card">
            <i class="fa-solid fa-building"></i>
            <div class="neo-label">Total Branches</div>
            <div class="neo-value">
                <asp:Label ID="LabelDepTotalBranch" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-calculator"></i>
            <div class="neo-label">Accounts</div>
            <div class="neo-value">
                <asp:Label ID="lblReconAct" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-credit-card"></i>
            <div class="neo-label">Credit</div>
            <div class="neo-value">
                <asp:Label ID="lblReconCredit" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-magnifying-glass"></i>
            <div class="neo-label">Audit</div>
            <div class="neo-value">
                <asp:Label ID="lblReconAudit" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-building-columns"></i>
            <div class="neo-label">HO CPP</div>
            <div class="neo-value">
                <asp:Label ID="lblReconHO" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-triangle-exclamation"></i>
            <div class="neo-label">Mismatch</div>
            <div class="neo-value">
                <asp:Label ID="lblReconAllMismatch" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-scale-balanced"></i>
            <div class="neo-label">Tally</div>
            <div class="neo-value">
                <asp:Label ID="lblReconTally" runat="server"></asp:Label>
            </div>
        </div>

    </div>

</div>


        <!--Supervisor Recon-->


        <div id="supReconPage" class="slider-page">

    <div class="page-title">
        Supervisor Reconciliation
    </div>

    <div class="sale-grid">

        <div class="neo-card">
            <i class="fa-solid fa-building"></i>
            <div class="neo-label">Total Branches</div>
            <div class="neo-value">
                <asp:Label ID="lblStotalDep" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-user-tie"></i>
            <div class="neo-label">CM</div>
            <div class="neo-value">
                <asp:Label ID="lblSCM" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-user-group"></i>
            <div class="neo-label">RM</div>
            <div class="neo-value">
                <asp:Label ID="lblSRM" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-user-shield"></i>
            <div class="neo-label">DBH</div>
            <div class="neo-value">
                <asp:Label ID="lblSDBH" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-triangle-exclamation"></i>
            <div class="neo-label">Mismatch</div>
            <div class="neo-value">
                <asp:Label ID="lblSMismatch" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-scale-balanced"></i>
            <div class="neo-label">Tally</div>
            <div class="neo-value">
                <asp:Label ID="lblSTally" runat="server"></asp:Label>
            </div>
        </div>

    </div>

</div>

        <!--Recon outcome-->


        <div id="outcomePage" class="slider-page">

    <div class="page-title">
        Reconciliation Outcome
    </div>

    <div class="order-grid">

        <div class="neo-card">
            <i class="fa-solid fa-triangle-exclamation"></i>
            <div class="neo-label">Mismatch Branches</div>
            <div class="neo-value">
                <asp:Label ID="lblOutcomeMismatch" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-lock-open"></i>
            <div class="neo-label">Open</div>
            <div class="neo-value">
                <asp:Label ID="lblOutcomeOpen" runat="server"></asp:Label>
            </div>
        </div>

        <div class="neo-card">
            <i class="fa-solid fa-circle-check"></i>
            <div class="neo-label">Closed</div>
            <div class="neo-value">
                <asp:Label ID="lblOutcomeClosed" runat="server"></asp:Label>
            </div>
        </div>

    </div>

</div>


                    <!--Btn-->

   

<!-- MODULE BUTTONS -->
<div class="module-nav">

    <button type="button" class="module-btn active">
        Inventory
    </button>

    <button type="button" class="module-btn">
         Graph
    </button>

    <button type="button" class="module-btn">
        Order Placement
    </button>

    <button type="button" class="module-btn">
        Sale Inventory
    </button>

    <button type="button" class="module-btn">
        CPP Escalation
    </button>

    <button type="button" class="module-btn">
        Branch Reconciliation
    </button>

    <button type="button" class="module-btn">
        Department Reconciliation
    </button>

    <button type="button" class="module-btn">
        Supervisor Reconciliation
    </button>

    <button type="button" class="module-btn">
        Outcome
    </button>

</div>


 <script>

     document.addEventListener("DOMContentLoaded", function () {

         const pages = [
             document.querySelector(".inventory-module"),
             document.getElementById("graphPage"),
             document.getElementById("orderPage"),
             document.getElementById("salePage"),
             document.getElementById("cppPage"),
             document.getElementById("bmReconPage"),
             document.getElementById("depReconPage"),
             document.getElementById("supReconPage"),
             document.getElementById("outcomePage")
         ];

         const buttons = document.querySelectorAll(".module-btn");

         pages.forEach(function (page) {
             if (page) page.style.display = "none";
         });

         if (pages[0])
             pages[0].style.display = "block";

         buttons.forEach(function (btn, index) {

             btn.addEventListener("click", function () {

                 pages.forEach(function (page) {
                     if (page) page.style.display = "none";
                 });

                 buttons.forEach(function (button) {
                     button.classList.remove("active");
                 });

                 if (pages[index])
                     pages[index].style.display = "block";

                 btn.classList.add("active");

             });

         });

     });


     // date and time

     

         function updateClock() {

    const now = new Date();

         document.getElementById("currentDay").innerHTML =
         now.toLocaleDateString('en-US',
         {weekday: 'long' });

         document.getElementById("currentDate").innerHTML =
         now.toLocaleDateString('en-US',
         {
             day: 'numeric',
         month: 'long',
         year: 'numeric'
        });

         document.getElementById("currentTime").innerHTML =
         now.toLocaleTimeString();

}

         updateClock();

         setInterval(updateClock, 1000);

 </script>


 


         
<footer class="footer">
    © 2026 Midland Microfin Limited
</footer>

</asp:Content>

