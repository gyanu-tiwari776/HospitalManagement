<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PatientRegistration.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.PatientRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --primary-teal: #0d9488;  /* Glowing Medical Teal */
            --primary-teal-hover: #0f766e;
            --body-bg: #f4f7f9;
            --text-dark: #0f172a;
            --border-color: #e2e8f0;
            --input-bg: #f8fafc;
        }

        /* 🎯 पुराना क्लैश करने वाला फ्रेम हटाकर सीधा साफ़ पैडिंग ब्लॉक सेट किया */
        .dashboard-main-panel { 
            width: 100%;
            box-sizing: border-box; 
            display: flex; 
            flex-direction: column; 
        }

        /* --- Layout Container & Cards --- */
        .workspace-wrapper {
            width: 100%;
            box-sizing: border-box;
        }

        .form-container {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid var(--border-color);
            box-shadow: 0 10px 30px rgba(0,0,0,0.02);
            padding: 30px;
            margin-bottom: 30px;
            box-sizing: border-box;
        }

        /* Section Titles matched from mockup */
        .section-title {
            font-size: 16px;
            color: #0f172a;
            font-weight: 700;
            margin-bottom: 24px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f1f5f9;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            color: var(--primary-teal);
        }

        /* --- Premium Input Form Controls --- */
        .form-group {
            position: relative;
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 8px;
            color: #1e293b;
        }

        .form-group i.input-icon {
            position: absolute;
            left: 15px;
            top: 40px;
            color: #94a3b8;
            font-size: 15px;
            z-index: 5;
            pointer-events: none;
        }

        .form-control, .form-select {
            width: 100%;
            padding: 12px 16px 12px 42px;
            border: 1.5px solid var(--border-color);
            border-radius: 8px;
            font-size: 14px;
            background-color: var(--input-bg);
            color: var(--text-dark);
            font-weight: 500;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            box-sizing: border-box;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-teal);
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.12);
            outline: none;
        }

        /* Custom Textarea styling */
        .form-address {
            height: 140px !important;
            resize: none;
            padding-top: 14px;
        }

        /* --- Premium Action Button --- */
        .btn-submit {
            background-color: var(--primary-teal);
            color: #ffffff;
            padding: 14px 32px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(13, 148, 136, 0.2);
        }

        .btn-submit:hover {
            background-color: var(--primary-teal-hover);
            transform: translateY(-1.5px);
            box-shadow: 0 6px 18px rgba(13, 148, 136, 0.3);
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
    <asp:ScriptManager ID="smPatientRegistration" runat="server" />

    <div class="dashboard-main-panel">
        <div class="workspace-wrapper">
            <!-- Page Main Title -->
            <div class="mb-4">
                <h2 style="font-weight: 800; color: var(--dark-teal); font-size: 28px;">Patient Onboarding Hub</h2>
            </div>

            <!-- Form Card Wrapper -->
            <div class="form-container">
                <div class="row g-5">
                    
                    <!-- Left Column: Identity Demographics -->
                    <div class="col-lg-6">
                        <div class="section-title">
                            <i class="fa-solid fa-id-card"></i> Demographics Identity
                        </div>
                        
                        <div class="form-group">
                            <label>Full Patient Name</label>
                            <i class="fa-solid fa-user input-icon"></i>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                        </div>
                        
                        <div class="form-group">
                            <label>Primary Mobile Number</label>
                            <i class="fa-solid fa-phone input-icon"></i>
                            <asp:TextBox ID="txtMobileNumber" runat="server" CssClass="form-control" placeholder="Enter 10 digit number" MaxLength="10"></asp:TextBox>
                        </div>

                        <div class="row g-3">
                            <div class="col-6">
                                <div class="form-group">
                                    <label>Age (Years)</label>
                                    <i class="fa-solid fa-cake-candles input-icon"></i>
                                    <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" placeholder="Age" Type="Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="form-group">
                                    <label>Gender Spectrum</label>
                                    <i class="fa-solid fa-venus-mars input-icon"></i>
                                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control" style="padding-left:42px;">
                                        <asp:ListItem Value="">Select</asp:ListItem>
                                        <asp:ListItem Value="Male">Male</asp:ListItem>
                                        <asp:ListItem Value="Female">Female</asp:ListItem>
                                        <asp:ListItem Value="Other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Verified Blood Group</label>
                            <i class="fa-solid fa-droplet input-icon"></i>
                            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control" style="padding-left:42px;">
                                <asp:ListItem Value="">-- Choose Segment --</asp:ListItem>
                                <asp:ListItem Value="A+">A Positive (A+)</asp:ListItem>
                                <asp:ListItem Value="A-">A Negative (A-)</asp:ListItem>
                                <asp:ListItem Value="B+">B Positive (B+)</asp:ListItem>
                                <asp:ListItem Value="B-">B Negative (B-)</asp:ListItem>
                                <asp:ListItem Value="O+">O Positive (O+)</asp:ListItem>
                                <asp:ListItem Value="O-">O Negative (O-)</asp:ListItem>
                                <asp:ListItem Value="AB+">AB Positive (AB+)</asp:ListItem>
                                <asp:ListItem Value="AB-">AB Negative (AB-)</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <!-- Right Column: Contact & Location Infrastructure -->
                    <div class="col-lg-6">
                        <div class="section-title">
                            <i class="fa-solid fa-map-location-dot"></i> Communication Channels
                        </div>
                        
                        <div class="form-group">
                            <label>Email Address</label>
                            <i class="fa-solid fa-envelope input-icon"></i>
                            <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control" placeholder="patient@example.com" Type="Email"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label>Residential Patient Address</label>
                            <i class="fa-solid fa-house-medical input-icon"></i>
                            <asp:TextBox ID="txtPatientAddress" runat="server" CssClass="form-control form-address" placeholder="Enter complete home town postal address layout..." TextMode="MultiLine" Rows="4"></asp:TextBox>
                        </div>
                    </div>

                    <!-- Submit Execution Block -->
                    <div class="col-12 d-flex justify-content-end mt-4">
                        <asp:Button ID="btnRegisterPatient" runat="server" Text="Execute Core Patient Intake" CssClass="btn-submit" OnClick="btnRegisterPatient_Click" />
                    </div>

                </div>
            </div>
        </div>
    </div>
</asp:Content>