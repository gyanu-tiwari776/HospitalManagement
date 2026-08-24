<%@ Page Title="User Role Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserRoleManagement.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.UserRoleManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --primary-teal: #00796b;
            --dark-teal: #064e45;
            --canvas-bg: #f8fafc;
            --panel-white: #ffffff;
            --text-dark: #1e293b;
            --text-muted: #64748b;
            --shiny-green: #24efc3; /* New Chamkila Accent */
        }

        /* --- Page Layout & Components --- */
        .page-wrapper { padding: 40px 24px; min-height: 85vh; max-width: 1440px; margin: 0 auto; box-sizing: border-box; }
        .page-header { margin-bottom: 35px; }
        .page-header h2 { color: var(--dark-teal); font-weight: 700; margin: 0; font-size: 28px; letter-spacing: -0.5px; }
        .page-header p { color: var(--text-muted); margin: 6px 0 0 0; font-size: 14px; }
        
        .metric-container { display: flex; gap: 20px; margin-bottom: 35px; flex-wrap: wrap; }
        .metric-card { flex: 1; min-width: 220px; background: var(--panel-white); padding: 24px; border-radius: 16px; box-shadow: 0 4px 20px rgba(0, 121, 107, 0.03); display: flex; align-items: center; justify-content: space-between; border: 1px solid #e2e8f0; border-left: 5px solid var(--primary-teal); }
        .metric-info h3 { margin: 0; font-size: 32px; color: var(--text-dark); font-weight: 700; }
        .metric-info p { margin: 5px 0 0 0; color: var(--text-muted); font-size: 12px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; }
        .metric-icon { font-size: 32px; opacity: 0.8; }

        .main-layout { display: grid; grid-template-columns: 1fr 1.5fr; gap: 30px; }
        @media (max-width: 992px) { .main-layout { grid-template-columns: 1fr; } }

        .panel-card { background: var(--panel-white); border-radius: 16px; box-shadow: 0 4px 20px rgba(0, 121, 107, 0.03); padding: 30px; border: 1px solid #e2e8f0; box-sizing: border-box; }
        .panel-title { font-size: 18px; color: var(--dark-teal); font-weight: 600; margin-bottom: 25px; padding-bottom: 12px; border-bottom: 2px solid #f1f5f9; display: flex; align-items: center; gap: 10px; }
        
        .form-group { margin-bottom: 22px; }
        .form-group label { display: block; margin-bottom: 8px; color: var(--text-dark); font-weight: 500; font-size: 14px; }
        .form-control { width: 100%; padding: 12px 16px; border: 1px solid #cbd5e1; border-radius: 10px; color: var(--text-dark); font-family: 'Poppins', sans-serif; font-size: 14px; box-sizing: border-box; background-color: #fff; }
        .form-control:focus { border-color: var(--primary-teal); outline: none; box-shadow: 0 0 0 3px rgba(0, 121, 107, 0.15); }
        
        .checkbox-container { background: #f8fafc; border: 1px solid #cbd5e1; border-radius: 10px; padding: 15px; max-height: 220px; overflow-y: auto; }
        .checkbox-container table { width: 100%; }
        .checkbox-container td { padding: 6px 0; display: flex; align-items: center; gap: 8px; font-size: 14px; color: var(--text-dark); }
        .checkbox-container input[type="checkbox"] { width: 18px; height: 18px; accent-color: var(--primary-teal); cursor: pointer; }

        .btn-action { width: 100%; padding: 14px; background: linear-gradient(135deg, var(--primary-teal), var(--dark-teal)); border: none; color: #fff !important; font-weight: 600; border-radius: 30px; cursor: pointer; transition: all 0.3s ease; font-size: 14px; display: inline-flex; align-items: center; justify-content: center; gap: 8px; text-decoration: none; box-shadow: 0 4px 14px rgba(0, 121, 107, 0.2); }
        .btn-action:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0, 121, 107, 0.35); }

        .grid-container { overflow-x: auto; }
        .corporate-grid { width: 100%; border-collapse: collapse; margin-top: 5px; }
        .corporate-grid th { background-color: #f1f5f9; color: var(--dark-teal); font-weight: 600; text-align: left; padding: 14px 16px; border-bottom: 2px solid #cbd5e1; font-size: 13px; text-transform: uppercase; }
        .corporate-grid td { padding: 14px 16px; border-bottom: 1px solid #e2e8f0; color: var(--text-dark); font-size: 14px; vertical-align: middle; }
        .corporate-grid tr:hover { background-color: rgba(0, 121, 107, 0.02); }
        
        .badge { padding: 6px 12px; border-radius: 30px; font-size: 11px; font-weight: 600; text-transform: uppercase; display: inline-block; }
        .badge-active { background: #edfcf2; color: #10b981; border: 1px solid rgba(16, 185, 129, 0.2); }
        .badge-inactive { background: #fde8e8; color: #e74c3c; border: 1px solid rgba(231, 76, 60, 0.2); }
        
        .module-chip { background: #eef2ff; color: #6366f1; padding: 4px 8px; border-radius: 6px; font-size: 12px; font-weight: 500; margin-right: 5px; display: inline-block; margin-top: 3px; }

        .btn-grid-delete { background: #fff; border: 1px solid #cbd5e1; padding: 8px 16px; border-radius: 20px; color: #dc2626; font-weight: 600; font-size: 12px; cursor: pointer; transition: all 0.3s ease; }
        .btn-grid-delete:hover { background: rgba(220, 38, 38, 0.05); border-color: #dc2626; }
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
                    confirmButtonColor: '#00796b'
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager for handling partial updates inside Standalone mode -->
    <asp:ScriptManager ID="smRoleManager" runat="server" />

    <asp:UpdatePanel ID="upRolePanel" runat="server">
        <ContentTemplate>
            <div class="page-wrapper">
                
                <!-- Title Header -->
                <div class="page-header">
                    <h2>User Role & Access Matrix Configuration</h2>
                    <p>Define enterprise roles and configure authorized module access strings dynamically.</p>
                </div>

                <!-- Metrics Section -->
                <div class="metric-container">
                    <div class="metric-card">
                        <div class="metric-info">
                            <h3><asp:Label ID="lblTotalRoles" runat="server" Text="0" /></h3>
                            <p>Total Configured Roles</p>
                        </div>
                        <div class="metric-icon">🔐</div>
                    </div>
                </div>

                <!-- Layout Content -->
                <div class="main-layout">
                    
                    <!-- Left Panel: Matrix Form Creator -->
                    <div class="panel-card">
                        <div class="panel-title"><i class="fa-solid fa-shield-halved" style="color: var(--primary-teal);"></i> Role Matrix Creator</div>
                        
                        <div class="form-group">
                            <label>User Role Name</label>
                            <asp:TextBox ID="txtUserRole" runat="server" CssClass="form-control" Placeholder="e.g. Admin, Doctor, Nurse, Reception" />
                        </div>

                        <div class="form-group">
                            <label>Accessible Modules Permissions</label>
                            <div class="checkbox-container">
                                <asp:CheckBoxList ID="cblModules" runat="server">
                                    <asp:ListItem Value="Dashboard">Dashboard Portal</asp:ListItem>
                                    <asp:ListItem Value="BedManagement">Bed Management</asp:ListItem>
                                    <asp:ListItem Value="BillingEngine">Billing Engine</asp:ListItem>
                                    <asp:ListItem Value="Pharmacy">Pharmacy Records</asp:ListItem>
                                    <asp:ListItem Value="LabTechnician">Laboratory Module</asp:ListItem>
                                    <asp:ListItem Value="OpdConsultation">OPD Consultation</asp:ListItem>
                                    <asp:ListItem Value="DischargeSummary">Discharge Summary</asp:ListItem>
                                    <asp:ListItem Value="Analytics">Analytics & Reports</asp:ListItem>
                                </asp:CheckBoxList>
                            </div>
                        </div>

                        <div class="form-group" style="display: flex; align-items: center; gap: 10px;">
                            <asp:CheckBox ID="chkIsActive" runat="server" Checked="true" style="width:18px; height:18px; accent-color: var(--primary-teal);" />
                            <label style="margin: 0; cursor: pointer;">Mark Role Status as Active</label>
                        </div>

                        <div class="form-group" style="margin-top: 30px;">
                            <asp:LinkButton ID="btnSaveRole" runat="server" CssClass="btn-action" OnClick="btnSaveRole_Click">
                                <i class="fa-solid fa-floppy-disk"></i> <span>Commit Role to Ledger</span>
                            </asp:LinkButton>
                        </div>
                    </div>

                    <!-- Right Panel: Grid View Table -->
                    <div class="panel-card">
                        <div class="panel-title"><i class="fa-solid fa-table-list" style="color: var(--primary-teal);"></i> Current Matrix Ledger (<code>UserRoleManagement</code>)</div>
                        <div class="grid-container">
                            <asp:GridView ID="gvUserRoles" runat="server" AutoGenerateColumns="False" 
                                CssClass="corporate-grid" GridLines="None" DataKeyNames="RoleID"
                                OnRowCommand="gvUserRoles_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="RoleID" HeaderText="ROLE ID" HeaderStyle-Width="70px" />
                                    <asp:BoundField DataField="UserRole" HeaderText="ROLE NAME" HeaderStyle-Width="120px" />
                                    
                                    <asp:TemplateField HeaderText="ACCESSIBLE MODULES">
                                        <ItemTemplate>
                                            <%# FormatModules(Eval("AccessibleModules").ToString()) %>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="STATUS" HeaderStyle-Width="100px">
                                        <ItemTemplate>
                                            <span class='badge <%# Convert.ToBoolean(Eval("IsActive")) ? "badge-active" : "badge-inactive" %>'>
                                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Suspended" %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="ACTION" HeaderStyle-Width="110px">
                                        <ItemTemplate>
                                            <asp:Button ID="btnDelete" runat="server" Text="Delete" 
                                                CommandName="DeleteRole" CommandArgument='<%# Eval("RoleID") %>' 
                                                CssClass="btn-grid-delete" OnClientClick="return confirm('Are you sure you want to completely drop this security role rule?');" />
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