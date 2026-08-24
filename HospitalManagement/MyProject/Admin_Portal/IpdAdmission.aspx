<%@ Page Title="IPD Admission Desk" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="IpdAdmission.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.IpdAdmission" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            /* CarePulse Modern Light Palette */
            --bg-light-base: #F8FAFC;     /* Extremely clean light-slate page background */
            --card-white: #FFFFFF;        /* Pure white for containers/cards */
            --text-navy: #0B1F3F;         /* Dark navy for titles and main headers */
            --text-dark: #334155;          /* Charcoal gray for body and labels */
            --text-muted: #64748B;        /* Neutral gray for icons and descriptions */
            --primary-teal: #0D9488;      /* Vibrant Teal color for key UI points */
            --primary-hover: #0F766E;     /* Darker teal for interactions */
            --input-bg: #F1F5F9;          /* Soft light gray fill for inputs */
            --border-soft: #E2E8F0;       /* Fine boundary lines */
            --cyan-accent: #4dd0e1;
            --dark-teal: #004d40;
        }

        /* --- PAGE CONTENT & LAYOUT --- */
        .page-wrapper {
            padding: 40px;
            max-width: 1440px;
            margin: 0 auto;
            box-sizing: border-box;
        }

        .page-header h2 {
            color: var(--dark-teal);
            font-weight: 700;
            margin: 0;
            font-size: 28px;
            letter-spacing: -0.5px;
        }

        .page-header p {
            color: var(--text-muted);
            margin: 6px 0 30px 0;
            font-size: 14.5px;
        }

        .main-layout {
            display: grid;
            grid-template-columns: 1.2fr 1.8fr;
            gap: 30px;
            align-items: start;
        }

        @media (max-width: 1150px) {
            .main-layout { grid-template-columns: 1fr; }
        }

        /* White rounded cards */
        .panel-card {
            background: var(--card-white);
            border-radius: 16px;
            padding: 30px;
            border: 1px solid var(--border-soft);
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.03);
            box-sizing: border-box;
            position: relative;
            overflow: hidden;
        }
        
        .panel-card::before {
            content: ''; position: absolute; top: 0; left: 0; right: 0;
            height: 4px; background: linear-gradient(90deg, var(--primary-teal), var(--cyan-accent));
        }

        .panel-title {
            font-size: 16px;
            color: var(--dark-teal);
            font-weight: 700;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            padding-bottom: 12px;
            border-bottom: 2px solid var(--border-soft);
        }

        .panel-title i {
            color: var(--primary-teal);
            font-size: 18px;
        }

        /* --- COMPONENT INPUTS WITH INTEGRATED ICONS --- */
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--dark-teal);
            font-weight: 600;
            font-size: 13.5px;
        }

        .input-icon-wrapper {
            position: relative;
            display: flex;
            align-items: center;
            width: 100%;
        }

        .input-icon {
            position: absolute;
            left: 16px;
            color: var(--text-muted);
            font-size: 15px;
            pointer-events: none;
            z-index: 10;
        }

        /* Custom Modern Inputs */
        .form-control-custom, .form-select-custom {
            width: 100%;
            padding: 13px 16px 13px 45px;
            border: 1px solid transparent;
            border-radius: 8px;
            color: var(--text-dark);
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            background-color: var(--input-bg);
            transition: all 0.2s ease;
            box-sizing: border-box;
        }

        .form-control-custom:focus, .form-select-custom:focus {
            background-color: #FFFFFF;
            border-color: var(--primary-teal);
            box-shadow: 0 0 0 3px rgba(0, 121, 107, 0.12);
            outline: none;
        }

        textarea.form-control-custom {
            padding-left: 16px !important;
        }

        .search-group {
            display: flex;
            gap: 8px;
            width: 100%;
        }

        .btn-search-custom {
            background-color: var(--primary-teal);
            border: none;
            color: #ffffff !important;
            width: 48px;
            height: 48px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.2s ease;
            flex-shrink: 0;
            box-shadow: 0 4px 12px rgba(0, 121, 107, 0.15);
        }

        .btn-search-custom:hover {
            background-color: var(--primary-hover);
        }

        .status-box {
            background: #F0FDF4;
            border: 1px solid #BBF7D0;
            border-radius: 8px;
            padding: 14px;
            margin-top: 15px;
            font-size: 13px;
            color: #166534;
            display: none;
            line-height: 1.6;
        }

        .status-box.active {
            display: block;
        }

        /* Primary Teal Action Button */
        .btn-action-custom {
            background: linear-gradient(135deg, var(--primary-teal), var(--dark-teal));
            border: none;
            color: #ffffff !important;
            padding: 12px 32px;
            font-weight: 600;
            border-radius: 30px;
            cursor: pointer;
            transition: all 0.2s ease;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            box-shadow: 0 4px 14px rgba(0, 121, 107, 0.2);
        }

        .btn-action-custom:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(0, 121, 107, 0.3);
        }

        .btn-container-right {
            display: flex;
            justify-content: flex-end;
            margin-top: 25px;
        }

        /* --- MODERN LIGHT TABLE / GRIDVIEW STYLE --- */
        .grid-container {
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid var(--border-soft);
        }

        .corporate-grid {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
            background: #FFFFFF;
        }

        .corporate-grid th {
            background-color: #F8FAFC;
            color: var(--primary-teal);
            font-weight: 600;
            text-align: left;
            padding: 14px 18px;
            border-bottom: 1px solid var(--border-soft);
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .corporate-grid td {
            padding: 14px 18px;
            border-bottom: 1px solid var(--border-soft);
            color: var(--text-dark);
            font-size: 13.5px;
            vertical-align: middle;
        }

        .corporate-grid tr:hover {
            background-color: #F8FAFC;
        }

        /* Status Badges */
        .badge {
            padding: 5px 12px;
            border-radius: 50px;
            font-size: 11px;
            font-weight: 600;
            display: inline-block;
            text-transform: uppercase;
        }

        .badge-admitted {
            background: #DCFCE7;
            color: #15803D;
        }

        .badge-discharged {
            background: #F1F5F9;
            color: #475569;
        }
    </style>
    
    <script type="text/javascript">
        window.triggerAlert = (type, title, message) => {
            if (typeof firePremiumAlert === "function") {
                firePremiumAlert(title, message, type);
            } else {
                Swal.fire({
                    icon: type,
                    title: title,
                    text: message,
                    background: '#ffffff',
                    color: '#0B1F3F',
                    confirmButtonColor: '#0D9488'
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager injected at the top to support asynchronous controls securely -->
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <asp:UpdatePanel ID="UP_AdmissionEngine" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="page-wrapper">
                <div class="page-header">
                    <h2>In-Patient Department (IPD) Admission Desk</h2>
                    <p>Allocate floor beds, track patient admission registry logs, and record clinical provisional diagnosis metrics securely.</p>
                </div>

                <div class="main-layout">
                    
                    <!-- Left Panel: Form Card -->
                    <div class="panel-card">
                        <div class="panel-title">
                            <i class="fa-solid fa-bed-pulse"></i> Admission Request
                        </div>
                        
                        <div class="form-group">
                            <label>Patient Registry Search (UHID / Mobile)</label>
                            <div class="search-group">
                                <div class="input-icon-wrapper">
                                    <i class="fa-solid fa-user input-icon"></i>
                                    <asp:TextBox ID="txtSearchPatient" runat="server" CssClass="form-control-custom" Placeholder="e.g. 1001 or 98765xxxxx" />
                                </div>
                                <asp:LinkButton ID="lnkSearch" runat="server" CssClass="btn-search-custom" OnClick="lnkSearch_Click">
                                    <i class="fa-solid fa-magnifying-glass"></i>
                                </asp:LinkButton>
                            </div>
                            <div id="divPatientMeta" runat="server" class="status-box">
                                <i class="fa-solid fa-circle-user" style="margin-right: 5px;"></i> 
                                <strong>Name:</strong> <asp:Label ID="lblMetaName" runat="server" Text="- " /> <br />
                                <i class="fa-solid fa-venus-mars" style="margin-right: 4px;"></i> 
                                <strong>Demographics:</strong> <asp:Label ID="lblMetaDetails" runat="server" Text="-" />
                                <asp:HiddenField ID="hfUHID" runat="server" />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 form-group">
                                <label>Bed Allocation</label>
                                <div class="input-icon-wrapper">
                                    <i class="fa-solid fa-bed input-icon"></i>
                                    <asp:DropDownList ID="ddlBeds" runat="server" CssClass="form-select-custom">
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-6 form-group">
                                <label>Admission Status</label>
                                <div class="input-icon-wrapper">
                                    <i class="fa-solid fa-shield-halved input-icon"></i>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select-custom">
                                        <asp:ListItem Value="Admitted">Admitted</asp:ListItem>
                                        <asp:ListItem Value="Discharged">Discharged</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Admission Date & Time</label>
                            <div class="input-icon-wrapper">
                                <i class="fa-regular fa-calendar input-icon"></i>
                                <asp:TextBox ID="txtDate" runat="server" CssClass="form-control-custom" TextMode="DateTimeLocal" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Primary Diagnosis Summary</label>
                            <asp:TextBox ID="txtReason" runat="server" CssClass="form-control-custom" TextMode="MultiLine" Rows="4" Placeholder="Describe clinical diagnosis requiring continuous ward monitoring..." />
                        </div>

                        <div class="btn-container-right">
                            <asp:LinkButton ID="btnAdmit" runat="server" CssClass="btn-action-custom" OnClick="btnAdmit_Click">
                                Execute IPD Admission
                            </asp:LinkButton>
                        </div>
                    </div>

                    <!-- Right Panel: Grid Census -->
                    <div class="panel-card">
                        <div class="panel-title">
                            <i class="fa-solid fa-users-rectangle"></i> Live Floor Census (Active Admissions)
                        </div>
                        <div class="grid-container">
                            <asp:GridView ID="gvAdmissions" runat="server" AutoGenerateColumns="False" 
                                CssClass="corporate-grid" GridLines="None" DataKeyNames="AdmissionID">
                                <Columns>
                                    <asp:BoundField DataField="AdmissionID" HeaderText="ID" HeaderStyle-Width="50px" />
                                    <asp:BoundField DataField="PatientUHID" HeaderText="Patient UHID" HeaderStyle-Width="110px" />
                                    <asp:BoundField DataField="BedID" HeaderText="Bed ID" HeaderStyle-Width="70px" />
                                    <asp:BoundField DataField="AdmissionDate" HeaderText="Admit Date" DataFormatString="{0:dd-MMM-yyyy HH:mm}" HeaderStyle-Width="140px" />
                                    <asp:BoundField DataField="PrimaryDiagnosis" HeaderText="Primary Diagnosis" />
                                    <asp:TemplateField HeaderText="Status" HeaderStyle-Width="100px">
                                        <ItemTemplate>
                                            <span class='<%# Eval("AdmissionStatus").ToString() == "Admitted" ? "badge badge-admitted" : "badge badge-discharged" %>'>
                                                <%# Eval("AdmissionStatus") %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>