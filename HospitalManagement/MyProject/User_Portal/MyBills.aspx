<%@ Page Title="Manage Bills" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyBills.aspx.cs" Inherits="HospitalManagement.User_Portal.MyBills" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Latest Bootstrap 5, FontAwesome & Premium Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;550;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />

    <style>
        /* CarePulse Project Theme Color Palette */
        :root {
            --primary-slate: #0f172a;
            --secondary-slate: #1e293b;
            --teal-accent: #007c70;
            --teal-hover: #03645b;
            --bg-light: #f8fafc;
            --border-light: #e2e8f0;
            --text-muted: #527974;
            --accent-teal: #0d6b5e;
            --border-color: #e2e8f0;
            --text-main: #1e293b;
        }

        /* 🛠️ पुराने डिफ़ॉल्ट एडमिन हेडर को पूरी तरह रिमूव करने के लिए CSS */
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

        /* --- Structural Form Layout Architecture --- */
        .bill-workspace {
            max-width: 950px;
            margin: 0 auto;
            padding: 20px 20px 40px 20px;
            background-color: var(--bg-light);
        }

        .bill-container {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid var(--border-light);
            box-shadow: 0 4px 20px -2px rgba(15, 23, 42, 0.05);
            overflow: hidden;
        }

        .card-header-premium {
            background: linear-gradient(135deg, var(--primary-slate) 0%, var(--secondary-slate) 100%);
            padding: 22px 30px;
            color: #ffffff;
            border-bottom: 3px solid var(--teal-accent);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .card-header-premium h2 {
            margin: 0;
            font-size: 20px;
            font-weight: 700;
            letter-spacing: -0.3px;
        }

        .card-header-premium i {
            font-size: 20px;
            color: #2dd4bf;
        }

        .form-body-premium {
            padding: 35px 30px;
        }

        .form-field-custom {
            margin-bottom: 22px;
        }

        .form-label-custom {
            font-weight: 700;
            color: var(--text-muted);
            font-size: 11px;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            display: block;
        }

        .input-icon-wrapper {
            position: relative;
        }

        .input-icon-wrapper i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 14px;
        }

        .form-control-premium {
            width: 100%;
            padding: 11px 14px 11px 38px;
            border-radius: 8px;
            border: 1.5px solid var(--border-light);
            font-weight: 500;
            background-color: #f8fafc;
            color: var(--primary-slate);
            font-size: 14px;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .form-control-premium:focus {
            outline: none;
            border-color: var(--teal-accent);
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(0, 124, 112, 0.12);
        }

        .btn-submit-premium {
            background: var(--teal-accent);
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            border: none;
            padding: 14px 28px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 124, 112, 0.2);
            transition: all 0.2s ease;
            cursor: pointer;
            width: 100%;
            margin-top: 10px;
        }

        .btn-submit-premium:hover {
            background: var(--teal-hover);
            transform: translateY(-1px);
            box-shadow: 0 6px 15px rgba(0, 124, 112, 0.3);
        }
        @keyframes blink { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- 🛠️ कस्टमाइज्ड पेशेंट पोर्टल हेडर (कंट्रोल आईडी सिंक फिक्स्ड) -->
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
                <asp:HyperLink ID="lnkHeaderPrescriptions" runat="server"><i class="fa-solid fa-prescription"></i> Prescriptions</asp:HyperLink>
            </li>
            <li>
                <asp:HyperLink ID="lnkHeaderReports" runat="server"><i class="fa-solid fa-file-medical"></i> Lab Reports</asp:HyperLink>
            </li>
            <li>
                <a href="#" class="active-link"><i class="fa-solid fa-credit-card"></i> Billing</a>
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

    <!-- Main Workspace Area -->
    <div class="bill-workspace">
        <div class="bill-container">
            
            <div class="card-header-premium">
                <i class="fa-solid fa-file-invoice-dollar"></i>
                <h2>Generate Patient Bill</h2>
            </div>

            <div class="form-body-premium">
                <div class="row">
                    
                    <div class="col-md-6 form-field-custom">
                        <label class="form-label-custom">Patient UHID</label>
                        <div class="input-icon-wrapper">
                            <i class="fa-solid fa-id-card"></i>
                            <asp:TextBox ID="txtUHID" runat="server" CssClass="form-control-premium" Placeholder="Enter Patient ID" autocomplete="off"></asp:TextBox>
                        </div>
                    </div>

                    <div class="col-md-6 form-field-custom">
                        <label class="form-label-custom">Payment Mode</label>
                        <div class="input-icon-wrapper">
                            <i class="fa-solid fa-credit-card"></i>
                            <asp:DropDownList ID="ddlMode" runat="server" CssClass="form-control-premium" style="padding-left: 38px !important;">
                                <asp:ListItem>Cash</asp:ListItem>
                                <asp:ListItem>Card</asp:ListItem>
                                <asp:ListItem>UPI</asp:ListItem>
                                <asp:ListItem>Insurance</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="col-md-6 form-field-custom">
                        <label class="form-label-custom">Consultation Fees</label>
                        <div class="input-icon-wrapper">
                            <i class="fa-solid fa-user-doctor"></i>
                            <asp:TextBox ID="txtFees" runat="server" CssClass="form-control-premium" Text="0.00" autocomplete="off"></asp:TextBox>
                        </div>
                    </div>

                    <div class="col-md-6 form-field-custom">
                        <label class="form-label-custom">Medicine Charges</label>
                        <div class="input-icon-wrapper">
                            <i class="fa-solid fa-pills"></i>
                            <asp:TextBox ID="txtMedicine" runat="server" CssClass="form-control-premium" Text="0.00" autocomplete="off"></asp:TextBox>
                        </div>
                    </div>

                    <div class="col-md-6 form-field-custom">
                        <label class="form-label-custom">Lab Charges</label>
                        <div class="input-icon-wrapper">
                            <i class="fa-solid fa-flask-vial"></i>
                            <asp:TextBox ID="txtLab" runat="server" CssClass="form-control-premium" Text="0.00" autocomplete="off"></asp:TextBox>
                        </div>
                    </div>

                    <div class="col-md-6 form-field-custom">
                        <label class="form-label-custom">GST/Tax Amount</label>
                        <div class="input-icon-wrapper">
                            <i class="fa-solid fa-percent"></i>
                            <asp:TextBox ID="txtTax" runat="server" CssClass="form-control-premium" Text="0.00" autocomplete="off"></asp:TextBox>
                        </div>
                    </div>

                </div>

                <div class="row mt-2">
                    <div class="col-12">
                        <asp:Button ID="btnSave" runat="server" Text="Save & Generate Bill" CssClass="btn-submit-premium" OnClick="btnSave_Click" />
                        <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:20px; font-weight:700; font-size:14px; text-align:center;"></asp:Label>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>