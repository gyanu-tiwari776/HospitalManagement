<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PharmacyInventory.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.PharmacyInventory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 context library is already inherited from master head layer -->
    <style>
        :root {
            --bg-light-base: #F8FAFC;     /* Slate 50 ultra-premium base */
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

        /* Main Page Heading Styling */
        .main-page-heading {
            font-size: 26px;
            font-weight: 700;
            color: var(--text-navy);
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .inventory-container {
            display: grid; 
            grid-template-columns: 380px 1fr; 
            gap: 30px;
            align-items: start;
        }

        @media (max-width: 1150px) {
            .inventory-container { grid-template-columns: 1fr; }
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

        .btn-vault {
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

        .btn-vault:hover { 
            transform: translateY(-1.5px); 
            box-shadow: 0 6px 18px var(--teal-shadow-hover);
        }

        /* --- PRE-SCROLLABLE GRID SYSTEM & TABLE REDESIGN --- */
        .grid-container { 
            overflow-x: auto; 
            margin-top: 5px; 
            border-radius: 12px;
        }

        .custom-grid { 
            width: 100%; 
            border-collapse: separate; 
            border-spacing: 0 12px; 
            margin-top: -10px;
        }

        /* Modernized Header */
        .custom-grid th {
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

        .custom-grid th:first-child {
            border-top-left-radius: 10px;
            border-bottom-left-radius: 10px;
        }

        .custom-grid th:last-child {
            border-top-right-radius: 10px;
            border-bottom-right-radius: 10px;
        }

        /* Modernized Elegant Rows */
        .custom-grid tr.grid-row { 
            background-color: #ffffff; 
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .custom-grid tr.grid-row:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 10px 20px -10px rgba(13, 148, 136, 0.15);
            background-color: #FCFDFD;
        }

        .custom-grid td { 
            padding: 18px 20px; 
            font-size: 13.5px; 
            color: var(--text-dark); 
            border-top: 1px solid #F1F5F9; 
            border-bottom: 1px solid #F1F5F9; 
        }

        /* Left/Right Border Rounding for Cards Look */
        .custom-grid td:first-child { 
            border-left: 1px solid #F1F5F9; 
            border-top-left-radius: 12px; 
            border-bottom-left-radius: 12px; 
            font-weight: 500;
            color: var(--text-muted);
        }

        .custom-grid td:last-child { 
            border-right: 1px solid #F1F5F9; 
            border-top-right-radius: 12px; 
            border-bottom-right-radius: 12px; 
        }

        /* --- STATUS CHIPS & LABELS --- */
        .stock-chip { 
            padding: 6px 12px; 
            border-radius: 50px; 
            font-size: 11.5px; 
            font-weight: 600; 
            display: inline-flex; 
            align-items: center; 
            gap: 6px; 
        }

        .stock-safe { 
            background-color: #E6F4EA; 
            color: #137333; 
            border: 1px solid #CEEAD6;
        }

        .stock-warning { 
            background-color: #FCE8E6; 
            color: #C5221F; 
            border: 1px solid #FAD2CF;
        }

        .location-tag { 
            background-color: #F8FAFC; 
            color: #475569; 
            padding: 6px 12px; 
            border-radius: 8px; 
            font-family: 'Poppins', sans-serif;
            font-weight: 500; 
            font-size: 12px;
            border: 1px solid var(--border-soft);
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .item-name-bold {
            font-size: 14px;
            font-weight: 600;
            color: var(--text-navy);
        }
    </style>

    <script type="text/javascript">
        window.triggerNotification = function (iconType, headerTitle, messageBody) {
            if (typeof firePremiumAlert === "function") {
                firePremiumAlert(headerTitle, messageBody, iconType);
            } else {
                Swal.fire({
                    icon: iconType,
                    title: headerTitle,
                    text: messageBody,
                    confirmButtonColor: '#0D9488',
                    background: '#ffffff',
                    timer: 3500
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager Injected to Support Dynamic Postbacks and Async Extensions Seamlessly -->
    <asp:ScriptManager ID="smPharmacy" runat="server" />

    <!-- --- MAIN CONTAINER --- -->
    <div class="page-content-wrapper">
        
        <h1 class="main-page-heading">
            <i class="fa-solid fa-boxes-packing" style="color: var(--primary-teal);"></i> Pharmacy Inventory
        </h1>

        <div class="inventory-container">
            
            <!-- Left Side Card (Form Inputs) -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-prescription-bottle-medical" style="color: var(--primary-teal);"></i> Stock Provisioning</h2>
                
                <div class="form-group">
                    <label>Medicine / Item Name</label>
                    <div class="input-wrapper"><i class="fa-solid fa-capsules"></i>
                        <asp:TextBox ID="txtMedicineName" runat="server" CssClass="form-control" placeholder="e.g. Amoxicillin 500mg" MaxLength="250" />
                    </div>
                </div>
                <div class="form-group">
                    <label>Batch Code Number</label>
                    <div class="input-wrapper"><i class="fa-solid fa-box-tissue"></i>
                        <asp:TextBox ID="txtBatchNumber" runat="server" CssClass="form-control" placeholder="e.g. BATCH-9918B" MaxLength="100" />
                    </div>
                </div>
                <div class="form-group">
                    <label>Expiry Date</label>
                    <div class="input-wrapper"><i class="fa-solid fa-calendar-alt"></i>
                        <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" TextMode="Date" />
                    </div>
                </div>
                <div class="form-group">
                    <label>Available Quantity (Units)</label>
                    <div class="input-wrapper"><i class="fa-solid fa-boxes-stacked"></i>
                        <asp:TextBox ID="txtAvailableQty" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 250" />
                    </div>
                </div>
                <div class="form-group">
                    <label>Unit Base Price (₹)</label>
                    <div class="input-wrapper"><i class="fa-solid fa-indian-rupee-sign"></i>
                        <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="form-control" placeholder="0.00" />
                    </div>
                </div>
                <div class="form-group">
                    <label>Rack / Storage Location</label>
                    <div class="input-wrapper"><i class="fa-solid fa-layer-group"></i>
                        <asp:TextBox ID="txtRackLocation" runat="server" CssClass="form-control" placeholder="e.g. Rack-A1" MaxLength="50" />
                    </div>
                </div>

                <asp:Button ID="btnCommitStock" runat="server" Text="Log Asset Into Vault" CssClass="btn-vault" OnClick="btnCommitStock_Click" />
            </div>

            <!-- Right Side Card (Grid Table) -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-warehouse" style="color: var(--primary-teal);"></i> Pharmacy Stock Ledger</h2>
                <div class="grid-container">
                    <asp:GridView ID="gvPharmacyInventory" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" DataKeyNames="MedicineID" EmptyDataText="Pharmacy warehouse is currently unpopulated. Log new clinical item assets.">
                        <Columns>
                            <asp:BoundField DataField="MedicineID" HeaderText="# Ref" HeaderStyle-Width="60px" />
                            
                            <asp:TemplateField HeaderText="Medicine Nomenclature">
                                <ItemTemplate>
                                    <span class="item-name-bold">
                                        <i class="fa-solid fa-pills" style="color: var(--primary-teal); margin-right:8px;"></i><%# Eval("MedicineName") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:BoundField DataField="BatchNumber" HeaderText="Batch Id" />
                            
                            <asp:BoundField DataField="ExpiryDate" HeaderText="Expiry" DataFormatString="{0:dd-MMM-yyyy}" />
                            
                            <asp:BoundField DataField="UnitPrice" HeaderText="Cost (Unit)" DataFormatString="₹{0:N2}" />
                            
                            <asp:TemplateField HeaderText="Storage Coordinate">
                                <ItemTemplate>
                                    <span class="location-tag">
                                        <i class="fa-solid fa-location-dot" style="font-size:11px; color: var(--primary-teal);"></i>
                                        <%# string.IsNullOrEmpty(Eval("RackLocation").ToString()) ? "Unassigned" : Eval("RackLocation") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Stock Availability">
                                <ItemTemplate>
                                    <span class='stock-chip <%# Convert.ToInt32(Eval("AvailableQuantity")) <= 20 ? "stock-warning" : "stock-safe" %>'>
                                        <i class="fa-solid fa-circle" style="font-size:6px;"></i> <%# Eval("AvailableQuantity") %> Qty
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <RowStyle CssClass="grid-row" />
                    </asp:GridView>
                </div>
            </div>

        </div>
    </div>
</asp:Content>