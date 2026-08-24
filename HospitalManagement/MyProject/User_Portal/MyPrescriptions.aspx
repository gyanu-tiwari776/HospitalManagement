<%@ Page Title="My Prescriptions" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyPrescriptions.aspx.cs" Inherits="HospitalManagement.User_Portal.MyPrescriptions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Bootstrap 5.3 CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        /* CarePulse Corporate Color Palette */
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

        /* --- Grid Layout Container --- */
        .main-wrapper {
            padding: 20px 20px 40px 20px;
            background-color: var(--bg-light);
        }

        .booking-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-light);
            height: 100%;
        }

        .card-header-custom {
            background: linear-gradient(135deg, var(--primary-slate) 0%, var(--secondary-slate) 100%);
            padding: 22px 28px;
            color: #ffffff;
            border-radius: 15px 15px 0 0;
            border-bottom: 4px solid var(--teal-accent);
        }

        .card-header-custom h2 {
            margin: 0;
            font-size: 20px;
            font-weight: 600;
            letter-spacing: -0.5px;
        }

        .card-body-custom {
            padding: 30px;
        }

        .form-label-custom {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: var(--text-muted);
            margin-bottom: 6px;
        }

        .input-control {
            padding: 11px 14px;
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

        .btn-submit {
            background-color: var(--teal-accent);
            color: #ffffff;
            font-size: 15px;
            font-weight: 600;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(13, 148, 136, 0.25);
            width: 100%;
        }

        .btn-submit:hover {
            background-color: var(--teal-hover);
            transform: translateY(-1px);
        }

        /* --- Prescription Timeline / History Stream --- */
        .history-scroll {
            max-height: 650px;
            overflow-y: auto;
            padding-right: 5px;
        }

        .prescription-item {
            background: #f8fafc;
            padding: 20px;
            margin-bottom: 18px;
            border-radius: 0 12px 12px 0;
            border: 1px solid var(--border-light);
            border-left: 4px solid var(--teal-accent);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .prescription-item:hover {
            transform: translateX(3px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.03);
        }

        .doc-meta {
            font-size: 16px;
            font-weight: 700;
            color: var(--primary-slate);
        }

        .date-badge {
            font-size: 12px;
            background: #e2e8f0;
            color: var(--text-dark);
            padding: 3px 10px;
            border-radius: 20px;
            font-weight: 500;
        }

        @media (max-width: 768px) {
            .main-wrapper { padding-top: 15px; }
            .patient-header-nav { flex-direction: column; gap: 15px; padding: 15px; }
            .patient-menu-links { flex-wrap: wrap; justify-content: center; gap: 15px; }
        }
        @keyframes blink { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- 🛠️ कस्टमाइज्ड पेशेंट पोर्टल हेडर (ID Mismatch Fixed) -->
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
                <asp:HyperLink ID="lnkHeaderBook" runat="server"><i class="fa-solid fa-calendar-check"></i> Book Appointment</asp:HyperLink>
            </li>
            <li>
                <a href="#" class="active-link"><i class="fa-solid fa-prescription"></i> Prescriptions</a>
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

    <div class="main-wrapper">
        <div class="row g-4">
            
            <!-- LEFT COLUMN: Creation Block -->
            <div class="col-lg-4">
                <div class="booking-card">
                    <div class="card-header-custom">
                        <h2>Create New Prescription</h2>
                    </div>
                    <div class="card-body-custom">
                        <div class="mb-3 d-flex flex-column">
                            <label class="form-label-custom">Patient UHID</label>
                            <asp:TextBox ID="txtUHID" runat="server" CssClass="form-control input-control" Placeholder="e.g. 1003" autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="mb-3 d-flex flex-column">
                            <label class="form-label-custom">Doctor Name</label>
                            <asp:TextBox ID="txtDoctor" runat="server" CssClass="form-control input-control" Placeholder="Doctor Name" autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="mb-3 d-flex flex-column">
                            <label class="form-label-custom">Diagnosis</label>
                            <asp:TextBox ID="txtDiagnosis" runat="server" CssClass="form-control input-control" Placeholder="Diagnosis details" autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="mb-3 d-flex flex-column">
                            <label class="form-label-custom">Medication Details</label>
                            <asp:TextBox ID="txtMedicines" runat="server" CssClass="form-control input-control" TextMode="MultiLine" Rows="3" Placeholder="Enter medicines instructions..."></asp:TextBox>
                        </div>
                        <div class="mb-3 d-flex flex-column">
                            <label class="form-label-custom">Next Follow-Up Date</label>
                            <asp:TextBox ID="txtFollowUp" runat="server" CssClass="form-control input-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="mb-4 d-flex flex-column">
                            <label class="form-label-custom">Doctor Notes</label>
                            <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control input-control" TextMode="MultiLine" Rows="2" Placeholder="Additional parameters..."></asp:TextBox>
                        </div>

                        <asp:Button ID="btnSave" runat="server" Text="Save & Emit Prescription" CssClass="btn-submit" OnClick="btnSave_Click" />
                        
                        <div class="mt-3 text-center">
                            <asp:Label ID="lblMsg" runat="server" Font-Size="14px" Font-Bold="true"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- RIGHT COLUMN: Interactive History Panel -->
            <div class="col-lg-8">
                <div class="booking-card">
                    <div class="card-header-custom d-flex justify-content-between align-items-center">
                        <h2>Prescription Audit Stream</h2>
                        <span class="badge bg-teal" style="background-color: var(--teal-accent)">Live Updates Connected</span>
                    </div>
                    <div class="card-body-custom">
                        <div class="history-scroll">
                            <asp:Repeater ID="rptPrescriptions" runat="server">
                                <ItemTemplate>
                                    <div class="prescription-item">
                                        <div class="d-flex justify-content-between align-items-center mb-2">
                                            <div class="doc-meta">Dr. <%# Eval("DoctorName") %></div>
                                            <div class="date-badge"><%# Eval("PrescriptionDate", "{0:dd MMM yyyy}") %></div>
                                        </div>
                                        <div class="mb-1" style="font-size: 14px;">
                                            <strong style="color: var(--text-muted)">Diagnosis:</strong> 
                                            <span style="color: var(--primary-slate); font-weight: 500;"><%# Eval("Diagnosis") %></span>
                                        </div>
                                        <div class="mb-2" style="font-size: 14px; background: #ffffff; padding: 8px 12px; border-radius: 6px; border: 1px dashed #cbd5e1;">
                                            <strong style="color: var(--teal-accent)">Meds Specified:</strong> 
                                            <span style="color: #475569;"><%# Eval("MedicinesText") %></span>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center pt-1">
                                            <span style="font-size: 12px; color: var(--success); font-weight: 600;">
                                                ➔ Next Follow-up: <%# Eval("FollowUpDate", "{0:dd MMM yyyy}") %>
                                            </span>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>