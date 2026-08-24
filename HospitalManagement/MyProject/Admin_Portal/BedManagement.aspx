<%@ Page Title="CarePulse | Bed Asset Control" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BedManagement.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.BedManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    
    <style>
        :root {
            --bg-light-base: #F8FAFC;     
            --card-white: #FFFFFF;        
            --text-navy: #0B1F3F;         
            --text-dark: #334155;          
            --text-muted: #64748B;        
            --primary-teal: #0D9488;      
            --primary-hover: #0F766E;     
            --border-soft: #E2E8F0;       
            --input-bg: #F1F5F9;          
            --teal-gradient-start: #2DD4BF;
            --teal-gradient-end: #0D9488;
            --teal-shadow: rgba(13, 148, 136, 0.15);
        }

        .workspace-canvas { background-color: var(--bg-light-base); color: var(--text-dark); font-family: 'Poppins', sans-serif; padding: 40px; max-width: 1440px; margin: 0 auto; box-sizing: border-box; }
        .workspace-header h2 { color: var(--text-navy); font-weight: 700; margin: 0; font-size: 28px; }
        .workspace-header p { color: var(--text-muted); margin: 6px 0 35px 0; font-size: 14.5px; }
        .dashboard-split-matrix { display: grid; grid-template-columns: 420px 1fr; gap: 30px; align-items: start; }
        @media (max-width: 1150px) { .dashboard-split-matrix { grid-template-columns: 1fr; } }

        .premium-glass-panel {
            background: var(--card-white); border-radius: 16px; padding: 35px; border: 1px solid var(--border-soft);
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.03); position: relative; overflow: hidden; box-sizing: border-box;
        }
        .premium-glass-panel::before {
            content: ''; position: absolute; top: 0; left: 0; right: 0; height: 4px;
            background: linear-gradient(90deg, var(--teal-gradient-start), var(--teal-gradient-end));
        }
        .panel-heading-title {
            font-size: 16px; color: var(--text-navy); font-weight: 700; margin-bottom: 25px; display: flex;
            align-items: center; gap: 10px; text-transform: uppercase; letter-spacing: 0.5px; padding-bottom: 12px; border-bottom: 2px solid var(--bg-light-base);
        }
        .panel-heading-title i { color: var(--primary-teal); font-size: 18px; }
        .form-layout-group { margin-bottom: 22px; }
        .form-layout-group label { display: block; margin-bottom: 8px; color: var(--text-navy); font-weight: 600; font-size: 13.5px; }
        .input-icon-container { position: relative; display: flex; align-items: center; width: 100%; }
        .input-icon-container i { position: absolute; left: 16px; color: var(--text-muted); font-size: 15px; pointer-events: none; z-index: 10; }
        
        .form-control-premium {
            width: 100%; padding: 13px 16px 13px 45px; border: 1px solid transparent; border-radius: 8px;
            color: var(--text-dark); font-family: 'Poppins', sans-serif; font-size: 14px; background-color: var(--input-bg); box-sizing: border-box;
        }
        .form-control-premium:focus { background-color: #FFFFFF; border-color: var(--primary-teal); box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.12); outline: none; }
        select.form-control-premium { appearance: none; -webkit-appearance: none; background-image: url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='%2364748b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><polyline points='6 9 12 15 18 9'></polyline></svg>") !important; background-repeat: no-repeat !important; background-position: right 16px center !important; background-size: 15px !important; }
        select.form-control-premium option { background-color: #FFFFFF; color: var(--text-dark); }

        .btn-action-matrix {
            background: linear-gradient(135deg, var(--teal-gradient-start), var(--teal-gradient-end)); color: #ffffff !important;
            border: none; padding: 13px 24px; font-weight: 600; border-radius: 30px; cursor: pointer; transition: all 0.2s ease;
            font-size: 14px; display: inline-flex; align-items: center; justify-content: center; gap: 8px; text-decoration: none !important; width: 100%; box-shadow: 0 4px 14px var(--teal-shadow);
        }
        .btn-action-matrix:hover { transform: translateY(-1.5px); }
        .grid-scroller-layout { overflow-x: auto; border-radius: 8px; border: 1px solid var(--border-soft); }
        .corporate-census-grid { width: 100%; border-collapse: collapse; margin: 0; background: #FFFFFF; }
        .corporate-census-grid th { background-color: #F8FAFC; color: var(--primary-teal); font-weight: 600; text-align: left; padding: 14px 18px; border-bottom: 1px solid var(--border-soft); font-size: 11px; text-transform: uppercase; }
        .corporate-census-grid td { padding: 14px 18px; border-bottom: 1px solid var(--border-soft); color: var(--text-dark); font-size: 13.5px; vertical-align: middle; }
        .corporate-census-grid tr:hover { background-color: #F8FAFC; }
        .chip-badge { padding: 5px 12px; border-radius: 50px; font-size: 11px; font-weight: 600; display: inline-block; text-transform: uppercase; }
        .chip-occupied { background: #FEE2E2; color: #DC2626; border: 1px solid rgba(220, 38, 38, 0.15); }
        .chip-vacant { background: #DCFCE7; color: #15803D; border: 1px solid rgba(21, 128, 61, 0.15); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="smBedManagement" runat="server" />

    <div class="workspace-canvas">
        <div class="workspace-header">
            <h2>Bed & Ward Asset Control Desk</h2>
            <p>Onboard new bedding configurations, deploy real-time tariff structures, and track operational states instantly.</p>
        </div>

        <div class="dashboard-split-matrix">
            
            <!-- Left Form Panel -->
            <div class="premium-glass-panel">
                <div class="panel-heading-title">
                    <i class="fa-solid fa-circle-plus"></i> Initialize Bed Asset
                </div>

                <div class="form-layout-group">
                    <label>Bed Identifier / Number</label>
                    <div class="input-icon-container">
                        <i class="fa-solid fa-bed"></i>
                        <asp:TextBox ID="txtBedNumber" runat="server" CssClass="form-control-premium" Placeholder="e.g., Bed-101 or ICU-01" MaxLength="50" autocomplete="off" />
                    </div>
                </div>

                <div class="form-layout-group">
                    <label>Ward Assignment Classification</label>
                    <div class="input-icon-container">
                        <i class="fa-solid fa-layer-group"></i>
                        <asp:DropDownList ID="ddlWardName" runat="server" CssClass="form-control-premium">
                            <asp:ListItem Text="-- Select Ward Context --" Value="" />
                            <asp:ListItem Text="General Ward" Value="General Ward" />
                            <asp:ListItem Text="Semi-Private" Value="Semi-Private" />
                            <asp:ListItem Text="Private Suite" Value="Private Suite" />
                            <asp:ListItem Text="Intensive Care Unit (ICU)" Value="ICU" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-layout-group">
                    <label>Monetary Base Charge / Day (₹)</label>
                    <div class="input-icon-container">
                        <i class="fa-solid fa-indian-rupee-sign"></i>
                        <asp:TextBox ID="txtDailyCharge" runat="server" CssClass="form-control-premium" Placeholder="0.00" autocomplete="off" />
                    </div>
                </div>

                <!-- 🛠️ 100% सटीक चेकबॉक्स (अब ड्रॉपडाउन की झंझट खत्म) -->
                <div class="form-layout-group" style="background: #f1f5f9; padding: 14px 18px; border-radius: 8px; display: flex; align-items: center; gap: 12px;">
                    <asp:CheckBox ID="chkIsOccupied" runat="server" style="width: 20px; height: 20px; accent-color: var(--primary-teal); cursor: pointer;" />
                    <label for="MainContent_chkIsOccupied" style="margin: 0; color: var(--text-navy); font-weight: 600; font-size: 14px; cursor: pointer;">
                        Check this box if Bed is currently Occupied
                    </label>
                </div>

                <div class="form-layout-group mt-4">
                    <asp:LinkButton ID="btnSaveBed" runat="server" CssClass="btn-action-matrix" OnClick="btnSaveBed_Click">
                        <i class="fa-solid fa-shield-heart"></i> Commit Bed Asset
                    </asp:LinkButton>
                </div>
            </div>

            <!-- Right Grid Panel -->
            <div class="premium-glass-panel">
                <div class="panel-heading-title">
                    <i class="fa-solid fa-table-list"></i> Live Operational Bed Registry
                </div>

                <div class="grid-scroller-layout">
                    <asp:GridView ID="gvBeds" runat="server" AutoGenerateColumns="False" CssClass="corporate-census-grid" GridLines="None" ShowHeaderWhenEmpty="true">
                        <Columns>
                            <asp:BoundField DataField="BedID" HeaderText="Asset Reference ID" HeaderStyle-Width="140px" HeaderStyle-CssClass="ps-4" ItemStyle-CssClass="ps-4" />
                            <asp:BoundField DataField="BedNumber" HeaderText="Bed Identifier" HeaderStyle-Width="140px" ItemStyle-Font-Bold="true" />
                            <asp:BoundField DataField="WardName" HeaderText="Ward Classification" />
                            <asp:BoundField DataField="DailyCharge" HeaderText="Base Tariff / Day" DataFormatString="₹{0:N2}" HeaderStyle-Width="150px" />
                            <asp:TemplateField HeaderText="Operational State" HeaderStyle-Width="150px">
                                <ItemTemplate>
                                    <span class='chip-badge <%# Convert.ToBoolean(Eval("IsOccupied")) ? "chip-occupied" : "chip-vacant" %>'>
                                        <i class="fa-solid fa-circle" style="font-size: 5px; margin-right: 4px; vertical-align: middle;"></i>
                                        <%# Convert.ToBoolean(Eval("IsOccupied")) ? "Occupied" : "Vacant" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

        </div>
    </div>
</asp:Content>