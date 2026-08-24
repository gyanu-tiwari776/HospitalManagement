<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Specialities.aspx.cs" Inherits="HospitalManagement.MyProject.UI_Public.Specialities" Title="Manage Specialities | CarePulse" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Bootstrap 5 CSS Fallback with updated light enterprise skin -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;550;600;700&display=swap" rel="stylesheet" />

    <style>
        :root {
            --canvas-bg: #f8fafc;
            --primary-teal: #00796b;
            --dark-teal: #004d40;
            --cyan-accent: #4dd0e1;
            --text-dark: #1e293b;
            --text-muted: #64748b;
            --panel-white: #ffffff;
            --border-soft: #e2e8f0;
        }

        /* 🎯 डार्क थीम को हटाकर प्रोजेक्ट थीम से पूरी तरह मैच करता लाइट लेआउट सेट किया */
        .specialities-workspace-wrapper {
            background-color: var(--canvas-bg);
            color: var(--text-dark);
            font-family: 'Poppins', sans-serif;
            padding: 15px 0 30px 0;
            width: 100%;
            box-sizing: border-box;
        }

        /* Premium Form White Panel Layer */
        .glass-form-card {
            background: var(--panel-white);
            border: 1px solid var(--border-soft);
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0, 121, 107, 0.02);
            transition: all 0.3s ease;
            max-width: 750px;
            margin: 0 auto 40px auto;
        }

        .glow-hover-title {
            cursor: pointer;
            transition: all 0.4s ease-in-out;
            display: inline-block;
            color: var(--dark-teal) !important;
        }

        .glow-hover-title:hover {
            transform: translateY(-1px);
        }

        .visible-subtitle {
            color: var(--text-muted) !important;
            font-size: 1.05rem;
            font-weight: 400;
            line-height: 1.6;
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

        /* PREMIUM TABLE STYLING MATCHED TO ENTERPRISE THEME */
        .premium-table-container {
            background: var(--panel-white);
            border: 1px solid var(--border-soft);
            border-radius: 24px;
            padding: 35px;
            box-shadow: 0 10px 30px rgba(0, 121, 107, 0.02);
            max-width: 1000px;
            margin: 0 auto;
        }

        .colorful-heading {
            font-size: 2.2rem;
            font-weight: 800;
            color: var(--dark-teal) !important;
            display: inline-block;
            transition: all 0.3s ease;
        }

        .custom-table {
            color: var(--text-dark) !important;
            vertical-align: middle;
            margin-bottom: 0;
        }

        .custom-table thead {
            background: rgba(0, 121, 107, 0.04);
            border-bottom: 2px solid rgba(0, 121, 107, 0.15);
        }

        .custom-table th {
            color: var(--dark-teal) !important;
            font-weight: 700;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 1px;
            padding: 16px 20px;
            border-bottom: none;
        }

        .custom-table td {
            padding: 18px 20px;
            border-bottom: 1px solid var(--border-soft);
            font-size: 0.95rem;
        }

        .custom-table tbody tr {
            transition: all 0.2s ease;
        }

        .custom-table tbody tr:hover {
            background: rgba(0, 121, 107, 0.02) !important;
            box-shadow: inset 4px 0 0 0 var(--primary-teal);
        }

        .status-badge {
            font-size: 0.75rem;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 30px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .status-active {
            background: rgba(16, 185, 129, 0.12);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }

        .status-inactive {
            background: rgba(239, 68, 68, 0.12);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.3);
        }

        .table-icon-box {
            width: 40px;
            height: 40px;
            background: rgba(0, 121, 107, 0.06);
            color: var(--primary-teal);
            border-radius: 10px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
            border: 1px solid rgba(0, 121, 107, 0.15);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="specialities-workspace-wrapper">
        <div class="container py-2">
            <div class="row justify-content-center">
                
                <!-- 1. Table Section -->
                <div class="col-12 mb-5">
                    <div class="premium-table-container">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div>
                                <h2 class="fw-bold mb-1 colorful-heading">Configured Specialities</h2>
                                <p class="visible-subtitle small mb-0">List of our Medical Specialities.</p>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <asp:GridView ID="gvSpecialities" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-hover custom-table" GridLines="None" ShowHeaderWhenEmpty="true">
                                <Columns>
                                    <asp:BoundField DataField="SpecialityID" HeaderText="ID" ItemStyle-Width="60px" HeaderStyle-CssClass="ps-4" ItemStyle-CssClass="ps-4" />
                                    
                                    <asp:TemplateField HeaderText="Icon" ItemStyle-Width="80px">
                                        <ItemTemplate>
                                            <div class="table-icon-box">
                                                <i class='<%# string.IsNullOrEmpty(Eval("IconClass").ToString()) ? "fa-solid fa-star" : (Eval("IconClass").ToString().Contains(" ") ? Eval("IconClass").ToString() : "fa-solid " + Eval("IconClass").ToString()) %>'></i>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:BoundField DataField="SpecialityName" HeaderText="Speciality Name" ItemStyle-Font-Bold="true" ItemStyle-Width="200px" />
                                    <asp:BoundField DataField="Description" HeaderText="Description" />

                                    <asp:TemplateField HeaderText="Status" ItemStyle-Width="130px">
                                        <ItemTemplate>
                                            <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "status-badge status-active" : "status-badge status-inactive" %>'>
                                                <i class='<%# Convert.ToBoolean(Eval("IsActive")) ? "fa-solid fa-circle" : "fa-solid fa-circle-xmark" %>' style="font-size: 8px;"></i>
                                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div class="text-center py-5 text-muted">
                                        <i class="fa-regular fa-folder-open mb-3" style="font-size: 40px; color: var(--border-soft);"></i>
                                        <p class="mb-0">No Speciality Departments configured yet.</p>
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
                
                <!-- 2. Form Section -->
                <div class="col-12">
                    <div class="glass-form-card">
                        <h2 class="fw-bold mb-2 glow-hover-title">
                            Add New <span style="color: var(--primary-teal);">Speciality</span>
                        </h2>
                        <p class="visible-subtitle mb-4">Introduce a new medical department with details and icons.</p>
                        
                        <!-- Alert Message -->
                        <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success alert-dismissible fade show bg-transparent border-success text-success mb-4" role="alert">
                            <i class="fa-solid fa-circle-check me-2"></i>
                            <asp:Label ID="lblAlertMessage" runat="server"></asp:Label>
                            <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                        </asp:Panel>

                        <!-- Speciality Name -->
                        <div class="mb-3">
                            <label class="form-label-custom">Speciality Name</label>
                            <asp:TextBox ID="txtSpecialityName" runat="server" CssClass="form-control form-control-custom" Placeholder="Enter speciality name... (e.g. Cardiology)" Required="true"></asp:TextBox>
                        </div>

                        <!-- Icon Class Selection -->
                        <div class="mb-3">
                            <label class="form-label-custom">Icon Class</label>
                            <div class="input-group">
                                <span class="input-group-text bg-transparent border-end-0" style="border: 1px solid var(--border-soft); border-radius: 10px 0 0 10px;">
                                    <i class="fa-solid fa-star" id="iconAddon" style="color: var(--primary-teal) !important;"></i>
                                </span>
                                <asp:TextBox ID="txtIconClass" runat="server" CssClass="form-control form-control-custom border-start-0" Placeholder="Enter FontAwesome icon code (e.g. fa-heart-pulse)..." Required="true" style="border-radius: 0 10px 10px 0 !important;" onkeyup="updateAddonIcon()"></asp:TextBox>
                            </div>
                        </div>

                        <!-- Description -->
                        <div class="mb-4">
                            <label class="form-label-custom">Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control form-control-custom" Placeholder="Describe this medical speciality..." TextMode="MultiLine" Rows="4" Required="true"></asp:TextBox>
                        </div>

                        <!-- Submit Button -->
                        <asp:Button ID="btnSubmitSpeciality" runat="server" Text="Save Department Details" CssClass="btn w-100 btn-submit-neon" OnClick="btnSubmitSpeciality_Click" />
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- JS to update input text addon icon on the fly -->
    <script>
        function updateAddonIcon() {
            var iconInput = document.getElementById('<%= txtIconClass.ClientID %>').value.trim();
            var addonEl = document.getElementById('iconAddon');

            if (!iconInput) {
                addonEl.className = "fa-solid fa-star";
                return;
            }

            var finalClass = iconInput;
            if (!iconInput.startsWith("fa-") && !iconInput.startsWith("fa-solid") && !iconInput.startsWith("fa-regular")) {
                finalClass = "fa-solid fa-" + iconInput;
            } else if (!iconInput.includes(" ")) {
                finalClass = "fa-solid " + iconInput;
            }

            addonEl.className = finalClass;
        }
    </script>

    <!-- Bootstrap 5 JavaScript Fallback -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>