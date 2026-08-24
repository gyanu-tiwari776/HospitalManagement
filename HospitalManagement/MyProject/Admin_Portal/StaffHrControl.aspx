<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StaffHrControl.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.StaffHrControl" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --brand-glow: #10b981;
            --body-bg: #f8fafc;
            --card-border-blue: #3b82f6;
            --text-muted: #64748b;
            --success-green: #10b981;
            --danger-red: #ef4444;
            --warning-amber: #f59e0b;
            --primary-dark: #0f172a;
        }

        /* Workspace Hierarchy inside master canvas */
        .main-content { 
            padding: 40px; 
            box-sizing: border-box; 
            max-width: 1440px; 
            margin: 0 auto; 
        }
        
        /* Page Heading Grouping matching site layout architecture */
        .page-title-banner { margin-bottom: 25px; }
        .page-title-banner h2 { font-size: 28px; font-weight: 700; color: var(--dark-teal); margin: 0; }

        /* Layout Split Structure */
        .hr-layout-grid { display: grid; grid-template-columns: 400px 1fr; gap: 30px; align-items: start; }

        @media (max-width: 1150px) {
            .hr-layout-grid { grid-template-columns: 1fr; }
        }

        /* Styled Containers */
        .table-card { 
            background: white; border-radius: 16px; padding: 30px; 
            box-shadow: 0 4px 25px rgba(0,0,0,0.02); border-top: 5px solid var(--card-border-blue); 
            box-sizing: border-box;
            position: relative;
            overflow: hidden;
        }
        .table-card h3 { margin-top: 0; margin-bottom: 25px; color: var(--dark-teal); display: flex; align-items: center; gap: 10px; font-size: 19px; }
        .table-card h3 i { color: var(--card-border-blue); }

        /* Form Layout Engineering */
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #475569; font-size: 12px; text-transform: uppercase; letter-spacing: 0.3px; }
        .input-wrapper { position: relative; display: flex; align-items: center; }
        .input-wrapper i { position: absolute; left: 14px; color: var(--text-muted); font-size: 15px; z-index: 10; }
        
        .form-control { 
            width: 100%; padding: 12px 14px 12px 42px; border: 1px solid #cbd5e1; border-radius: 8px; 
            box-sizing: border-box; font-size: 14px; background-color: #f8fafc; color: #334155; outline: none; transition: all 0.2s;
        }
        .form-control:focus { background-color: #ffffff; border-color: var(--card-border-blue); box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15); }
        select.form-control { height: 45px; }

        /* Actions Elements */
        .btn-hr {
            background: var(--primary-dark); color: white; border: none; padding: 14px 24px;
            border-radius: 30px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s; 
            width: 100%; display: flex; align-items: center; justify-content: center; gap: 8px; margin-top: 10px;
        }
        .btn-hr:hover { background: #1e293b; transform: translateY(-1px); }
        .btn-success { background: var(--success-green); box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2); }
        .btn-success:hover { background: #059669; box-shadow: 0 6px 16px rgba(16, 185, 129, 0.3); }

        /* GridView Overhaul */
        .grid-container { overflow-x: auto; }
        .grid-view { width: 100%; border-collapse: collapse; font-size: 13.5px; background: white; }
        .grid-view th { background-color: #f8fafc; color: var(--dark-teal); font-weight: 600; text-align: left; padding: 14px; border-bottom: 2px solid #e2e8f0; }
        .grid-view td { padding: 14px; border-bottom: 1px solid #e2e8f0; color: #334155; }
        .grid-view tr:hover { background-color: #f8fafc; }
        
        /* Clean Status Chips */
        .status-chip { padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; display: inline-flex; align-items: center; gap: 6px; }
        .status-active { background-color: #d1fae5; color: #065f46; }
        .status-inactive { background-color: #fee2e2; color: #991b1b; }
        
        .empty-grid-msg { padding: 35px 10px; color: var(--text-muted); font-style: italic; text-align: center; display: block; }
    </style>
    <script type="text/javascript">
        window.triggerNotification = function (iconType, headerTitle, messageBody) {
            if (typeof firePremiumAlert === "function") {
                firePremiumAlert(headerTitle, messageBody, iconType);
            } else {
                Swal.fire({
                    icon: iconType, title: headerTitle, text: messageBody,
                    confirmButtonColor: '#0f172a', background: '#ffffff', timer: 3500
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager Injected at Content Root for AJAX Async Engine Operations -->
    <asp:ScriptManager ID="smHR" runat="server" />

    <div class="main-content">
        <!-- Page Title Header Section Layout -->
        <div class="page-title-banner">
            <h2>Staff & HR Control Engine</h2>
        </div>

        <!-- Dashboard Splitted Architecture Workspace -->
        <div class="hr-layout-grid">
            
            <!-- Left Panel Container (Registration Matrix) -->
            <div class="table-card" style="border-top-color: var(--success-green);">
                <h3><span><i class="fa-solid fa-user-plus" style="color:var(--success-green);"></i> Staff Onboarding</span></h3>
                
                <div class="form-group">
                    <label>Full Name</label>
                    <div class="input-wrapper"><i class="fa-solid fa-user"></i>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="e.g. Dr. Amit Sharma" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Mobile Number</label>
                    <div class="input-wrapper"><i class="fa-solid fa-phone"></i>
                        <asp:TextBox ID="txtMobileNumber" runat="server" CssClass="form-control" placeholder="e.g. 9876543210" required="true" MaxLength="15" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Designation</label>
                    <div class="input-wrapper"><i class="fa-solid fa-user-tie"></i>
                        <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control" placeholder="e.g. Senior Consultant / Nurse" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Department</label>
                    <div class="input-wrapper"><i class="fa-solid fa-building-user"></i>
                        <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Cardiology" Value="Cardiology" />
                            <asp:ListItem Text="Neurology" Value="Neurology" />
                            <asp:ListItem Text="General Medicine" Value="General Medicine" />
                            <asp:ListItem Text="Nursing & Ward Care" Value="Nursing" />
                            <asp:ListItem Text="Administration" Value="Administration" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group">
                    <label>Date of Joining</label>
                    <div class="input-wrapper"><i class="fa-solid fa-calendar-days"></i>
                        <asp:TextBox ID="txtJoiningDate" runat="server" CssClass="form-control" TextMode="Date" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Salary (Monthly Cost to Company)</label>
                    <div class="input-wrapper"><i class="fa-solid fa-indian-rupee-sign"></i>
                        <asp:TextBox ID="txtSalary" runat="server" CssClass="form-control" placeholder="e.g. 75000.00" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Employment Status</label>
                    <div class="input-wrapper"><i class="fa-solid fa-toggle-on"></i>
                        <asp:DropDownList ID="ddlIsActive" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Active Duty" Value="1" />
                            <asp:ListItem Text="On Leave / Inactive" Value="0" />
                        </asp:DropDownList>
                    </div>
                </div>

                <asp:Button ID="btnSaveStaff" runat="server" Text="Commit Staff Record" CssClass="btn-hr btn-success" OnClick="btnSaveStaff_Click" />
            </div>

            <!-- Right Grid Panel Container (Corporate Ledger Directory) -->
            <div class="table-card">
                <h3><span><i class="fa-solid fa-address-book"></i> Active HR Operations Directory</span></h3>
                
                <div class="grid-container">
                    <asp:GridView ID="gvStaffDirectory" runat="server" AutoGenerateColumns="False" CssClass="grid-view" GridLines="None" DataKeyNames="EmployeeID">
                        <Columns>
                            <asp:BoundField DataField="EmployeeID" HeaderText="Emp ID" HeaderStyle-Width="70px" />
                            <asp:TemplateField HeaderText="Staff Member">
                                <ItemTemplate>
                                    <strong><i class="fa-solid fa-id-card" style="color:var(--card-border-blue); margin-right:6px;"></i><%# Eval("FullName") %></strong>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="MobileNumber" HeaderText="Contact Vector" />
                            <asp:BoundField DataField="Designation" HeaderText="Designation" />
                            <asp:BoundField DataField="Department" HeaderText="Department" />
                            <asp:BoundField DataField="JoiningDate" HeaderText="Joined On" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="Salary" HeaderText="Salary Taper" DataFormatString="₹{0:N2}" ItemStyle-Font-Bold="true" />
                            <asp:TemplateField HeaderText="HR Status">
                                <ItemTemplate>
                                    <span class='status-chip <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "status-active" : "status-inactive" %>'>
                                        <i class="fa-solid fa-circle" style="font-size:7px;"></i> 
                                        <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "Active" : "Terminated/On-Leave" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <span class="empty-grid-msg">
                                <i class="fa-solid fa-filter-circle-xmark" style="font-size: 26px; margin-bottom: 10px; color: #cbd5e1; display:block;"></i>
                                No employee registers found. Board new hospital professionals to activate directory tracker.
                            </span>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>

        </div>
    </div>
</asp:Content>