<%@ Page Title="Patient Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PatientDashboard.aspx.cs" Inherits="HospitalManagement.MyProject.User_Portal.PatientDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Modern Fonts & FontAwesome Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;550;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        :root {
            --primary-bg: #091514;
            --accent-teal: #0d6b5e;
            --mint-gradient: linear-gradient(135deg, #0e5a4f 0%, #1c8c7c 100%);
            --cyan-highlight: #2dd4bf;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --bg-body: #f8fafc;
            --panel-shadow: 0 10px 30px rgba(15, 23, 42, 0.04);
            --border-color: #e2e8f0;
        }

        /* पुराने डिफ़ॉल्ट एडमिन हेडर को ज़बरदस्ती स्क्रीन से हटाने के लिए CSS */
        header, 
        nav:not(.patient-header-nav), 
        .admin-navbar, 
        .navbar, 
        #masterHeader,
        #HeaderContainer { 
            display: none !important; 
        }

        /* 🔥 FIX: मास्टर हेडर छिपने के बाद बचे हुए खाली सफ़ेद गैप को 100% हटाने के लिए 🔥 */
        .workspace-wrapper {
            margin-top: 35px !important; /* गैप को एकदम ज़ीरो कर देगा */
            padding-top: 0 !important;
        }

        form {
            background-color: var(--bg-body);
        }

        /* --- Patient Specific Header Design --- */
        .patient-header-nav {
            background-color: #ffffff;
            border-bottom: 1px solid var(--border-color);
            border-top: none !important; /* ऊपर का कोई भी डिफ़ॉल्ट बॉर्डर हटाएगा */
            padding: 12px 40px;
            display: flex !important;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            width: 100%;
            box-sizing: border-box;
            position: relative;
            z-index: 10;
        }

        .brand-zone {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none !important;
        }

        .brand-logo-panel {
            background-color: #2dd4bf;
            color: #ffffff;
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .brand-text-panel {
            font-size: 22px;
            font-weight: 700;
            color: #0f172a;
        }

        .brand-text-panel span {
            color: var(--accent-teal);
        }

        .patient-menu-links {
            display: flex;
            align-items: center;
            gap: 28px;
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .patient-menu-links a {
            color: var(--text-main);
            font-weight: 550;
            font-size: 14.5px;
            text-decoration: none !important;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: color 0.2s ease;
        }

        .patient-menu-links a:hover, .patient-menu-links .active-link {
            color: var(--accent-teal);
        }

        .user-action-profile {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .live-sync-indicator {
            background-color: #f0fdf4;
            color: #16a34a;
            border: 1px solid #bbf7d0;
            padding: 6px 14px;
            border-radius: 50px;
            font-size: 12px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .profile-badge-pill {
            background-color: #f1f5f9;
            border: 1px solid var(--border-color);
            padding: 8px 16px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 600;
            color: var(--text-main);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .logout-action-btn {
            background-color: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 8px 16px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 600;
            text-decoration: none !important;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s ease;
        }

        .logout-action-btn:hover {
            background-color: #dc2626;
            color: #ffffff;
        }

        /* --- Dashboard Workspace Canvas --- */
        .dashboard-container {
            font-family: 'Inter', sans-serif;
            color: var(--text-main);
            letter-spacing: -0.2px;
            padding: 30px 40px;
            width: 100%;
            box-sizing: border-box;
        }

        .top-bar {
            background: var(--mint-gradient);
            border-radius: 20px;
            padding: 28px 36px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 10px 30px rgba(13, 107, 94, 0.15);
            margin-bottom: 25px;
            position: relative;
            overflow: hidden;
            z-index: 1;
            border: 1px solid rgba(255, 255, 255, 0.05);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .top-bar::after {
            content: ''; position: absolute; top: -50%; left: -50%; width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(45, 212, 191, 0.25) 0%, transparent 70%);
            opacity: 0; z-index: -1; transition: all 0.6s ease;
        }

        .top-bar:hover {
            transform: translateY(-4px) scale(1.005);
            box-shadow: 0 20px 45px rgba(13, 107, 94, 0.35), 0 0 25px rgba(45, 212, 191, 0.45);
            border-color: rgba(45, 212, 191, 0.6);
        }

        .top-bar:hover h1 { color: #ffffff; text-shadow: 0 0 10px rgba(255, 255, 255, 0.95), 0 0 20px var(--cyan-highlight); }
        .top-bar h1 { margin: 0; font-size: 26px; font-weight: 700; letter-spacing: -0.5px; transition: all 0.4s ease; }
        .top-bar p { margin: 4px 0 0 0; opacity: 0.8; font-size: 0.95rem; transition: all 0.4s ease; }

        .uhid-badge {
            background: rgba(255, 255, 255, 0.16); backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.25); color: white;
            padding: 10px 20px; border-radius: 50px; font-weight: 600;
            font-size: 0.9rem; display: flex; align-items: center; gap: 8px; transition: all 0.4s ease;
        }

        .top-bar:hover .uhid-badge { background: rgba(255, 255, 255, 0.25); border-color: rgba(255, 255, 255, 0.7); box-shadow: 0 0 15px rgba(255, 255, 255, 0.4); transform: scale(1.05); }
        .widgets-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 25px; margin-bottom: 30px; }

        .widget-card {
            background: white; padding: 24px; border-radius: 20px; box-shadow: var(--panel-shadow);
            border: 1px solid #f1f5f9; display: flex; justify-content: space-between; align-items: center;
            position: relative; overflow: hidden; transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .widget-card:hover { transform: translateY(-5px); box-shadow: 0 20px 35px rgba(15, 23, 42, 0.08); }
        .widget-card::before { content: ''; position: absolute; left: 0; top: 0; bottom: 0; width: 5px; }
        .card-blue::before { background-color: #3b82f6; }
        .card-green::before { background-color: #10b981; }
        .card-purple::before { background-color: #8b5cf6; }
        .card-amber::before { background-color: #f59e0b; }

        .widget-info h3 { margin: 0; font-size: 0.85rem; color: var(--text-muted); text-transform: uppercase; font-weight: 600; letter-spacing: 0.5px; }
        .widget-info p { margin: 8px 0 0 0; font-size: 30px; font-weight: 700; color: #0f172a; line-height: 1; }
        .widget-icon { width: 54px; height: 54px; border-radius: 14px; display: flex; align-items: center; justify-content: center; font-size: 22px; transition: transform 0.3s ease; }
        .widget-card:hover .widget-icon { transform: scale(1.1); }
        
        .icon-blue { background: #eff6ff; color: #3b82f6; }
        .icon-green { background: #ecfdf5; color: #10b981; }
        .icon-purple { background: #f5f3ff; color: #8b5cf6; }
        .icon-amber { background: #fffbeb; color: #f59e0b; }

        .quick-services-bar { background: white; padding: 20px 25px; border-radius: 20px; box-shadow: var(--panel-shadow); border: 1px solid #f1f5f9; margin-bottom: 30px; }
        .quick-services-bar h2 { margin: 0 0 15px 0; font-size: 1.05rem; color: #0f172a; font-weight: 700; display: flex; align-items: center; gap: 10px; }
        .quick-links-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 15px; }

        .quick-btn {
            display: flex; align-items: center; justify-content: center; gap: 10px; padding: 14px 20px;
            background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; color: var(--text-main);
            font-weight: 600; font-size: 0.9rem; text-decoration: none; transition: all 0.3s ease;
        }

        .quick-btn:hover { background: var(--accent-teal); color: white; border-color: var(--accent-teal); transform: translateY(-2px); box-shadow: 0 6px 18px rgba(13, 107, 94, 0.25); }
        .dashboard-body { display: grid; grid-template-columns: 350px 1fr; gap: 30px; align-items: start; }
        
        .panel-box { background: white; border-radius: 24px; padding: 30px; box-shadow: var(--panel-shadow); border: 1px solid #f1f5f9; transition: all 0.3s ease; }
        .panel-box:hover { transform: translateY(-5px); box-shadow: 0 20px 35px rgba(15, 23, 42, 0.08); }
        .panel-box h2 { margin: 0 0 25px 0; font-size: 1.15rem; color: #0f172a; font-weight: 700; display: flex; align-items: center; gap: 12px; }
        
        .profile-pic-container { text-align: center; margin-bottom: 30px; }
        .profile-avatar { width: 90px; height: 90px; border-radius: 50%; background: #f0fdfa; color: var(--accent-teal); display: inline-flex; align-items: center; justify-content: center; font-size: 40px; border: 4px solid white; box-shadow: 0 8px 20px rgba(13, 107, 94, 0.1); }
        .info-group { display: flex; justify-content: space-between; align-items: center; padding: 14px 0; border-bottom: 1px dashed #e2e8f0; }
        .info-group:last-child { border-bottom: none; padding-bottom: 0; }
        .info-group label { font-size: 0.85rem; color: var(--text-muted); font-weight: 500; }
        .info-group span { font-size: 0.95rem; color: var(--text-main); font-weight: 600; text-align: right; max-width: 65%; word-break: break-word; }
        .text-danger-custom { color: #ef4444 !important; }

        .appointments-table-container { background: white; border-radius: 24px; padding: 30px; box-shadow: var(--panel-shadow); border: 1px solid #f1f5f9; min-height: 480px; transition: all 0.3s ease; }
        .appointments-table-container:hover { transform: translateY(-5px); box-shadow: 0 20px 35px rgba(15, 23, 42, 0.08); }
        .appointments-table-container h2 { margin: 0 0 25px 0; font-size: 1.15rem; color: #0f172a; font-weight: 700; display: flex; align-items: center; gap: 12px; }

        .grid-view-style { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .grid-view-style th { background-color: #f8fafc; color: #475569; text-align: left; padding: 16px; font-size: 0.8rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; border-bottom: 1px solid #e2e8f0; }
        .grid-view-style td { padding: 18px 16px; font-size: 0.9rem; border-bottom: 1px solid #f1f5f9; color: #334155; vertical-align: middle; }
        
        .status-badge { padding: 6px 14px; border-radius: 50px; font-size: 0.75rem; font-weight: 600; display: inline-flex; align-items: center; gap: 6px; }
        .status-confirmed { background: #ecfdf5; color: #065f46; }
        .status-pending { background: #fffbeb; color: #92400e; }
        .status-cancelled { background: #fef2f2; color: #991b1b; }
        .empty-state-wrapper { text-align: center; padding: 60px 20px; color: var(--text-muted); }
        .empty-state-wrapper i { font-size: 45px; opacity: 0.4; margin-bottom: 15px; display: block; }

        @media (max-width: 1400px) {
            .widgets-grid, .quick-links-grid { grid-template-columns: repeat(2, 1fr); }
            .dashboard-body { grid-template-columns: 1fr; }
        }
        @media (max-width: 768px) {
            .widgets-grid, .quick-links-grid { grid-template-columns: 1fr; }
            .patient-header-nav { flex-direction: column; gap: 15px; padding: 15px; }
            .patient-menu-links { flex-wrap: wrap; justify-content: center; gap: 15px; }
        }
        
        @keyframes blink { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- 🛠️ कस्टमाइज्ड पेशेंट पोर्टल हेडर (Patient Dedicated Navigation) -->
    <nav class="patient-header-nav">
        <a href="#" class="brand-zone">
            <div class="brand-logo-panel">
                <i class="fa-solid fa-heart-pulse"></i>
            </div>
            <div class="brand-text-panel">Care<span>Pulse</span></div>
        </a>

        <ul class="patient-menu-links">
            <li><a href="#" class="active-link"><i class="fa-solid fa-chart-pie"></i> Dashboard</a></li>
            <li>
                <asp:HyperLink ID="lnkHeaderBook" runat="server"><i class="fa-solid fa-calendar-check"></i> Book Appointment</asp:HyperLink>
            </li>
            <li>
                <asp:HyperLink ID="lnkHeaderPrescriptions" runat="server"><i class="fa-solid fa-prescription"></i> Prescriptions</asp:HyperLink>
            </li>
            <li>
                <asp:HyperLink ID="lnkHeaderReports" runat="server"><i class="fa-solid fa-file-medical"></i> Lab Reports</asp:HyperLink>
            </li>
            <li>
                <asp:HyperLink ID="lnkHeaderBills" runat="server"><i class="fa-solid fa-credit-card"></i> Billing</asp:HyperLink>
            </li>
        </ul>

        <div class="user-action-profile">
            <div class="live-sync-indicator">
                <i class="fa-solid fa-circle" style="font-size: 7px; animation: blink 1.5s infinite;"></i> Live Sync
            </div>
            <div class="profile-badge-pill">
                <i class="fa-solid fa-circle-user text-muted" style="font-size: 16px;"></i> 
                <asp:Label ID="lblPatientUser" runat="server" Text="Patient Portal"></asp:Label>
            </div>
            <a href="../UI_Public/Login.aspx" class="logout-action-btn">
                <i class="fa-solid fa-right-from-bracket"></i> Logout
            </a>
        </div>
    </nav>

    <!-- --- Main Dashboard Base Wrapper --- -->
    <div class="dashboard-container">
        
        <!-- Welcome Banner -->
        <div class="top-bar">
            <div>
                <h1>Welcome Back, <asp:Label ID="lblTopName" runat="server" Text="Patient"></asp:Label></h1>
                <p>Overview of system analytics and real-time clinical activity updates.</p>
            </div>
            <div class="uhid-badge">
                <i class="fa-solid fa-fingerprint"></i> UHID: <asp:Label ID="lblUHIDBadge" runat="server" Text="-"></asp:Label>
            </div>
        </div>

        <!-- Analytics Counter Widgets -->
        <div class="widgets-grid">
            <div class="widget-card card-blue">
                <div class="widget-info">
                    <h3>Appointments</h3>
                    <p><asp:Label ID="lblCountAppointments" runat="server" Text="0"></asp:Label></p>
                </div>
                <div class="widget-icon icon-blue"><i class="fa-solid fa-calendar-days"></i></div>
            </div>
            <div class="widget-card card-green">
                <div class="widget-info">
                    <h3>Prescriptions</h3>
                    <p><asp:Label ID="lblCountPrescriptions" runat="server" Text="0"></asp:Label></p>
                </div>
                <div class="widget-icon icon-green"><i class="fa-solid fa-capsules"></i></div>
            </div>
            <div class="widget-card card-purple">
                <div class="widget-info">
                    <h3>Lab Reports</h3>
                    <p><asp:Label ID="lblCountReports" runat="server" Text="0"></asp:Label></p>
                </div>
                <div class="widget-icon icon-purple"><i class="fa-solid fa-microscope"></i></div>
            </div>
            <div class="widget-card card-amber">
                <div class="widget-info">
                    <h3>Total Outstanding</h3>
                    <p>₹<asp:Label ID="lblTotalDue" runat="server" Text="0.00"></asp:Label></p>
                </div>
                <div class="widget-icon icon-amber"><i class="fa-solid fa-wallet"></i></div>
            </div>
        </div>

        <!-- Quick Services Buttons -->
        <div class="quick-services-bar">
            <h2><i class="fa-solid fa-bolt" style="color: var(--accent-teal);"></i> Quick Services</h2>
            <div class="quick-links-grid">
                <asp:HyperLink ID="lnkBookAppointment" runat="server" CssClass="quick-btn">
                    <i class="fa-solid fa-calendar-plus"></i> Book Appointment
                </asp:HyperLink>
                <asp:HyperLink ID="lnkPrescriptions" runat="server" CssClass="quick-btn">
                    <i class="fa-solid fa-file-waveform"></i> My Prescriptions
                </asp:HyperLink>
                <asp:HyperLink ID="lnkLabReports" runat="server" CssClass="quick-btn">
                    <i class="fa-solid fa-flask-vial"></i> Lab Reports
                </asp:HyperLink>
                <asp:HyperLink ID="lnkBills" runat="server" CssClass="quick-btn">
                    <i class="fa-solid fa-receipt"></i> Billing & Payments
                </asp:HyperLink>
            </div>
        </div>

        <!-- Lower Layout Grid Split -->
        <div class="dashboard-body">
            
            <!-- Personal Profile Block -->
            <div class="panel-box">
                <h2><i class="fa-solid fa-address-card" style="color: var(--accent-teal);"></i> Personal Profile</h2>
                <div class="profile-pic-container">
                    <div class="profile-avatar"><i class="fa-solid fa-user-injured"></i></div>
                </div>
                
                <div class="info-group">
                    <label>Full Name</label>
                    <span><asp:Label ID="lblProfileName" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="info-group">
                    <label>Age / Gender</label>
                    <span><asp:Label ID="lblProfileAgeGender" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="info-group">
                    <label>Blood Group</label>
                    <span class="text-danger-custom"><asp:Label ID="lblProfileBlood" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="info-group">
                    <label>Mobile Number</label>
                    <span><asp:Label ID="lblProfileMobile" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="info-group">
                    <label>Email ID</label>
                    <span><asp:Label ID="lblProfileEmail" runat="server" Text="-"></asp:Label></span>
                </div>
                <div class="info-group">
                    <label>Residential Address</label>
                    <span><asp:Label ID="lblProfileAddress" runat="server" Text="-"></asp:Label></span>
                </div>
            </div>

            <!-- Recent Appointments Status Grid -->
            <div class="appointments-table-container">
                <h2><i class="fa-solid fa-history" style="color: var(--accent-teal);"></i> Recent Appointments Status</h2>
                <asp:GridView ID="gvRecentAppointments" runat="server" AutoGenerateColumns="False" 
                    CssClass="grid-view-style" GridLines="None" BorderStyle="None">
                    <Columns>
                        <asp:BoundField DataField="TokenNumber" HeaderText="Token No" />
                        <asp:BoundField DataField="DoctorName" HeaderText="Doctor" />
                        <asp:BoundField DataField="Department" HeaderText="Department" />
                        <asp:BoundField DataField="AppointmentDate" HeaderText="Date & Time" DataFormatString="{0:dd MMM yyyy, hh:mm tt}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='<%# "status-badge status-" + Server.HtmlEncode(Eval("Status").ToString().ToLower()) %>'>
                                    <i class="fa-solid fa-circle" style="font-size: 6px; vertical-align: middle; margin-right: 4px; opacity: 0.7;"></i>
                                    <%# Server.HtmlEncode(Eval("Status").ToString()) %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="empty-state-wrapper">
                            <i class="fa-solid fa-calendar-xmark text-muted"></i>
                            <p class="mb-0">No recent appointments booked in the system yet.</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>

        </div>
    </div>
</asp:Content>