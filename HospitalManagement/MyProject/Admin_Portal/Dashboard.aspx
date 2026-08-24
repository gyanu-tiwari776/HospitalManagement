<%@ Page Title="CarePulse | Management Engine" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* 🔥 Dashboard Wrapper 🔥 */
        .dashboard-container {
            width: 100%;
            display: flex;
            flex-direction: column;
            gap: 30px;
            animation: fadeIn 0.5s ease;
        }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        /* 🔥 Top Welcome Banner 🔥 */
        .welcome-banner {
            background: linear-gradient(135deg, #004d40 0%, #00796b 100%);
            border-radius: 20px;
            padding: 35px 40px;
            color: #ffffff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 10px 30px rgba(0, 77, 64, 0.15);
            flex-wrap: wrap;
            gap: 20px;
            border: 1px solid rgba(77, 208, 225, 0.2);
        }
        .banner-text h2 {
            margin: 0 0 8px 0;
            font-size: 30px;
            font-weight: 800;
            letter-spacing: -0.5px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .banner-text h2 i {
            color: #4dd0e1;
            font-size: 32px;
        }
        .banner-text p {
            margin: 0;
            font-size: 15px;
            color: #ccfffa;
            opacity: 0.9;
        }
        .banner-badge {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(5px);
            padding: 10px 24px;
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            font-weight: 600;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        /* 🔥 Dashboard Grid Cards 🔥 */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 25px;
            width: 100%;
        }
        
        .stat-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 25px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            display: flex;
            align-items: center;
            gap: 20px;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 105, 92, 0.08);
            border-color: #26a69a;
        }
        
        .stat-icon {
            width: 65px;
            height: 65px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            flex-shrink: 0;
        }
        
        /* Icon Colors */
        .icon-teal { background: #e0f2f1; color: #00796b; }
        .icon-blue { background: #e0f2fe; color: #0284c7; }
        .icon-orange { background: #ffedd5; color: #ea580c; }
        .icon-green { background: #dcfce7; color: #16a34a; }
        .icon-purple { background: #f3e8ff; color: #9333ea; }
        .icon-red { background: #fee2e2; color: #dc2626; }
        .icon-indigo { background: #e0e7ff; color: #4f46e5; }

        .stat-details {
            display: flex;
            flex-direction: column;
        }
        .stat-details h3 {
            margin: 0 0 4px 0;
            font-size: 28px;
            font-weight: 800;
            color: #1e293b;
            line-height: 1.1;
        }
        .stat-details p {
            margin: 0;
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        @media (max-width: 768px) {
            .stats-grid { grid-template-columns: 1fr; }
            .welcome-banner { flex-direction: column; align-items: flex-start; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dashboard-container">
        
        <!-- Welcome Banner Full Width -->
        <div class="welcome-banner">
            <div class="banner-text">
                <h2>
                    <i class="fa-solid fa-hospital-user"></i>
                    <asp:Literal ID="litHospitalBrandName" runat="server" Text="CarePulse Super Speciality Hospital"></asp:Literal>
                </h2>
                <p>Welcome to your executive dashboard. Here is today's operational summary.</p>
            </div>
            <div class="banner-badge">
                <i class="fa-solid fa-user-shield"></i> 
                <asp:Label ID="lblUserSession" runat="server" Text="Admin"></asp:Label>
            </div>
        </div>

        <!-- Dynamic Grid (Auto-adjusting columns) -->
        <div class="stats-grid">
            
            <div class="stat-card">
                <div class="stat-icon icon-teal"><i class="fa-solid fa-users-medical"></i></div>
                <div class="stat-details">
                    <h3><asp:Label ID="lblTotalPatients" runat="server" Text="0"></asp:Label></h3>
                    <p>Total Patients</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon icon-blue"><i class="fa-solid fa-calendar-check"></i></div>
                <div class="stat-details">
                    <h3><asp:Label ID="lblTodayAppointments" runat="server" Text="0"></asp:Label></h3>
                    <p>Today's Focus</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon icon-orange"><i class="fa-solid fa-bed-pulse"></i></div>
                <div class="stat-details">
                    <h3><asp:Label ID="lblBedOccupancy" runat="server" Text="0%"></asp:Label></h3>
                    <p>Bed Occupancy</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon icon-green"><i class="fa-solid fa-pills"></i></div>
                <div class="stat-details">
                    <h3><asp:Label ID="lblTotalMedsStock" runat="server" Text="0"></asp:Label></h3>
                    <p>Pharmacy Lines</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon icon-purple"><i class="fa-solid fa-boxes-stacked"></i></div>
                <div class="stat-details">
                    <h3><asp:Label ID="lblTotalStoreItems" runat="server" Text="0"></asp:Label></h3>
                    <p>Store Inventory</p>
                </div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon icon-red"><i class="fa-solid fa-indian-rupee-sign"></i></div>
                <div class="stat-details">
                    <h3>₹<asp:Label ID="lblTodayRevenue" runat="server" Text="0.00"></asp:Label></h3>
                    <p>Live Revenue</p>
                </div>
            </div>

            <!-- Insurance Claim Card -->
            <div class="stat-card">
                <div class="stat-icon icon-indigo"><i class="fa-solid fa-building-shield"></i></div>
                <div class="stat-details">
                    <h3><asp:Label ID="lblInsuranceClaimsCount" runat="server" Text="0"></asp:Label></h3>
                    <p>Insurance Claims</p>
                </div>
            </div>

        </div>

    </div>
</asp:Content>