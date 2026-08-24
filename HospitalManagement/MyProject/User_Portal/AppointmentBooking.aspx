<%@ Page Title="Book Appointment" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AppointmentBooking.aspx.cs" Inherits="HospitalManagement.User_Portal.AppointmentBooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Bootstrap 5.3 CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        /* Corporate Color Palette (Slate, Teal & Sky Blue) */
        :root {
            --primary-slate: #0f172a;
            --secondary-slate: #1e293b;
            --teal-accent: #0d9488;
            --teal-hover: #0f766e;
            --bg-light: #f8fafc;
            --border-light: #e2e8f0;
            --text-dark: #334155;
            --text-muted: #64748b;
            --success: #10b981;
            --danger: #ef4444;
            --accent-teal: #0d6b5e; 
            --border-color: #e2e8f0;
            --text-main: #1e293b;
        }

        /* 🛠️ पुराने डिफ़ॉल्ट एडमिन हेडर को ज़बरदस्ती स्क्रीन से हटाने के लिए CSS */
        header, 
        nav:not(.patient-header-nav), 
        .admin-navbar, 
        .navbar, 
        #masterHeader,
        #HeaderContainer { 
            display: none !important; 
        }

        /* --- Patient Specific Header Design --- */
        .patient-header-nav {
            background-color: #ffffff;
            border-bottom: 1px solid var(--border-color);
            padding: 12px 40px;
            display: flex !important;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 10px rgba(0,0,0,0.02);
            width: 100%;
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

        /* --- Main Layout Grid --- */
        .main-wrapper {
            padding: 30px 15px 40px 15px;
            min-height: 85vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: var(--bg-light);
        }

        .booking-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            width: 100%;
            max-width: 850px;
            overflow: hidden;
        }

        .card-header-custom {
            background: linear-gradient(135deg, var(--primary-slate) 0%, var(--secondary-slate) 100%);
            padding: 28px 35px;
            color: #ffffff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 4px solid var(--teal-accent);
        }

        .header-title h2 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
            letter-spacing: -0.5px;
        }

        .header-title p {
            margin: 5px 0 0 0;
            font-size: 13px;
            color: #94a3b8;
        }

        .badge-date {
            background: rgba(13, 148, 136, 0.2);
            border: 1px solid var(--teal-accent);
            padding: 6px 14px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 600;
            color: #5eead4;
        }

        .card-body-custom {
            padding: 40px;
        }

        .form-label-custom {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .form-label-custom .req {
            color: var(--danger);
            margin-left: 3px;
        }

        .input-control {
            padding: 12px 16px;
            font-size: 14px;
            border: 1.5px solid var(--border-light);
            border-radius: 8px;
            color: var(--text-dark);
            background-color: #ffffff;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .input-control:focus {
            outline: none;
            border-color: var(--teal-accent);
            box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.15);
        }

        .status-panel {
            margin-top: 30px;
            padding-top: 25px;
            border-top: 1px solid var(--border-light);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .msg-box {
            font-size: 14px;
            font-weight: 500;
            padding: 10px 18px;
            border-radius: 8px;
            display: none;
            align-items: center;
            gap: 8px;
        }

        .msg-box-active {
            display: inline-flex;
        }

        .msg-success {
            background-color: #f0fdf4;
            color: var(--success);
            border: 1px solid #bbf7d0;
        }

        .msg-error {
            background-color: #fef2f2;
            color: var(--danger);
            border: 1px solid #fecaca;
        }

        .btn-submit {
            background-color: var(--teal-accent);
            color: #ffffff;
            font-size: 15px;
            font-weight: 600;
            padding: 14px 32px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(13, 148, 136, 0.25);
        }

        .btn-submit:hover {
            background-color: var(--teal-hover);
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(13, 148, 136, 0.35);
        }

        .btn-submit:active {
            transform: translateY(1px);
        }

        @media (max-width: 768px) {
            .main-wrapper {
                padding-top: 20px;
            }
            .patient-header-nav { flex-direction: column; gap: 15px; padding: 15px; }
            .patient-menu-links { flex-wrap: wrap; justify-content: center; gap: 15px; }
        }
        @keyframes blink { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- 🛠️ कस्टमाइज्ड पेशेंट पोर्टल हेडर (Patient Dedicated Navigation) -->
    <nav class="patient-header-nav">
        <asp:HyperLink ID="lnkHeaderDashboard" runat="server" CssClass="brand-zone">
            <div class="brand-logo-panel">
                <i class="fa-solid fa-heart-pulse"></i>
            </div>
            <div class="brand-text-panel">Care<span>Pulse</span></div>
        </asp:HyperLink>

        <ul class="patient-menu-links">
            <li>
                <asp:HyperLink ID="lnkHeaderHome" runat="server"><i class="fa-solid fa-chart-pie"></i> Dashboard</asp:HyperLink>
            </li>
            <li>
                <a href="#" class="active-link"><i class="fa-solid fa-calendar-check"></i> Book Appointment</a>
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

    <!-- Form Section Layout Base -->
    <div class="main-wrapper">
        <div class="booking-card">
            
            <!-- Header section -->
            <div class="card-header-custom">
                <div class="header-title">
                    <h2>Book Doctor Appointment</h2>
                    <p>Enter patient and scheduling details to allocate a consultation slot</p>
                </div>
                <div class="badge-date">
                    System Date: <%= DateTime.Now.ToString("dd-MMM-yyyy") %>
                </div>
            </div>

            <!-- Form section (Using Bootstrap Grid System) -->
            <div class="card-body-custom">
                <div class="row g-4">
                    
                    <!-- Patient UHID -->
                    <div class="col-md-6 d-flex flex-column">
                        <label class="form-label-custom">Patient UHID <span class="req">*</span></label>
                        <asp:TextBox ID="txtPatientUHID" runat="server" CssClass="form-control input-control" Placeholder="Enter Valid Patient UHID" autocomplete="off"></asp:TextBox>
                    </div>

                    <!-- Department Selection -->
                    <div class="col-md-6 d-flex flex-column">
                        <label class="form-label-custom">Department Name <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-select input-control">
                            <asp:ListItem Value="">-- Select Department --</asp:ListItem>
                            <asp:ListItem Value="Cardiology">Cardiology</asp:ListItem>
                            <asp:ListItem Value="Neurology">Neurology</asp:ListItem>
                            <asp:ListItem Value="Orthopedics">Orthopedics</asp:ListItem>
                            <asp:ListItem Value="Pediatrics">Pediatrics</asp:ListItem>
                            <asp:ListItem Value="Dermatology">Dermatology</asp:ListItem>
                            <asp:ListItem Value="Gastroenterology">Gastroenterology</asp:ListItem>
                            <asp:ListItem Value="General Medicine">General Medicine</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Doctor Name -->
                    <div class="col-md-6 d-flex flex-column">
                        <label class="form-label-custom">Doctor Name <span class="req">*</span></label>
                        <asp:TextBox ID="txtDoctorName" runat="server" CssClass="form-control input-control" Placeholder="e.g., Dr. Rajesh Kumar" autocomplete="off"></asp:TextBox>
                    </div>

                    <!-- Appointment Date-Time -->
                    <div class="col-md-6 d-flex flex-column">
                        <label class="form-label-custom">Appointment Date & Time <span class="req">*</span></label>
                        <asp:TextBox ID="txtApptDate" runat="server" CssClass="form-control input-control" TextMode="DateTimeLocal"></asp:TextBox>
                    </div>

                    <!-- Appointment Type -->
                    <div class="col-md-6 d-flex flex-column">
                        <label class="form-label-custom">Appointment Type</label>
                        <asp:DropDownList ID="ddlApptType" runat="server" CssClass="form-select input-control">
                            <asp:ListItem Value="New">New Visit</asp:ListItem>
                            <asp:ListItem Value="Follow-up">Follow-up</asp:ListItem>
                            <asp:ListItem Value="Emergency">Emergency Visit</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Consultation Fee -->
                    <div class="col-md-6 d-flex flex-column">
                        <label class="form-label-custom">Consultation Fee (INR/USD) <span class="req">*</span></label>
                        <asp:TextBox ID="txtFee" runat="server" CssClass="form-control input-control" Placeholder="0.00" autocomplete="off"></asp:TextBox>
                    </div>

                    <!-- Created By User -->
                    <div class="col-12 d-flex flex-column">
                        <label class="form-label-custom">Created By User ID (Optional)</label>
                        <asp:TextBox ID="txtCreatedByUser" runat="server" CssClass="form-control input-control" Placeholder="Enter User ID of recorder (e.g., receptionist/patient user ID)" autocomplete="off"></asp:TextBox>
                    </div>

                </div>

                <!-- Status Feedback and Submission Zone -->
                <div class="status-panel">
                    <asp:Label ID="lblMessage" runat="server" CssClass="msg-box"></asp:Label>
                    <asp:Button ID="btnBook" runat="server" Text="Confirm and Book Slot" CssClass="btn-submit" OnClick="btnBook_Click" />
                </div>
            </div>

        </div>
    </div>
</asp:Content>