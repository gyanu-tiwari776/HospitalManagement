<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AmbulanceFleet.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.AmbulanceFleet" Title="CarePulse | Ambulance Fleet Management" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --bg-light-base: #F8FAFC;
            --card-white: #FFFFFF;        
            --text-navy: #0F172A;          
            --text-dark: #334155;          
            --text-muted: #64748B;         
            --primary-teal: #0D9488;      
            --primary-hover: #0F766E;     
            --border-soft: #E2E8F0;       
            --input-bg: #F1F5F9;          
            
            --teal-gradient-start: #2DD4BF;
            --teal-gradient-end: #0D9488;
            --teal-shadow: rgba(13, 148, 136, 0.15);
            --teal-shadow-hover: rgba(13, 148, 136, 0.3);
        }

        /* 🎯 यहाँ बाहरी मार्जिन (40px auto) हटाया ताकि यह मास्टर पेज के साइडबार ग्रिड में सही बैठ सके */
        .ambulance-workspace-wrapper {
            width: 100%;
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

        .fleet-layout-container {
            display: grid; 
            grid-template-columns: 430px 1fr; 
            gap: 30px;
            align-items: start;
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
            top: 0; left: 0; right: 0;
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

        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block; 
            font-weight: 600; 
            font-size: 11px; 
            color: var(--text-muted);
            margin-bottom: 8px; 
            text-transform: uppercase; 
            letter-spacing: 0.75px;
        }

        .input-wrapper { position: relative; display: flex; align-items: center; }
        .input-wrapper i { position: absolute; left: 14px; color: var(--text-muted); font-size: 15px; z-index: 10; }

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

        select.form-control { padding-left: 42px; cursor: pointer; }

        .btn-dispatch {
            background: linear-gradient(135deg, var(--teal-gradient-start), var(--teal-gradient-end));
            color: #ffffff !important; 
            border: none; 
            width: 100%; 
            padding: 13px;
            font-size: 14px; 
            font-weight: 600; 
            border-radius: 8px; 
            cursor: pointer;
            box-shadow: 0 4px 12px var(--teal-shadow); 
            transition: all 0.2s ease;
            display: flex; 
            align-items: center; 
            justify-content: center; 
            gap: 10px; 
            margin-top: 25px;
        }
        .btn-dispatch:hover { transform: translateY(-1.5px); box-shadow: 0 6px 18px var(--teal-shadow-hover); }

        .grid-container-scroll { overflow-x: auto; max-height: 600px; border-radius: 12px; }
        .custom-ledger-grid { width: 100%; border-collapse: separate; border-spacing: 0 12px; margin-top: -10px; }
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
        .custom-ledger-grid td { padding: 16px 20px; font-size: 13.5px; color: var(--text-dark); border-top: 1px solid #F1F5F9; border-bottom: 1px solid #F1F5F9; }
        .custom-ledger-grid td:first-child { border-left: 1px solid #F1F5F9; border-top-left-radius: 12px; border-bottom-left-radius: 12px; font-weight: 600; color: var(--text-muted); }
        .custom-ledger-grid td:last-child { border-right: 1px solid #F1F5F9; border-top-right-radius: 12px; border-bottom-right-radius: 12px; }

        .status-badge-pill { padding: 6px 14px; border-radius: 50px; font-size: 11.5px; font-weight: 600; display: inline-flex; align-items: center; gap: 6px; }
        .badge-available { background-color: #D1FAE5; color: #065f46; border: 1px solid #A7F3D0; }
        .badge-onduty { background-color: #fee2e2; color: #991b1b; border: 1px solid #FCA5A5; }
        .badge-maintenance { background-color: #fef3c7; color: #92400e; border: 1px solid #FDE68A; }
        .vehicle-plate-emphasis { font-weight: 600; color: var(--text-navy); }
    </style>

    <script type="text/javascript">
        function showNotification(type, title, txt) {
            Swal.fire({
                icon: type,
                title: title,
                text: txt,
                confirmButtonColor: '#0D9488',
                background: '#ffffff',
                timer: 4000
            });
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="ambulance-workspace-wrapper">
        <h1 class="main-page-heading">
            <i class="fa-solid fa-truck-medical" style="color: var(--primary-teal);"></i> Ambulance Fleet
        </h1>

        <div class="fleet-layout-container">
            <!-- Left Side Panel: Fleet Intake System -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-square-plus" style="color: var(--primary-teal);"></i> Vehicle Boarding</h2>
                
                <div class="form-group">
                    <label>Ambulance Plate Number</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-id-card"></i>
                        <asp:TextBox ID="txtVehicleNo" runat="server" CssClass="form-control" placeholder="e.g. DL-01-AB-1234" MaxLength="50" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Ambulance Model / Type</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-van-shuttle"></i>
                        <asp:TextBox ID="txtVehicleModel" runat="server" CssClass="form-control" placeholder="e.g. Force Traveller ALS" MaxLength="100" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Assigned Pilot/Driver Name</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-user-tie"></i>
                        <asp:TextBox ID="txtDriverName" runat="server" CssClass="form-control" placeholder="Full Name" MaxLength="150" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Driver Emergency Contact</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-phone-flip"></i>
                        <asp:TextBox ID="txtDriverPhone" runat="server" CssClass="form-control" placeholder="10-Digit Mobile" MaxLength="20" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Initial Fleet Status</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-circle-dot"></i>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Available">🟢 Available for Dispatch</asp:ListItem>
                            <asp:ListItem Value="On Duty">🔴 On Active Emergency Duty</asp:ListItem>
                            <asp:ListItem Value="Maintenance">🟡 Under Preventive Maintenance</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <asp:Button ID="btnSaveVehicle" runat="server" Text="Register Vehicle Asset" CssClass="btn-dispatch" OnClick="btnSaveVehicle_Click" />
            </div>

            <!-- Right Side Panel: Live Fleet Monitoring Terminal -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-tower-radar" style="color: var(--primary-teal);"></i> Active Emergency Fleet Radar</h2>
                
                <div class="grid-container-scroll">
                    <asp:GridView ID="gvAmbulanceFleet" runat="server" AutoGenerateColumns="False" CssClass="custom-ledger-grid" DataKeyNames="VehicleID" EmptyDataText="No critical emergency transport assets recorded yet.">
                        <Columns>
                            <asp:BoundField DataField="VehicleID" HeaderText="Asset ID" HeaderStyle-Width="90px" />
                            
                            <asp:TemplateField HeaderText="Vehicle Plate">
                                <ItemTemplate>
                                    <span class="vehicle-plate-emphasis">
                                        <i class="fa-solid fa-address-card" style="color: var(--primary-teal); margin-right:8px;"></i><%# Eval("VehicleNumber") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:BoundField DataField="VehicleModel" HeaderText="Model Class" />
                            <asp:BoundField DataField="DriverName" HeaderText="Pilot/Driver" />
                            <asp:BoundField DataField="DriverPhone" HeaderText="Contact Hotline" />
                            
                            <asp:TemplateField HeaderText="Operational Status">
                                <ItemTemplate>
                                    <span class='status-badge-pill <%# GetStatusBadgeClass(Eval("VehicleStatus")) %>'>
                                        <i class="fa-solid fa-circle" style="font-size:5px;"></i> <%# Eval("VehicleStatus") %>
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