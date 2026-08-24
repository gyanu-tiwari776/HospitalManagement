<%@ Page Title="Diagnostic Analytics Terminal" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DownloadReports.aspx.cs" Inherits="HospitalManagement.User_Portal.DownloadReportsTerminal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Premium Google Fonts & External Scripts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;550;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        /* CarePulse Corporate Core Palette */
        :root {
            --primary-slate: #0f172a;
            --secondary-slate: #1e293b;
            --teal-accent: #007c70;
            --teal-hover: #03645b;
            --bg-light: #f8fafc;
            --border-light: #e2e8f0;
            --text-dark: #044e43;
            --text-muted: #527974;
            --success-glow: #0d9488;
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

        /* --- Workspace Container Setup --- */
        .lab-content {
            max-width: 1440px;
            margin: 0 auto;
            padding: 20px 15px 40px 15px;
        }
        
        .lab-header {
            margin-bottom: 25px;
            border-bottom: 1px solid var(--border-light);
            padding-bottom: 15px;
        }

        .lab-title-area h1 {
            font-size: 26px;
            font-weight: 800;
            color: var(--primary-slate);
            margin: 0;
            letter-spacing: -0.5px;
        }

        .lab-title-area p {
            color: var(--text-muted);
            margin: 4px 0 0 0;
            font-size: 14px;
            font-weight: 500;
        }

        .lab-card {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid var(--border-light);
            box-shadow: 0 4px 20px -2px rgba(15, 23, 42, 0.05);
            height: 100%;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }

        .card-header-premium {
            background: linear-gradient(135deg, var(--primary-slate) 0%, var(--secondary-slate) 100%);
            padding: 20px 24px;
            color: #ffffff;
            border-bottom: 3px solid var(--teal-accent);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .card-header-premium h2 { margin: 0; font-size: 18px; font-weight: 700; letter-spacing: -0.3px; }
        .card-header-premium i { font-size: 18px; color: #2dd4bf; }
        .card-body-premium { padding: 25px; flex-grow: 1; }
        .form-group-custom { margin-bottom: 18px; position: relative; }
        
        .form-label-custom {
            font-weight: 700; color: var(--text-muted); font-size: 11px; margin-bottom: 6px;
            text-transform: uppercase; letter-spacing: 0.8px; display: block;
        }

        .input-icon-wrapper { position: relative; }
        .input-icon-wrapper i { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; font-size: 14px; }
        
        .form-control-premium {
            width: 100%; padding: 10px 14px 10px 38px; border-radius: 8px; border: 1.5px solid var(--border-light);
            font-weight: 500; background-color: #f8fafc; color: var(--primary-slate); font-size: 14px; transition: all 0.2s ease;
        }

        .form-control-premium:focus { outline: none; border-color: var(--teal-accent); background-color: #ffffff; box-shadow: 0 0 0 4px rgba(0, 124, 112, 0.12); }
        .form-select-premium { padding-left: 38px !important; }
        .btn-submit-lab { background: var(--teal-accent); color: #ffffff; font-weight: 700; font-size: 14px; border: none; padding: 12px 24px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0, 124, 112, 0.2); transition: all 0.2s ease; width: 100%; margin-top: 10px; }
        .btn-submit-lab:hover { background: var(--teal-hover); transform: translateY(-1px); box-shadow: 0 6px 15px rgba(0, 124, 112, 0.3); }
        .lab-table-container { border-radius: 12px; overflow: hidden; border: 1px solid var(--border-light); background: #ffffff; }
        .lab-grid th { background-color: #f1f5f9 !important; color: var(--secondary-slate) !important; font-weight: 700; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; padding: 14px 16px; border-bottom: 2px solid var(--border-light); }
        .lab-grid td { padding: 14px 16px; vertical-align: middle; color: #334155; font-weight: 500; border-bottom: 1px solid #f1f5f9; font-size: 13px; }
        .lab-grid tr:hover { background-color: #f8fafc; }
        .badge-status { padding: 4px 10px; border-radius: 6px; font-weight: 700; font-size: 11px; display: inline-flex; align-items: center; }
        .badge-status.completed { background-color: #ccfbf1; color: #0f766e; }
        .badge-status.pending { background-color: #fef3c7; color: #b45309; }
        .download-btn-link { color: var(--teal-accent); text-decoration: none; font-weight: 700; display: inline-flex; align-items: center; gap: 6px; }
        .download-btn-link:hover { color: var(--teal-hover); }
        @keyframes blink { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; } }
    </style>
    
    <script type="text/javascript">
        function showSweetAlert(type, title, message) {
            Swal.fire({
                icon: type,
                title: title,
                text: message,
                confirmButtonColor: '#007c70'
            });
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- 🛠️ कस्टमाइज्ड पेशेंट पोर्टल हेडर (आईडी मिसमैच पूरी तरह ठीक) -->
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
                <a href="#" class="active-link"><i class="fa-solid fa-file-medical"></i> Lab Reports</a>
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

    <!-- Main Workspace Area -->
    <div class="lab-content">
        <div class="lab-header">
            <div class="lab-title-area">
                <h1>Diagnostic Reports Station</h1>
                <p>Process, structuralize, and commit digital pathology observations</p>
            </div>
        </div>

        <div class="row g-4">
            <!-- LEFT COLUMN -->
            <div class="col-lg-4">
                <div class="lab-card">
                    <div class="card-header-premium">
                        <i class="fa-solid fa-file-medical"></i>
                        <h2>Compute New Entry</h2>
                    </div>
                    <div class="card-body-premium">
                        <div class="form-group-custom">
                            <label class="form-label-custom">Patient UHID Reference</label>
                            <div class="input-icon-wrapper">
                                <i class="fa-solid fa-id-card"></i>
                                <asp:TextBox ID="txtUHID" runat="server" CssClass="form-control-premium" Placeholder="e.g., 1002" autocomplete="off"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group-custom">
                            <label class="form-label-custom">Investigation / Test Profile</label>
                            <div class="input-icon-wrapper">
                                <i class="fa-solid fa-microscope"></i>
                                <asp:TextBox ID="txtTest" runat="server" CssClass="form-control-premium" Placeholder="e.g., CBC, Glucose Level" autocomplete="off"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group-custom">
                            <label class="form-label-custom">Sample Specimen Matrix</label>
                            <div class="input-icon-wrapper">
                                <i class="fa-solid fa-vial"></i>
                                <asp:TextBox ID="txtSample" runat="server" CssClass="form-control-premium" Placeholder="e.g., Whole Blood, Plasma" autocomplete="off"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row g-2">
                            <div class="col-6">
                                <div class="form-group-custom">
                                    <label class="form-label-custom">Observed Value</label>
                                    <div class="input-icon-wrapper">
                                        <i class="fa-solid fa-chart-simple"></i>
                                        <asp:TextBox ID="txtResult" runat="server" CssClass="form-control-premium" Placeholder="14.5 mg/dL" autocomplete="off"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="form-group-custom">
                                    <label class="form-label-custom">Ref. Interval</label>
                                    <div class="input-icon-wrapper">
                                        <i class="fa-solid fa-arrows-left-right"></i>
                                        <asp:TextBox ID="txtRange" runat="server" CssClass="form-control-premium" Placeholder="12.0 - 16.0" autocomplete="off"></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="form-group-custom">
                            <label class="form-label-custom">Execution Pipeline Status</label>
                            <div class="input-icon-wrapper">
                                <i class="fa-solid fa-spinner"></i>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control-premium form-select-premium">
                                    <asp:ListItem Value="Completed" Selected="True">Completed</asp:ListItem>
                                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="form-group-custom mb-4">
                            <label class="form-label-custom">Attach File Attachment</label>
                            <div class="input-icon-wrapper">
                                <i class="fa-solid fa-cloud-arrow-up"></i>
                                <asp:FileUpload ID="fileReport" runat="server" CssClass="form-control-premium" style="padding-top: 8px;" />
                            </div>
                        </div>
                        <asp:Button ID="btnSave" runat="server" Text="Publish Diagnostic Report" CssClass="btn-submit-lab" OnClick="btnSave_Click" />
                    </div>
                </div>
            </div>

            <!-- RIGHT COLUMN -->
            <div class="col-lg-8">
                <div class="lab-card">
                    <div class="card-header-premium d-flex justify-content-between align-items-center">
                        <div class="d-flex align-items-center gap-2">
                            <i class="fa-solid fa-folder-open"></i>
                            <h2>Committed Reports History Catalog</h2>
                        </div>
                        <span class="badge" style="background-color: var(--teal-accent); font-size: 11px;">Server Connected</span>
                    </div>
                    <div class="card-body-premium">
                        <div class="lab-table-container">
                            <asp:GridView ID="gvReports" runat="server" AutoGenerateColumns="False" Width="100%" GridLines="None" CssClass="table lab-grid mb-0" EmptyDataText="No clinical lab evaluations indexed inside this node.">
                                <Columns>
                                    <asp:BoundField DataField="ReportID" HeaderText="Token" />
                                    <asp:BoundField DataField="PatientUHID" HeaderText="UHID" />
                                    <asp:BoundField DataField="TestName" HeaderText="Test Profile" />
                                    <asp:BoundField DataField="SampleType" HeaderText="Specimen" />
                                    <asp:BoundField DataField="TestResultValue" HeaderText="Score" />
                                    <asp:BoundField DataField="NormalRangeReference" HeaderText="Normal Range" />
                                    <asp:TemplateField HeaderText="State">
                                        <ItemTemplate>
                                            <span class='badge-status <%# Eval("ReportStatus").ToString() == "Completed" ? "completed" : "pending" %>'>
                                                <i class='fa-solid <%# Eval("ReportStatus").ToString() == "Completed" ? "fa-circle-check" : "fa-circle-notch fa-spin" %> me-1'></i>
                                                <%# Eval("ReportStatus") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Asset">
                                        <ItemTemplate>
                                            <asp:HyperLink ID="lnkDoc" runat="server" NavigateUrl='<%# Eval("ReportFilePath") %>' 
                                                Visible='<%# Eval("ReportFilePath").ToString() != "N/A" %>' CssClass="download-btn-link" Target="_blank">
                                                <i class="fa-solid fa-arrow-down-to-line"></i>Get File
                                            </asp:HyperLink>
                                            <asp:Label ID="lblNoDoc" runat="server" Text="Empty" ForeColor="#94a3b8" Font-Bold="true" 
                                                Visible='<%# Eval("ReportFilePath").ToString() == "N/A" %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="UploadedDate" HeaderText="Published Date" DataFormatString="{0:dd MMM yyyy}" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>