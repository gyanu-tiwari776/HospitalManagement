<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DoctorMaster.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.DoctorMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --primary-teal: #0d9488;  /* CarePulse Theme Color */
            --primary-teal-hover: #0f766e;
            --body-bg: #fafbfd;
            --text-dark: #0f172a;
            --border-color: #e2e8f0;
            --input-bg: #f8fafc;
            --accent-teal-light: rgba(13, 148, 136, 0.08);
        }

        /* 🎯 नया मुख्य फ्रेम जो मास्टर ग्रिड के साथ पेज को अलाइन रखेगा */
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

        .card-panel {
            background: #ffffff;
            border-radius: 20px;
            border: 1px solid rgba(226, 232, 240, 0.8);
            box-shadow: 0 20px 40px rgba(15, 23, 42, 0.035);
            padding: 35px;
            height: 100%;
            box-sizing: border-box;
        }

        /* Section Headings mapping master variables */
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

        /* Premium Floating Inputs System */
        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #475569;
            transition: color 0.2s ease;
        }

        .input-wrapper {
            position: relative;
        }

        .form-group i.input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 16px;
            z-index: 5;
            pointer-events: none;
            transition: color 0.2s ease;
        }

        .form-control {
            width: 100%;
            padding: 13px 16px 13px 44px;
            border: 1.5px solid var(--border-color);
            border-radius: 10px;
            font-size: 14px;
            background-color: var(--input-bg);
            color: var(--text-dark);
            font-weight: 500;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .form-control:focus {
            border-color: var(--primary-teal);
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.12);
            outline: none;
        }

        .form-control:focus ~ i.input-icon {
            color: var(--primary-teal);
        }

        .form-group:hover label {
            color: var(--primary-teal);
        }

        /* Action Controls Buttons */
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

        /* Premium Gridview Matrix Layer */
        .grid-view-container {
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid var(--border-color);
        }

        .grid-view {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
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
            color: #64748b;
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
    <!-- ScriptManager injected at the top to support all UpdatePanels and asynchronous bindings -->
    <asp:ScriptManager ID="SM_DoctorEngine" runat="server" />

    <div class="dashboard-main-panel">
        <div class="workspace-wrapper">
            <!-- Page Title Header Section -->
            <div class="mb-4">
                <h2 style="font-weight: 800; color: var(--dark-teal); font-size: 30px; letter-spacing: -0.5px;">Doctor Onboarding Hub</h2>
            </div>

            <!-- Main Dynamic Grid Workspace -->
            <div class="row g-4 mb-5">
                
                <!-- Registration Section (Left Engine Panel) -->
                <div class="col-lg-5">
                    <div class="card-panel">
                        <div class="section-title">
                            <i class="fa-solid fa-user-plus"></i> Register Clinician
                        </div>
                        
                        <div class="form-group">
                            <label>Doctor Full Name</label>
                            <div class="input-wrapper">
                                <asp:TextBox ID="txtDocName" runat="server" CssClass="form-control" placeholder="Dr. John Doe"></asp:TextBox>
                                <i class="fa-solid fa-user-doctor input-icon"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Medical Specialization</label>
                            <div class="input-wrapper">
                                <asp:TextBox ID="txtSpecialization" runat="server" CssClass="form-control" placeholder="Cardiology / Pediatrics"></asp:TextBox>
                                <i class="fa-solid fa-stethoscope input-icon"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Academic Qualifications</label>
                            <div class="input-wrapper">
                                <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control" placeholder="MD, DM, MBBS"></asp:TextBox>
                                <i class="fa-solid fa-graduation-cap input-icon"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>MCI Registration Number</label>
                            <div class="input-wrapper">
                                <asp:TextBox ID="txtRegNum" runat="server" CssClass="form-control" placeholder="MCI-XXXXX"></asp:TextBox>
                                <i class="fa-solid fa-address-card input-icon"></i>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Consultation Fee (INR)</label>
                            <div class="input-wrapper">
                                <asp:TextBox ID="txtFee" runat="server" CssClass="form-control" placeholder="500" Type="Number"></asp:TextBox>
                                <i class="fa-solid fa-indian-rupee-sign input-icon"></i>
                            </div>
                        </div>

                        <div class="pt-2">
                            <button type="submit" runat="server" id="btnSave" onserverclick="btnSaveDoctor_Click" class="btn-submit">
                                <i class="fa-solid fa-circle-check"></i> Execute Onboard Process
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Live Clinic Data Section (Right Engine Panel) -->
                <div class="col-lg-7">
                    <div class="card-panel">
                        <div class="section-title">
                            <i class="fa-solid fa-list-check"></i> Registered Active Clinicians
                        </div>

                        <div class="grid-view-container">
                            <asp:GridView ID="gvDoctors" runat="server" AutoGenerateColumns="False" CssClass="grid-view" GridLines="None" BorderStyle="None">
                                <Columns>
                                    <asp:BoundField DataField="DoctorID" HeaderText="ID" ItemStyle-Width="60px" />
                                    <asp:BoundField DataField="DoctorName" HeaderText="Clinician" />
                                    <asp:BoundField DataField="Specialization" HeaderText="Specialty" />
                                    <asp:BoundField DataField="RegNumber" HeaderText="Reg No." />
                                    <asp:BoundField DataField="ConsultationFee" HeaderText="Fee" DataFormatString="₹{0:N2}" ItemStyle-CssClass="fw-bold text-dark" />
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="empty-grid-msg">
                                        <i class="fa-solid fa-user-slash"></i>
                                        <span>No active clinicians registered in the system yet.</span>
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