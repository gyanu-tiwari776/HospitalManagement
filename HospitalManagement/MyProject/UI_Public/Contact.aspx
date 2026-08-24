<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="HospitalManagement.MyProject.UI_Public.Contact" Title="Contact Us | CarePulse" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Bootstrap 5 CSS Fallback for sub-module styling streams -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;550;600;700&display=swap" rel="stylesheet" />
    
    <style>
        :root {
            --canvas-bg: #f8fafc;
            --primary-teal: #00796b;
            --dark-teal: #004d40;
            --cyan-highlight: #4dd0e1;
            --text-dark: #1e293b;
            --text-muted: #64748b;
            --panel-white: #ffffff;
            --border-soft: #e2e8f0;
        }

        /* 🎯 पूरी तरह से लाइट थीम और कैनवास बैकग्राउंड से सिंक किया */
        .contact-page-wrapper {
            background-color: var(--canvas-bg);
            color: var(--text-dark);
            font-family: 'Poppins', sans-serif;
            padding: 40px 0;
            width: 100%;
            box-sizing: border-box;
        }

        .nav-link-custom {
            color: var(--text-muted) !important;
            font-weight: 500;
            transition: all 0.3s ease;
            margin-right: 15px;
        }

        .nav-link-custom:hover, .nav-link-custom.active {
            color: var(--primary-teal) !important;
        }

        /* Get In Touch Interactive Title */
        .hover-title {
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-block;
            color: var(--dark-teal) !important;
        }

        /* Enhanced Sub-text Visibility for Hero Section */
        .lead-visible {
            color: var(--text-muted) !important;
            font-size: 1.05rem;
            font-weight: 400;
            line-height: 1.7;
        }

        /* Glowing Info Cards - Light Enterprise Skin */
        .info-card {
            display: flex;
            align-items: center;
            gap: 20px;
            background: var(--panel-white);
            border: 1px solid var(--border-soft);
            padding: 24px;
            border-radius: 16px;
            transition: all 0.25s ease;
            box-shadow: 0 4px 12px rgba(0, 121, 107, 0.01);
        }

        .info-card:hover {
            border-color: var(--primary-teal);
            transform: translateX(4px);
            box-shadow: 0 4px 20px rgba(0, 121, 107, 0.04);
        }

        .info-card i {
            font-size: 20px;
            color: var(--primary-teal);
            width: 50px;
            height: 50px;
            background: rgba(0, 121, 107, 0.05);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(0, 121, 107, 0.12);
        }

        .info-card h5 {
            color: var(--dark-teal) !important;
            font-size: 1.15rem;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .info-card .card-detail-text {
            color: var(--text-dark) !important;
            font-size: 0.95rem;
            font-weight: 500;
            letter-spacing: 0.3px;
        }

        /* Premium Form Card Layout */
        .glass-form-card {
            background: var(--panel-white);
            border: 1px solid var(--border-soft);
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0, 121, 107, 0.02);
            transition: all 0.3s ease;
        }

        .glass-form-card h3 {
            color: var(--dark-teal) !important;
            font-weight: 700;
        }

        .form-label-custom {
            font-size: 0.95rem;
            color: #334155 !important;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-control-custom {
            background: #f1f5f9 !important;
            border: 1.5px solid var(--border-soft) !important;
            color: var(--text-dark) !important;
            border-radius: 10px !important;
            padding: 12px 16px !important;
            transition: all 0.25s ease !important;
        }

        .form-control-custom:focus {
            outline: none !important;
            border-color: var(--primary-teal) !important;
            box-shadow: 0 0 0 4px rgba(0, 121, 107, 0.12) !important;
            background: #ffffff !important;
        }

        .form-control-custom::placeholder {
            color: #94a3b8 !important;
        }

        /* Submit Button with matching Teal Gradient */
        .btn-submit-neon {
            background: linear-gradient(135deg, var(--primary-teal), var(--dark-teal));
            color: #ffffff !important;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 1rem;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 14px rgba(0, 121, 107, 0.2);
            transition: all 0.3s ease;
        }

        .btn-submit-neon:hover {
            transform: translateY(-1.5px);
            box-shadow: 0 6px 20px rgba(0, 121, 107, 0.35);
        }

        .text-cyan {
            color: var(--primary-teal);
        }

        input:-webkit-autofill {
            -webkit-text-fill-color: var(--text-dark) !important;
            -webkit-box-shadow: 0 0 0px 1000px #ffffff inset !important;
            transition: background-color 5000s ease-in-out 0s;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contact-page-wrapper">
        <div class="container">
            <div class="row g-5 align-items-center">
                
                <!-- Left Details Grid Column -->
                <div class="col-lg-6 d-flex flex-column justify-content-center">
                    <h1 class="display-5 fw-bold mb-3 hover-title">Get In <span class="text-cyan">Touch</span></h1>
                    <p class="mb-5 lead-visible">Have questions about appointments, laboratory results, or medical records? Send us a message and our support desk will assist you shortly.</p>
                    
                    <div class="info-card mb-4">
                        <i class="fa-solid fa-phone-flip"></i>
                        <div>
                            <h5>Emergency Desk</h5>
                            <p class="mb-0 card-detail-text">+91 98765 43210 &nbsp;|&nbsp; +91 11 2233 4455</p>
                        </div>
                    </div>

                    <div class="info-card mb-4">
                        <i class="fa-solid fa-envelope"></i>
                        <div>
                            <h5>Email Helpdesk</h5>
                            <p class="mb-0 card-detail-text">support@carepulse.com</p>
                        </div>
                    </div>

                    <div class="info-card">
                        <i class="fa-solid fa-location-dot"></i>
                        <div>
                            <h5>Location Headquarters</h5>
                            <p class="mb-0 card-detail-text">CarePulse Medical Centre, NH-2, Delhi-NCR, India</p>
                        </div>
                    </div>
                </div>

                <!-- Right Form Input Grid Column -->
                <div class="col-lg-6">
                    <div class="glass-form-card">
                        <h3 class="fw-bold mb-4">Send A Message</h3>
                        
                        <!-- Dynamic Alert Control for Messages -->
                        <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success alert-dismissible fade show bg-transparent border-success text-success mb-4" role="alert">
                            <i class="fa-solid fa-circle-check me-2"></i>
                            <asp:Label ID="lblAlertMessage" runat="server"></asp:Label>
                            <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                        </asp:Panel>

                        <!-- Input Elements linked to DB columns -->
                        <div class="mb-3">
                            <label class="form-label-custom">Full Name</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control form-control-custom" Placeholder="John Doe" Required="true"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="form-label-custom">Email Address</label>
                            <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control form-control-custom" Placeholder="name@example.com" TextMode="Email" Required="true"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="form-label-custom">Subject</label>
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control form-control-custom" Placeholder="How can we help you?" Required="true"></asp:TextBox>
                        </div>

                        <div class="mb-4">
                            <label class="form-label-custom">Your Message</label>
                            <asp:TextBox ID="txtMessageText" runat="server" CssClass="form-control form-control-custom" Placeholder="Describe your query detailed here..." TextMode="MultiLine" Rows="5" Required="true"></asp:TextBox>
                        </div>

                        <!-- Click Event explicit binding done -->
                        <asp:Button ID="btnSubmitQuery" runat="server" Text="Send Query Message" CssClass="btn w-100 btn-submit-neon" OnClick="btnSubmitQuery_Click" />
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- Bootstrap 5 JavaScript Bundle Fallback -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>