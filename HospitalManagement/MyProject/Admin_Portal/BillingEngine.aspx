<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BillingEngine.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.BillingEngine" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- SweetAlert2 dynamic triggers map inside master head layer -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        /* MAPPED DIRECTLY TO SITE.MASTER AQUATIC CHROMATIC SCHEME */
        .page-content-wrapper {
            max-width: 1440px;
            margin: 40px auto;
            padding: 0 40px;
            box-sizing: border-box;
        }

        .main-page-heading {
            font-size: 26px;
            font-weight: 700;
            color: var(--dark-teal);
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .split-container {
            display: grid; 
            grid-template-columns: 1.3fr 1fr; 
            gap: 30px;
            align-items: start;
        }

        .glass-card {
            background: var(--panel-white); 
            border-radius: 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.02), 0 8px 10px -6px rgba(0, 0, 0, 0.02);
            border: 1px solid #e2e8f0; 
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
            background: linear-gradient(90deg, var(--primary-teal), var(--cyan-accent));
            border-radius: 16px 16px 0 0;
        }

        h3 {
            color: var(--dark-teal); 
            font-size: 18px; 
            font-weight: 700; 
            margin-top: 0; 
            margin-bottom: 25px;
            display: flex; 
            align-items: center; 
            gap: 12px;
        }

        /* FORMS & GRID FIELDS SYSTEM */
        .form-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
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

        .form-control {
            width: 100%; 
            padding: 11px 16px; 
            border: 1.5px solid #e2e8f0;
            border-radius: 8px; 
            font-family: 'Poppins', sans-serif;
            font-size: 13.5px; 
            color: var(--text-dark); 
            background-color: #f1f5f9;
            box-sizing: border-box; 
            transition: all 0.25s ease;
        }

        .form-control:focus {
            background-color: #ffffff; 
            border-color: var(--primary-teal);
            box-shadow: 0 0 0 4px rgba(0, 121, 107, 0.12); 
            outline: none;
        }

        /* PREMIUM FINANCES SUMMARY WIDGET */
        .summary-widget {
            background: linear-gradient(135deg, var(--dark-teal) 0%, #0c1b19 100%);
            color: white; 
            border-radius: 12px; 
            padding: 22px; 
            margin-bottom: 25px;
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 15px;
            box-shadow: 0 4px 15px rgba(0, 77, 64, 0.08);
        }
        .summary-widget .summary-item { display: flex; flex-direction: column; }
        .summary-widget .summary-item .label { font-size: 10px; color: #94a3b8; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px;}
        .summary-widget .summary-item .value { font-size: 24px; font-weight: 700; color: #ffffff; margin-top: 4px; }
        .summary-widget .summary-item .value.grand-total { color: var(--cyan-accent); }

        /* INTERACTION COMMAND ACTIONS */
        .btn-submit {
            background: linear-gradient(135deg, var(--primary-teal), var(--dark-teal));
            color: #ffffff !important; 
            border: none; 
            width: 100%; 
            padding: 13px;
            font-size: 14px; 
            font-weight: 600; 
            border-radius: 30px; 
            cursor: pointer;
            box-shadow: 0 4px 14px rgba(0, 121, 107, 0.2); 
            transition: all 0.2s ease;
            display: flex; 
            align-items: center; 
            justify-content: center; 
            gap: 10px; 
            margin-top: 15px;
        }

        .btn-submit:hover { 
            transform: translateY(-1.5px); 
            box-shadow: 0 6px 20px rgba(0, 121, 107, 0.35);
        }

        .btn-secondary-receipt {
            border: 2px solid var(--primary-teal);
            color: var(--primary-teal) !important;
            padding: 6px 14px;
            border-radius: 20px; 
            font-size: 12px; 
            font-weight: 600; 
            cursor: pointer; 
            background: transparent;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none !important;
        }
        .btn-secondary-receipt:hover { 
            background-color: var(--primary-teal); 
            color: white !important; 
        }

        /* CUSTOM LEDGER TRANSACTIONS TABLE GridView */
        .custom-ledger-grid { 
            width: 100%; 
            border-collapse: separate; 
            border-spacing: 0 12px; 
        }

        .custom-ledger-grid th {
            background-color: #f1f5f9; 
            color: var(--dark-teal); 
            padding: 14px 16px;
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
            transition: all 0.25s ease;
        }

        .custom-ledger-grid tr.grid-row-style:hover { 
            transform: translateY(-2px); 
            box-shadow: 0 10px 20px -10px rgba(0, 121, 107, 0.15);
            background-color: #fcfdfd;
        }

        .custom-ledger-grid td { 
            padding: 14px 16px; 
            font-size: 13.5px; 
            color: var(--text-dark); 
            border-top: 1px solid #f1f5f9; 
            border-bottom: 1px solid #f1f5f9; 
        }

        .custom-ledger-grid td:first-child { 
            border-left: 1px solid #f1f5f9; 
            border-top-left-radius: 12px; 
            border-bottom-left-radius: 12px; 
            font-weight: 600;
        }

        .custom-ledger-grid td:last-child { 
            border-right: 1px solid #f1f5f9; 
            border-top-right-radius: 12px; 
            border-bottom-right-radius: 12px; 
        }

        .status-badge-pill { 
            padding: 6px 14px; 
            border-radius: 50px; 
            font-size: 11.5px; 
            font-weight: 600; 
            display: inline-flex; 
            align-items: center; 
            gap: 6px; 
            background-color: rgba(0, 121, 107, 0.05); 
            color: var(--primary-teal); 
            border: 1px solid rgba(0, 121, 107, 0.12);
        }

        .empty-grid-msg { 
            padding: 35px 10px; 
            color: var(--text-muted); 
            text-align: center; 
            display: block; 
            font-size: 14px;
        }
    </style>
    
    <script>
        window.triggerAlert = (type, title, message) => {
            Swal.fire({
                title: title,
                text: message,
                icon: type,
                background: '#ffffff',
                color: '#1e293b',
                confirmButtonColor: '#00796b'
            });
        }

        function calculateInvoiceTotal() {
            var docFeeInput = document.getElementById('<%= txtDocFee.ClientID %>');
            var pharmacyFeeInput = document.getElementById('<%= txtPharmacyCharges.ClientID %>');
            var labFeeInput = document.getElementById('<%= txtLabCharges.ClientID %>');
            var roomFeeInput = document.getElementById('<%= txtRoomCharges.ClientID %>'); 
            var discountInput = document.getElementById('<%= txtDiscount.ClientID %>');

            var docFee = docFeeInput ? (parseFloat(docFeeInput.value) || 0) : 0;
            var pharmacyFee = pharmacyFeeInput ? (parseFloat(pharmacyFeeInput.value) || 0) : 0;
            var labFee = labFeeInput ? (parseFloat(labFeeInput.value) || 0) : 0;
            var roomFee = roomFeeInput ? (parseFloat(roomFeeInput.value) || 0) : 0;
            var discount = discountInput ? (parseFloat(discountInput.value) || 0) : 0;

            var subTotal = docFee + pharmacyFee + labFee + roomFee;
            var grandTotal = subTotal - discount;
            if (grandTotal < 0) grandTotal = 0;

            var widgetSub = document.getElementById('lblWidgetSubTotal');
            var widgetGrand = document.getElementById('lblWidgetGrandTotal');

            if (widgetSub) widgetSub.innerText = '₹' + subTotal.toFixed(2);
            if (widgetGrand) widgetGrand.innerText = '₹' + grandTotal.toFixed(2);
        }

        document.addEventListener("DOMContentLoaded", function () {
            calculateInvoiceTotal();
        });
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- --- MAPPED WRAPPER WITHIN SITE.MASTER INHERITED WORKSPACE --- -->
    <div class="page-content-wrapper">
        
        <h1 class="main-page-heading">
            <i class="fa-solid fa-calculator" style="color: var(--primary-teal);"></i> Billing Ledger & Financial Counter
        </h1>

        <div class="split-container">
            <!-- Left Block: Invoice Generation Form -->
            <div class="glass-card">
                <h3><i class="fa-solid fa-file-invoice-dollar" style="color: var(--primary-teal);"></i> Counter Invoice Generation</h3>
                 
                <!-- Live Summary Widget Display -->
                <div class="summary-widget">
                    <div class="summary-item">
                        <span class="label">Sub Total Breakdown</span>
                        <span class="value" id="lblWidgetSubTotal">₹0.00</span>
                    </div>
                    <div class="summary-item">
                        <span class="label">Net Payable Amount</span>
                        <span class="value grand-total" id="lblWidgetGrandTotal">₹0.00</span>
                    </div>
                </div>

                <div class="form-grid-2">
                    <div class="form-group">
                        <label>Active Consultation / UHID</label>
                        <asp:DropDownList ID="ddlConsultation" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlConsultation_SelectedIndexChanged"></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Payment Mechanism</label>
                        <asp:DropDownList ID="ddlPaymentMode" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Digital Wallet / UPI" Value="UPI" />
                            <asp:ListItem Text="Hard Cash" Value="Cash" />
                            <asp:ListItem Text="Credit/Debit Card" Value="Card" />
                        </asp:DropDownList>
                    </div>
                </div>

                <h4 style="color:var(--text-muted); margin: 25px 0 15px 0; font-size:13px; border-bottom: 1px dashed #cbd5e1; padding-bottom:8px; text-transform:uppercase; letter-spacing:0.5px; font-weight:600;">Fee Distribution Breakup</h4>
                
                <div class="form-grid-2">
                    <div class="form-group">
                        <label>Consultation Fee (₹)</label>
                        <asp:TextBox ID="txtDocFee" runat="server" CssClass="form-control" Text="0.00" onkeyup="calculateInvoiceTotal()"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Pharmacy Charges (₹)</label>
                        <asp:TextBox ID="txtPharmacyCharges" runat="server" CssClass="form-control" placeholder="0.00" onkeyup="calculateInvoiceTotal()"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Laboratory/Diagnostics (₹)</label>
                        <asp:TextBox ID="txtLabCharges" runat="server" CssClass="form-control" placeholder="0.00" onkeyup="calculateInvoiceTotal()"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Room / Ward Charges (₹)</label>
                        <asp:TextBox ID="txtRoomCharges" runat="server" CssClass="form-control" Text="0.00" placeholder="0.00" onkeyup="calculateInvoiceTotal()"></asp:TextBox>
                    </div>
                </div>

                <div class="form-grid-2" style="margin-top: 5px;">
                    <div class="form-group">
                        <label>Special Waiver / Discount (₹)</label>
                        <asp:TextBox ID="txtDiscount" runat="server" CssClass="form-control" placeholder="0.00" onkeyup="calculateInvoiceTotal()"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Billing Remarks / Context</label>
                        <asp:TextBox ID="txtRemarks" runat="server" CssClass="form-control" placeholder="Routine general checkup billing..."></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnGenerateInvoice" runat="server" 
                            Text="Finalize Transaction & Settle Ledger" 
                            CssClass="btn-submit" 
                            OnClick="btnGenerateInvoice_Click" />
            </div>

            <!-- Right Block: Transaction Logs -->
            <div class="glass-card">
                <h3><i class="fa-solid fa-receipt" style="color: var(--primary-teal);"></i> Recent Transactions (Today)</h3>
                <div style="overflow-x:auto;">
                    <asp:GridView ID="gvTransactions" runat="server" AutoGenerateColumns="False" CssClass="custom-ledger-grid" GridLines="None" OnRowCommand="gvTransactions_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="BillNumber" HeaderText="Bill No" />
                            <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                            <asp:BoundField DataField="TotalAmount" HeaderText="Total Bill" DataFormatString="₹{0:N2}" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="status-badge-pill">
                                        <i class="fa-solid fa-circle" style="font-size:5px;"></i> Settled
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkPrint" runat="server" CommandName="PrintBill" CommandArgument='<%# Eval("BillNumber") %>' CssClass="btn-secondary-receipt">
                                        <i class="fa-solid fa-print"></i> Receipt
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <RowStyle CssClass="grid-row-style" />
                        <EmptyDataTemplate>
                            <span class="empty-grid-msg">
                                <i class="fa-solid fa-hourglass-start" style="font-size: 24px; margin-bottom: 10px; color: #cbd5e1; display:block;"></i>
                                No invoices cleared in the current session.
                            </span>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>