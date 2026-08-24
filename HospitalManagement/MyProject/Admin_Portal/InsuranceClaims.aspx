<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="InsuranceClaims.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.InsuranceClaimsPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --primary-bg: #0c1b19;
            --accent-teal: #00796b;
            --cyan-accent: #4dd0e1;
            --soft-light: #f4f7f6;
            --border-muted: #e2e8f0;
            --card-shadow: 0 10px 30px rgba(0, 121, 107, 0.05);
        }

        .claims-container {
            max-width: 1200px; margin: 40px auto;
            display: grid; grid-template-columns: 1fr; gap: 35px;
            box-sizing: border-box;
            padding: 0 24px;
        }

        .premium-card {
            background: #ffffff; border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid var(--border-muted); padding: 35px;
            box-sizing: border-box; position: relative; overflow: hidden;
        }
        .premium-card::before {
            content: ''; position: absolute; top: 0; left: 0; right: 0;
            height: 5px; background: linear-gradient(90deg, var(--accent-teal), var(--cyan-accent));
        }
        
        .header-area {
            display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid #f1f5f9; padding-bottom: 20px; margin-bottom: 30px;
        }
        h2.panel-inner-title {
            color: #004d40; font-size: 24px; font-weight: 800; margin: 0;
            display: flex; align-items: center; gap: 12px; letter-spacing: -0.5px;
        }

        .form-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px;
        }
        .full-width { grid-column: span 3; }
        .span-2 { grid-column: span 2; }

        .form-group label {
            display: block; font-weight: 700; font-size: 12.5px; color: #475569;
            margin-bottom: 9px; text-transform: uppercase; letter-spacing: 0.5px;
        }
        .input-wrapper { position: relative; display: flex; align-items: center; }
        .input-wrapper i { position: absolute; left: 16px; color: #94a3b8; font-size: 16px; z-index: 10; }
        
        .form-control {
            width: 100%; padding: 13px 15px 13px 46px; border: 1.5px solid var(--border-muted);
            border-radius: 8px; font-size: 15px; color: #0f172a; background-color: #f8fafc;
            box-sizing: border-box; transition: all 0.3s ease;
        }
        .form-control:focus {
            background-color: #ffffff; border-color: var(--accent-teal);
            box-shadow: 0 0 0 4px rgba(0, 121, 107, 0.1); outline: none;
        }
        
        select.form-control {
            padding-left: 46px; appearance: none;
            background-image: url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='%2364748b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><polyline points='6 9 12 15 18 9'></polyline></svg>");
            background-repeat: no-repeat; background-position: right 15px center; background-size: 16px;
        }
        
        .action-bar {
            display: flex; justify-content: flex-end; margin-top: 35px;
            border-top: 1px solid #f1f5f9; padding-top: 25px;
        }
        .btn-submit {
            background: linear-gradient(135deg, var(--primary-bg), var(--accent-teal));
            color: #ffffff; border: none; padding: 14px 40px;
            font-size: 15px; font-weight: 600; border-radius: 8px; cursor: pointer;
            box-shadow: 0 4px 15px rgba(0, 121, 107, 0.2); transition: all 0.3s ease;
            display: flex; align-items: center; gap: 10px;
        }
        .btn-submit:hover { transform: translateY(-2px); filter: brightness(1.15); }

        .log-table {
            width: 100%; border-collapse: collapse; margin-top: 15px; font-size: 14.5px;
        }
        .log-table th {
            background-color: #f8fafc; color: #475569; font-weight: 700;
            text-align: left; padding: 14px 18px; border-bottom: 2px solid var(--border-muted);
            text-transform: uppercase; font-size: 12px; letter-spacing: 0.5px;
        }
        .log-table td { padding: 14px 18px; border-bottom: 1px solid #f1f5f9; color: #334155; }
        .log-table tr:hover { background-color: #f8fafc; }
        
        .badge {
            padding: 5px 12px; border-radius: 30px; font-size: 12px; font-weight: 700; display: inline-flex; align-items: center; gap: 5px;
        }
        .badge-pending { background: #fffbeb; color: #b45309; }
        .badge-approved { background: #ecfdf5; color: #047857; }
        .badge-rejected { background: #fef2f2; color: #b91c1c; }
        .badge-submitted { background: #eff6ff; color: #1d4ed8; }
        .badge-settled { background: #f0fdf4; color: #16a34a; }
    </style>

    <script type="text/javascript">
        window.triggerAlert = (type, title, message) => {
            if (typeof firePremiumAlert === "function") {
                firePremiumAlert(title, message, type);
            } else {
                Swal.fire({
                    icon: type, title: title, text: message,
                    confirmButtonColor: '#00796b', timer: 3000
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager injected at the top to support asynchronous controls securely -->
    <asp:ScriptManager ID="smClaims" runat="server" />
    
    <div class="claims-container">
        
        <!-- Claim Entry Form Panel -->
        <div class="premium-card">
            <div class="header-area">
                <h2 class="panel-inner-title"><i class="fa-solid fa-shield-halved" style="color:var(--accent-teal);"></i> Insurance / TPA Pre-Auth & Claims Desk</h2>
            </div>

            <div class="form-grid">
                <div class="form-grid-item">
                    <div class="form-group">
                        <label>Patient UHID Reference</label>
                        <div class="input-wrapper"><i class="fa-solid fa-id-card-clip"></i>
                            <asp:TextBox ID="txtPatientUHID" runat="server" CssClass="form-control" placeholder="e.g. UHID-2026-0089" required="true" />
                        </div>
                    </div>
                </div>

                <div class="form-group span-2">
                    <label>Insurance / TPA Provider Name</label>
                    <div class="input-wrapper"><i class="fa-solid fa-building-shield"></i>
                        <asp:TextBox ID="txtProviderName" runat="server" CssClass="form-control" placeholder="e.g. Star Health Insurance / Paramount TPA" required="true" />
                    </div>
                </div>

                <div class="form-grid-item">
                    <div class="form-group">
                        <label>Policy Identification Number</label>
                        <div class="input-wrapper"><i class="fa-solid fa-file-contract"></i>
                            <asp:TextBox ID="txtPolicyNumber" runat="server" CssClass="form-control" placeholder="e.g. POL-9948271" required="true" />
                        </div>
                    </div>
                </div>

                <div class="form-grid-item">
                    <div class="form-group">
                        <label>Total Sum Insured (Coverage)</label>
                        <div class="input-wrapper"><i class="fa-solid fa-wallet"></i>
                            <asp:TextBox ID="txtSumInsured" runat="server" CssClass="form-control" placeholder="0.00" required="true" TextMode="Number" step="0.01" />
                        </div>
                    </div>
                </div>

                <div class="form-grid-item">
                    <div class="form-group">
                        <label>Claim Amount Submitted</label>
                        <div class="input-wrapper"><i class="fa-solid fa-money-bill-wave"></i>
                            <asp:TextBox ID="txtClaimSubmitted" runat="server" CssClass="form-control" placeholder="0.00" required="true" TextMode="Number" step="0.01" />
                        </div>
                    </div>
                </div>

                <div class="form-grid-item">
                    <div class="form-group">
                        <label>Pre-Authorization Status</label>
                        <div class="input-wrapper"><i class="fa-solid fa-user-check"></i>
                            <asp:DropDownList ID="ddlPreAuthStatus" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Pending" Value="Pending" />
                                <asp:ListItem Text="Approved" Value="Approved" />
                                <asp:ListItem Text="Secondary" Value="Rejected" />
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>

                <div class="form-grid-item">
                    <div class="form-group">
                        <label>Final Claim Settlement Status</label>
                        <div class="input-wrapper"><i class="fa-solid fa-file-invoice-dollar"></i>
                            <asp:DropDownList ID="ddlClaimStatus" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Submitted" Value="Submitted" />
                                <asp:ListItem Text="Settled" Value="Settled" />
                                <asp:ListItem Text="Secondary" Value="Rejected" />
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>
            </div>

            <div class="action-bar">
                <asp:Button ID="btnSaveClaim" runat="server" Text="Process Claim Entry" CssClass="btn-submit" OnClick="btnSaveClaim_Click" />
            </div>
        </div>

        <!-- Real-time Active Claims Registry Log -->
        <div class="premium-card">
            <h2 class="panel-inner-title" style="font-size:18px; margin-bottom:20px;"><i class="fa-solid fa-list-check" style="color:var(--accent-teal);"></i> Active Insurance Settlement Registry</h2>
            
            <div style="overflow-x: auto;">
                <asp:GridView ID="gvClaimsLog" runat="server" AutoGenerateColumns="False" CssClass="log-table" GridLines="None" ShowHeaderWhenEmpty="True">
                    <Columns>
                        <asp:BoundField DataField="ClaimID" HeaderText="Claim ID" />
                        <asp:BoundField DataField="PatientUHID" HeaderText="Patient UHID" />
                        <asp:BoundField DataField="InsuranceProviderName" HeaderText="Insurance Provider" />
                        <asp:BoundField DataField="PolicyNumber" HeaderText="Policy No." />
                        <asp:TemplateField HeaderText="Sum Insured">
                            <ItemTemplate>₹<%# Eval("SumInsured", "{0:N2}") %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Claim Submitted">
                            <ItemTemplate>₹<%# Eval("ClaimAmountSubmitted", "{0:N2}") %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Pre-Auth">
                            <ItemTemplate>
                                <span class='badge badge-<%# Eval("PreAuthStatus").ToString().ToLower() %>'>
                                    <i class="fa-solid fa-circle" style="font-size:7px;"></i> <%# Eval("PreAuthStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Claim Status">
                            <ItemTemplate>
                                <span class='badge badge-<%# Eval("ClaimStatus").ToString().ToLower() %>'>
                                    <i class="fa-solid fa-circle" style="font-size:7px;"></i> <%# Eval("ClaimStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Filed Date">
                            <ItemTemplate><%# Convert.ToDateTime(Eval("RecordCreatedDate")).ToString("dd-MMM-yyyy") %></ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

    </div>
</asp:Content>