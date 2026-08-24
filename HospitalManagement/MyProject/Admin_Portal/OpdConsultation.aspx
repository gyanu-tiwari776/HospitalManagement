<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OpdConsultation.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.OpdConsultation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --primary-teal: #0d9488;  /* CarePulse Core Brand Color */
            --primary-teal-hover: #0f766e;
            --body-bg: #fafbfd;
            --text-dark: #0f172a;
            --border-color: #e2e8f0;
            --input-bg: #f8fafc;
            --accent-teal-light: rgba(13, 148, 136, 0.08);
            --text-muted: #64748b;
        }

        /* 🎯 नया मुख्य फ्रेम जो मास्टर ग्रिड के साथ पेज के बूटस्ट्रैप ग्रिड को बांध कर रखेगा */
        .dashboard-main-panel { 
            width: 100%;
            box-sizing: border-box; 
            display: flex; 
            flex-direction: column; 
        }

        /* Standalone Workspace Layout Wrapper inside master canvas */
        .workspace-wrapper {
            width: 100%;
            box-sizing: border-box;
        }

        /* --- Medical Split Dashboard Cards --- */
        .card-panel {
            background: #ffffff;
            border-radius: 20px;
            border: 1px solid rgba(226, 232, 240, 0.8);
            box-shadow: 0 20px 40px rgba(15, 23, 42, 0.035);
            padding: 35px;
            height: 100%;
            box-sizing: border-box;
        }

        /* Section Headings */
        .section-title {
            font-size: 18px;
            color: var(--dark-teal);
            font-weight: 700;
            margin-bottom: 28px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f1f5f9;
            display: flex;
            align-items: center;
            gap: 12px;
            letter-spacing: -0.2px;
        }

        .section-title i {
            color: var(--primary-teal);
            font-size: 18px;
            background: var(--accent-teal-light);
            padding: 8px;
            border-radius: 8px;
        }

        /* Form Subtitles/Dividers */
        .form-section-divider {
            color: var(--text-muted);
            margin: 25px 0 15px 0;
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px dashed #cbd5e1;
            padding-bottom: 6px;
        }

        /* --- Premium Floating Inputs --- */
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #475569;
            transition: color 0.2s ease;
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 1.5px solid var(--border-color);
            border-radius: 10px;
            font-size: 14px;
            background-color: var(--input-bg);
            color: var(--text-dark);
            font-weight: 500;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            box-sizing: border-box;
        }

        .form-control:focus {
            border-color: var(--primary-teal);
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.12);
            outline: none;
        }

        .form-group:hover label {
            color: var(--primary-teal);
        }

        /* Consulting Fee Premium Badge */
        .fee-badge {
            display: inline-block;
            padding: 6px 14px;
            background: var(--accent-teal-light);
            color: var(--primary-teal);
            border-radius: 8px;
            font-weight: 700;
            font-size: 13px;
            margin-top: 8px;
            border: 1px solid rgba(13, 148, 136, 0.15);
        }

        /* --- Executable Prescription Button --- */
        .btn-submit {
            background: linear-gradient(135deg, var(--primary-teal) 0%, #0f766e 100%);
            color: #ffffff;
            padding: 14px 24px;
            border: none;
            border-radius: 30px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 4px 15px rgba(13, 148, 136, 0.25);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(13, 148, 136, 0.35);
        }

        /* Adds the checkmark icon dynamically inside the server control button */
        .btn-submit::before {
            content: "\f058"; /* FontAwesome check-circle unicode */
            font-family: "Font Awesome 6 Free";
            font-weight: 900;
            font-size: 16px;
        }

        /* --- Premium Table & Gridview UI --- */
        .grid-view-container {
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid var(--border-color);
        }

        .grid-view {
            width: 100%;
            border-collapse: collapse;
            font-size: 13.5px;
            background: white;
            margin: 0;
        }

        .grid-view th {
            background-color: #f8fafc;
            color: var(--dark-teal);
            font-weight: 700;
            text-align: left;
            padding: 16px;
            border-bottom: 2px solid var(--border-color);
        }

        .grid-view td {
            padding: 16px;
            border-bottom: 1px solid #f1f5f9;
            color: #334155;
            font-weight: 500;
        }

        .grid-view tr:last-child td {
            border-bottom: none;
        }

        .grid-view tr:hover {
            background-color: rgba(13, 148, 136, 0.02);
        }

        .empty-grid-msg {
            padding: 40px 20px;
            color: var(--text-muted);
            font-weight: 500;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 12px;
        }

        .empty-grid-msg i {
            font-size: 36px;
            color: #cbd5e1;
        }
    </style>

    <script type="text/javascript">
        window.triggerAlert = function (status, headline, bodyText) {
            if (typeof firePremiumAlert === "function") {
                firePremiumAlert(headline, bodyText, status);
            } else {
                Swal.fire({
                    icon: status,
                    title: headline,
                    text: bodyText,
                    confirmButtonColor: '#0d9488'
                });
            }
        };
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager Injected to Support Dynamic Postbacks and Async Extensions Seamlessly -->
    <asp:ScriptManager ID="smOpdEngine" runat="server" />

    <div class="dashboard-main-panel">
        <div class="workspace-wrapper">
            <!-- Page Title Header Section -->
            <div class="mb-4">
                <h2 style="font-weight: 800; color: var(--dark-teal); font-size: 30px; letter-spacing: -0.5px;">Outpatient Consultation Desk</h2>
            </div>

            <!-- Modern Fluid Layout split -->
            <div class="row g-4 mb-5">
                
                <!-- Left Section: Clinical Diagnosis Panel -->
                <div class="col-lg-6">
                    <div class="card-panel">
                        <div class="section-title">
                            <i class="fa-solid fa-file-medical"></i> Clinical Examination Case
                        </div>

                        <!-- Dropdowns in Grid -->
                        <div class="row g-3">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Select Patient (UHID)</label>
                                    <asp:DropDownList ID="ddlPatient" runat="server" CssClass="form-control"></asp:DropDownList>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Consulting Doctor</label>
                                    <asp:DropDownList ID="ddlDoctor" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDoctor_SelectedIndexChanged"></asp:DropDownList>
                                    <asp:Label ID="lblDocFee" runat="server" CssClass="fee-badge" Text="Fee: ₹0.00"></asp:Label>
                                </div>
                            </div>
                        </div>

                        <!-- Vitals Grid -->
                        <div class="form-section-divider">Patient Vitals</div>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Blood Pressure (BP)</label>
                                    <asp:TextBox ID="txtBP" runat="server" CssClass="form-control" placeholder="120/80"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Pulse (bpm)</label>
                                    <asp:TextBox ID="txtPulse" runat="server" CssClass="form-control" placeholder="72" Type="Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>Temperature (°F)</label>
                                    <asp:TextBox ID="txtTemperature" runat="server" CssClass="form-control" placeholder="98.4"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <!-- Clinical notes inputs -->
                        <div class="form-section-divider">Medical Findings & Plan</div>
                        <div class="form-group">
                            <label>Chief Complaints / Symptoms</label>
                            <asp:TextBox ID="txtSymptoms" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Patient reports high fever and persistent dry cough since 3 days..."></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label>Diagnosis & Clinical Notes</label>
                            <asp:TextBox ID="txtDiagnosis" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Acute Viral Pharyngitis / Suspected Influenza..."></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label>Rx - Prescribed Medicines & Dosage</label>
                            <asp:TextBox ID="txtPrescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="1. Tab Paracetamol 650mg -- 1-1-1 (After Food)&#10;2. Syrup Tossex 10ml -- 0-0-1 (At Bedtime)"></asp:TextBox>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label>Follow-up Review Date</label>
                                    <asp:TextBox ID="txtFollowUpDate" runat="server" CssClass="form-control" Type="Date"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="pt-2">
                            <asp:Button ID="btnSaveConsultation" runat="server" OnClick="btnSaveConsultation_Click" 
                                CssClass="btn-submit" Text="Log Consultation & Generate Record" />
                        </div>
                    </div>
                </div>

                <!-- Right Section: Medical Records / Live consultations log -->
                <div class="col-lg-6">
                    <div class="card-panel">
                        <div class="section-title">
                            <i class="fa-solid fa-clock-history"></i> Today's Consultation Log
                        </div>

                        <div class="grid-view-container">
                            <asp:GridView ID="gvConsultations" runat="server" AutoGenerateColumns="False" CssClass="grid-view" GridLines="None">
                                <Columns>
                                    <asp:BoundField DataField="ConsultationID" HeaderText="ID" ItemStyle-Width="50px" />
                                    <asp:BoundField DataField="PatientName" HeaderText="Patient Name" />
                                    <asp:BoundField DataField="DoctorName" HeaderText="Consultant" />
                                    <asp:BoundField DataField="Vitals" HeaderText="Vitals (BP/P/T)" />
                                    <asp:BoundField DataField="Diagnosis" HeaderText="Diagnosis">
                                        <ItemStyle Width="180px" Wrap="true" />
                                    </asp:BoundField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="empty-grid-msg">
                                        <i class="fa-solid fa-notes-medical"></i>
                                        <span>No clinical consultations recorded today.</span>
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</asp:Content>