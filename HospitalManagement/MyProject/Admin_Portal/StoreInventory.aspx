<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StoreInventory.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.StoreInventory" %>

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

        .store-container {
            display: grid; 
            grid-template-columns: 400px 1fr; 
            gap: 30px;
            align-items: start;
        }

        @media (max-width: 1150px) {
            .store-container { grid-template-columns: 1fr; }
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

        select.form-control { 
            padding-left: 42px; 
            height: 45px; 
            appearance: none;
            -webkit-appearance: none;
        }

        .btn-store {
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

        .btn-store:hover { 
            transform: translateY(-1.5px); 
            box-shadow: 0 6px 18px var(--teal-shadow-hover);
        }

        /* --- TABLE & GRID LEDGER REDESIGN --- */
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
        .status-chip { 
            padding: 6px 12px; 
            border-radius: 50px; 
            font-size: 11.5px; 
            font-weight: 600; 
            display: inline-flex; 
            align-items: center; 
            gap: 6px; 
        }

        .status-ok { 
            background-color: #E6F4EA; 
            color: #137333; 
            border: 1px solid #CEEAD6;
        }

        .status-low { 
            background-color: #FCE8E6; 
            color: #C5221F; 
            border: 1px solid #FAD2CF;
        }

        .asset-name-bold {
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
    <asp:ScriptManager ID="smStore" runat="server" />

    <!-- --- MAIN CONTENT CONTAINER --- -->
    <div class="page-content-wrapper">
        
        <!-- Main Restructured Top Header Heading -->
        <h1 class="main-page-heading">
            <i class="fa-solid fa-boxes-stacked" style="color: var(--primary-teal);"></i> Store Inventory
        </h1>

        <div class="store-container">
            
            <!-- Left Side Panel: Provision Assets -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-boxes-packing" style="color: var(--primary-teal);"></i> Stock Provisioning</h2>
                
                <div class="form-group">
                    <label>Item / Material Name</label>
                    <div class="input-wrapper"><i class="fa-solid fa-box"></i>
                        <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control" placeholder="e.g. Syringes 5ml / Surgical Bed Sheets" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Item Category</label>
                    <div class="input-wrapper"><i class="fa-solid fa-tags"></i>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Surgical Equipments" Value="Surgical" />
                            <asp:ListItem Text="General Consumables" Value="Consumables" />
                            <asp:ListItem Text="Linen & Housekeeping" Value="Housekeeping" />
                            <asp:ListItem Text="Administrative Assets" Value="Administrative" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group">
                    <label>Stock Quantity (Units)</label>
                    <div class="input-wrapper"><i class="fa-solid fa-cubes-stacked"></i>
                        <asp:TextBox ID="txtStockQuantity" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 500" required="true" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Minimum Required Quantity</label>
                    <div class="input-wrapper"><i class="fa-solid fa-triangle-exclamation"></i>
                        <asp:TextBox ID="txtMinRequiredQty" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 20" required="true" />
                    </div>
                </div>

                <asp:Button ID="btnSaveItem" runat="server" Text="Log Asset Into Warehouse" CssClass="btn-store" OnClick="btnSaveItem_Click" />
            </div>

            <!-- Right Side Panel: Live Logistics Warehouse Ledger -->
            <div class="glass-card">
                <h2><i class="fa-solid fa-warehouse" style="color: var(--primary-teal);"></i> Central Logistics Warehouse Ledger</h2>
                <div class="grid-container">
                    <asp:GridView ID="gvStoreInventory" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" DataKeyNames="ItemID" EmptyDataText="Warehouse inventory is currently unpopulated. Log new hospital assets.">
                        <Columns>
                            <asp:BoundField DataField="ItemID" HeaderText="Item Ref ID" HeaderStyle-Width="110px" />
                            
                            <asp:TemplateField HeaderText="Asset Nomenclature">
                                <ItemTemplate>
                                    <span class="asset-name-bold">
                                        <i class="fa-solid fa-dolly" style="color: var(--primary-teal); margin-right:8px;"></i><%# Eval("ItemName") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:BoundField DataField="ItemCategory" HeaderText="Classification" />
                            
                            <asp:BoundField DataField="LastSuppliedDate" HeaderText="Last Supplied Vector" DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" />
                            
                            <asp:TemplateField HeaderText="Current Stock Status">
                                <ItemTemplate>
                                    <span class='status-chip <%# Convert.ToInt32(Eval("StockQuantity")) <= Convert.ToInt32(Eval("MinimumRequiredQuantity")) ? "status-low" : "status-ok" %>'>
                                        <i class="fa-solid fa-circle" style="font-size:6px;"></i> 
                                        <%# Eval("StockQuantity") %> Units <%# Convert.ToInt32(Eval("StockQuantity")) <= Convert.ToInt32(Eval("MinimumRequiredQuantity")) ? "(Restock Required)" : "" %>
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