<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LaboratoryDesk.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.LaboratoryDesk" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --bg-light-base: #F8FAFC;     /* Slate 50 premium surface */
            --card-white: #FFFFFF;        
            --text-navy: #0F172A;          /* Slate 900 */
            --text-dark: #334155;          /* Slate 700 */
            --text-muted: #64748B;         /* Slate 500 */
            --primary-teal: #0D9488;      /* CarePulse Brand Teal */
            --primary-hover: #0F766E;     
            --border-soft: #E2E8F0;       
            --input-bg: #F1F5F9;          
            
            --teal-gradient-start: #2DD4BF;
            --teal-gradient-end: #0D9488;
            --teal-shadow: rgba(13, 148, 136, 0.15);
            --teal-shadow-hover: rgba(13, 148, 136, 0.3);
        }

        /* --- LAYOUT GRID --- */
        .page-content-wrapper {
            max-width: 1450px;
            margin: 40px auto;
            padding: 0 24px;
            box-sizing: border-box;
        }

        .main-page-heading {
            font-size: 26px;
            font-weight: 700;
            color: var(--text-navy);
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .lab-layout-container {
            display: grid; 
            grid-template-columns: 500px 1fr; 
            gap: 30px;
            align-items: start;
        }

        @media (max-width: 1150px) {
            .lab-layout-container { grid-template-columns: 1fr; }
        }

        .glass-card {
            background: var(--card-white); 
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.02), 0 8px 10px -6px rgba(0, 0, 0, 0.02);
            border: 1px solid var(--border-soft); 
            padding: 30px;
            box-sizing: border-box; 
            position: relative; 
            overflow: hidden;
        }

        .glass-card::before {
            content: ''; 
            position: absolute; 
            top: 0; 
            left: 0; 
            right: 0;
            height: 4px; 
            background: linear-gradient(90deg, var(--teal-gradient-start), var(--teal-gradient-end));
            border-radius: 16px 16px 0 0;
        }

        h2 {
            color: var(--text-navy); 
            font-size: 18px; 
            font-weight: 700; 
            margin-top: 0; 
            margin-bottom: 25px;
            display: flex; 
            align-items: center; 
            gap: 12px;
        }

        /* --- FORM ELEMENTS --- */
        .form-group { 
            margin-bottom: 18px; 
        }

        .form-group label {
            display: block; 
            font-weight: 600; 
            font-size: 11px; 
            color: var(--text-muted);
            margin-bottom: 8px; 
            text-transform: uppercase; 
            letter-spacing: 0.75px;
        }

        .input-wrapper { 
            position: relative; 
            display: flex; 
            align-items: center; 
        }

        .input-wrapper i { 
            position: absolute; 
            left: 14px; 
            color: var(--text-muted); 
            font-size: 15px; 
            z-index: 10;
        }

        .form-control {
            width: 100%; 
            padding: 11px 12px 11px 42px; 
            border: 1.5px solid var(--border-soft);
            border-radius: 8px; 
            font-family: 'Poppins', sans-serif;
            font-size: 13.5px; 
            color: var(--text-dark); 
            background-color: var(--input-bg);
            box-sizing: border-box; 
            transition: all 0.25s ease;
        }

        .form-control:focus {
            background-color: #ffffff; 
            border-color: var(--primary-teal);
            box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.12); 
            outline: none;
        }

        /* Search Group Styling */
        .search-wrapper-group {
            display: flex;
            gap: 8px;
            width: 100%;
        }

        .btn-search-trigger {
            background-color: var(--primary-teal);
            color: #ffffff !important;
            border: none;
            padding: 0 20px;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }

        .btn-search-trigger:hover {
            background-color: var(--primary-hover);
            transform: translateY(-0.5px);
        }

        /* Target Feedback Box */
        .status-box-feedback {
            background-color: #f0fdf4;
            border: 1px dashed #bbf7d0;
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 18px;
            display: none;
            font-size: 13.5px;
            color: #14532d;
        }

        .status-box-feedback.active-display {
            display: block;
        }

        .btn-submit-action {
            background: linear-gradient(135deg, var(--teal-gradient-start), var(--teal-gradient-end));
            color: #ffffff !important; 
            border: none; 
            width: 100%; 
            padding: 13px;
            font-size: 14px; 
            font-weight: 600; 
            border-radius: 30px; 
            cursor: pointer;
            box-shadow: 0 4px 12px var(--teal-shadow); 
            transition: all 0.2s ease;
            display: flex; 
            align-items: center; 
            justify-content: center; 
            gap: 10px; 
            margin-top: 25px;
        }

        .btn-submit-action:hover { 
            transform: translateY(-1.5px); 
            box-shadow: 0 6px 18px var(--teal-shadow-hover);
        }

        /* --- DATA TABLE REDESIGN --- */
        .grid-container-scroll { 
            overflow-x: auto; 
            max-height: 600px;
            border-radius: 12px;
        }

        .custom-ledger-grid { 
            width: 100%; 
            border-collapse: separate; 
            border-spacing: 0 12px; 
            margin-top: -10px;
        }

        .custom-ledger-grid th {
            background-color: #F1F5F9; 
            color: #475569; 
            padding: 16px 20px;
            font-weight: 600; 
            font-size: 11px; 
            text-transform: uppercase;
            letter-spacing: 0.75px;
            text-align: left; 
            border: none;
        }

        .custom-ledger-grid th:first-child { border-top-left-radius: 10px; border-bottom-left-radius: 10px; }
        .custom-ledger-grid th:last-child { border-top-right-radius: 10px; border-bottom-right-radius: 10px; }

        .custom-ledger-grid tr.grid-row-style { 
            background-color: #ffffff; 
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .custom-ledger-grid tr.grid-row-style:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 10px 20px -10px rgba(13, 148, 136, 0.15);
            background-color: #FCFDFD;
        }

        .custom-ledger-grid td { 
            padding: 16px 20px; 
            font-size: 13.5px; 
            color: var(--text-dark); 
            border-top: 1px solid #F1F5F9; 
            border-bottom: 1px solid #F1F5F9; 
        }

        .custom-ledger-grid td:first-child { 
            border-left: 1px solid #F1F5F9; 
            border-top-left-radius: 12px; 
            border-bottom-left-radius: 12px; 
            font-weight: 600;
            color: var(--text-muted);
        }

        .custom-ledger-grid td:last-child { 
            border-right: 1px solid #F1F5F9; 
            border-top-right-radius: 12px; 
            border-bottom-right-radius: 12px; 
        }

        /* --- STATUS CHIPS --- */
        .status-badge-pill { 
            padding: 6px 14px; 
            border-radius: 50px; 
            font-size: 11.5px; 
            font-weight: 600; 
            display: inline-flex; 
            align-items: center; 
            gap: 6px; 
        }

        .badge-pending-state { background-color: #FEF3C7; color: #D97706; border: 1px solid #FDE68A; }
        .badge-completed-state { background-color: #D1FAE5; color: #059669; border: 1px solid #A7F3D0; }
        
        .test-title-emphasis { font-weight: 600; color: var(--text-navy); }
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
                    confirmButtonColor: '#0D9488',
                    background: '#ffffff',
                    timer: 3500
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager injected at the top to support asynchronous controls securely -->
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <!-- --- MAIN CONTENT WRAPPER --- -->
    <div class="page-content-wrapper">
        
        <!-- Upgraded Master Desk Header Heading -->
        <h1 class="main-page-heading">
            <i class="fa-solid fa-microscope" style="color: var(--primary-teal);"></i> Laboratory Desk
        </h1>

        <div class="lab-layout-container">
            
            <!-- Left Panel: Lab Investigation Order -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-flask-vial" style="color: var(--primary-teal);"></i> Lab Investigation Order</h2>

                <div class="form-group">
                    <label>Patient Registry Lookup (UHID / Mobile)</label>
                    <div class="search-wrapper-group">
                        <div class="input-wrapper" style="flex-grow: 1;">
                            <i class="fa-solid fa-address-card"></i>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Enter UHID or Phone Number..." />
                        </div>
                        <asp:LinkButton ID="lnkSearch" runat="server" CssClass="btn-search-trigger" OnClick="lnkSearch_Click" CausesValidation="false">
                            <i class="fa-solid fa-magnifying-glass"></i>
                        </asp:LinkButton>
                    </div>
                </div>

                <!-- Hidden Context Keeper -->
                <asp:HiddenField ID="hfPatientUHID" runat="server" />

                <!-- Target Profile Feedback -->
                <div id="divPatientMeta" runat="server" class="status-box-feedback">
                    <i class="fa-solid fa-circle-check" style="margin-right: 6px;"></i>
                    <strong>Target Profile:</strong> 
                    <asp:Label ID="lblPatientName" runat="server" Text="-" /> 
                    (<asp:Label ID="lblPatientInfo" runat="server" Text="-" />)
                </div>

                <div class="form-group">
                    <label>Investigation Test Name</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-dna"></i>
                        <asp:TextBox ID="txtTestName" runat="server" CssClass="form-control" placeholder="e.g. Complete Blood Count (CBC), LFT" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Prescribing Physician</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-user-doctor"></i>
                        <asp:DropDownList ID="ddlDoctors" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group">
                    <label>Order Date & Scheduled Time</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-calendar-day"></i>
                        <asp:TextBox ID="txtTestDate" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Test Standard Cost (₹)</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-indian-rupee-sign"></i>
                        <asp:TextBox ID="txtTestCost" runat="server" CssClass="form-control" placeholder="0.00" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Initial Clinical Status</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-circle-info"></i>
                        <asp:DropDownList ID="ddlTestStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Pending">Pending / Ordered</asp:ListItem>
                            <asp:ListItem Value="Completed">Completed / Sample Drawn</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group">
                    <label>Provisional Summary Notes (Optional)</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-notes-medical" style="top: 15px;"></i>
                        <asp:TextBox ID="txtSummary" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Enter clinical description if available..." style="padding-left: 42px;" />
                    </div>
                </div>

                <asp:Button ID="btnSubmitRequest" runat="server" CssClass="btn-submit-action" Text="Execute Lab Order" OnClick="btnSubmitRequest_Click" />
            </div>

            <!-- Right Panel: Live Investigations Census Ledger -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-list-check" style="color: var(--primary-teal);"></i> Live Lab Investigations Census</h2>
                <div class="grid-container-scroll">
                    <asp:GridView ID="gvLabOrders" runat="server" CssClass="custom-ledger-grid" AutoGenerateColumns="False" EmptyDataText="No clinical investigations ordered today.">
                        <Columns>
                            <asp:BoundField DataField="TestRequestID" HeaderText="Req ID" HeaderStyle-Width="90px" />
                            <asp:BoundField DataField="PatientUHID" HeaderText="Patient UHID" HeaderStyle-Width="120px" />
                            
                            <asp:TemplateField HeaderText="Investigation Nomenclature">
                                <ItemTemplate>
                                    <span class="test-title-emphasis">
                                        <i class="fa-solid fa-vial-medical" style="color: var(--primary-teal); margin-right:8px;"></i><%# Eval("TestName") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="TestCost" HeaderText="Cost (₹)" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="TestDate" HeaderText="Order Timeline" DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" />
                            
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='status-badge-pill <%# Eval("TestStatus").ToString() == "Completed" ? "badge-completed-state" : "badge-pending-state" %>'>
                                        <i class="fa-solid fa-circle" style="font-size:5px;"></i>
                                        <%# Eval("TestStatus") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <RowStyle CssClass="grid-row-style" />
                    </asp:GridView>
                </div>
            </div>

        </div>
    </div>
</asp:Content>