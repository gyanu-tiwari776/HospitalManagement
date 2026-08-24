<%@ Page Title="Pharmacy Billing Desk" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PharmacyBilling.aspx.cs" Inherits="HospitalManagement.PharmacyBilling" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --bg-light-base: #F3F4F6;     /* Light premium background */
            --card-white: #FFFFFF;        /* Crisp white container */
            --text-navy: #0F172A;          /* Slate 900 for high readability */
            --text-dark: #334155;          
            --text-muted: #64748B;        
            --primary-teal: #0D9488;      /* CarePulse teal */
            --primary-hover: #0F766E;     
            --border-soft: #E2E8F0;       
            --input-bg: #F8FAFC;          
            
            --teal-gradient-start: #2DD4BF;
            --teal-gradient-end: #0D9488;
            --teal-shadow: rgba(13, 148, 136, 0.2);
            --teal-shadow-hover: rgba(13, 148, 136, 0.35);
        }

        /* --- WRAPPER & CONTAINER --- */
        .page-wrapper {
            padding: 40px 24px;
            max-width: 1440px;
            margin: 0 auto;
            box-sizing: border-box;
        }

        .billing-container {
            background: var(--card-white);
            border-radius: 16px;
            padding: 35px;
            border: 1px solid var(--border-soft);
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.05);
            position: relative;
            box-sizing: border-box;
        }

        .billing-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--teal-gradient-start), var(--teal-gradient-end));
            border-radius: 16px 16px 0 0;
        }

        .header-banner-custom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 20px;
            margin-bottom: 35px;
            border-bottom: 1px solid var(--border-soft);
        }

        .header-banner-custom h2 {
            font-size: 22px;
            color: var(--text-navy);
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .system-date {
            background-color: rgba(13, 148, 136, 0.08);
            color: var(--primary-teal);
            padding: 8px 18px;
            border-radius: 50px;
            font-size: 13px;
            font-weight: 600;
            border: 1px solid rgba(13, 148, 136, 0.15);
        }

        /* --- INPUT FIELDS & GRID --- */
        .grid-inputs {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 8px;
            color: var(--text-navy);
            font-weight: 600;
            font-size: 13px;
        }

        .form-control-custom {
            width: 100%;
            padding: 12px 16px;
            border: 1.5px solid #E2E8F0;
            border-radius: 10px;
            color: var(--text-dark);
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            background-color: var(--input-bg);
            transition: all 0.25s ease;
            box-sizing: border-box;
        }

        .form-control-custom:focus {
            background-color: #FFFFFF;
            border-color: var(--primary-teal);
            box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.15);
            outline: none;
        }

        /* Interactive active state style for Net Amount when updated */
        .net-amount-active {
            border-color: var(--primary-teal) !important;
            background-color: #F0FDF4 !important;
            font-weight: bold;
        }

        /* --- ACTION ZONE --- */
        .action-zone {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 20px;
            border-top: 1px solid var(--border-soft);
            padding-top: 25px;
            flex-wrap: wrap;
        }

        .btn-action-teal {
            padding: 14px 30px;
            background: linear-gradient(135deg, var(--teal-gradient-start), var(--teal-gradient-end));
            border: none;
            color: #ffffff !important;
            font-weight: 600;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.2s ease;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            box-shadow: 0 4px 14px var(--teal-shadow);
        }

        .btn-action-teal:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px var(--teal-shadow-hover);
        }

        /* --- Blue/Green Feedback Toast --- */
        .status-message {
            font-size: 13.5px;
            font-weight: 500;
            padding: 10px 20px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.02);
        }

        .msg-success {
            background-color: #ECFDF5;
            color: #065F46;
            border: 1px solid #A7F3D0;
        }

        .msg-error {
            background-color: #FEF2F2;
            color: #991B1B;
            border: 1px solid #FCA5A5;
        }
    </style>

    <script type="text/javascript">
        function calculateNet() {
            var txtTotal = document.getElementById('<%= txtTotal.ClientID %>');
            var txtDiscount = document.getElementById('<%= txtDiscount.ClientID %>');
            var txtNet = document.getElementById('<%= txtNet.ClientID %>');

            if (!txtTotal || !txtDiscount || !txtNet) return;

            var total = parseFloat(txtTotal.value) || 0;
            var discount = parseFloat(txtDiscount.value) || 0;

            var net = total - discount;
            if (net < 0) net = 0;

            txtNet.value = net.toFixed(2);

            if (net > 0) {
                txtNet.classList.add("net-amount-active");
            } else {
                txtNet.classList.remove("net-amount-active");
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ScriptManager injected to support async extensions cleanly inside Master workspace template -->
    <asp:ScriptManager ID="SM_PharmacyBilling" runat="server" />

    <div class="page-wrapper">
        <div class="billing-container">
            
            <div class="header-banner-custom">
                <h2><i class="fa-solid fa-file-invoice-dollar" style="color: var(--primary-teal);"></i> Pharmacy Billing Desk</h2>
                <div class="system-date">System Date: <%= DateTime.Now.ToString("yyyy-MM-dd") %></div>
            </div>

            <div class="grid-inputs">
                <div class="form-group">
                    <label>Patient UHID (Optional)</label>
                    <asp:TextBox ID="txtUHID" runat="server" CssClass="form-control-custom" Placeholder="e.g., 1001" autocomplete="off"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Total Gross Amount <span style="color: var(--primary-teal); font-weight: bold;">*</span></label>
                    <asp:TextBox ID="txtTotal" runat="server" CssClass="form-control-custom" Placeholder="0.00" onkeyup="calculateNet()" autocomplete="off"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Discount Amount</label>
                    <asp:TextBox ID="txtDiscount" runat="server" CssClass="form-control-custom" Placeholder="0.00" onkeyup="calculateNet()" autocomplete="off"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Net Payable Amount</label>
                    <asp:TextBox ID="txtNet" runat="server" CssClass="form-control-custom" Placeholder="0.00"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Payment Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control-custom">
                        <asp:ListItem Value="Paid">Paid</asp:ListItem>
                        <asp:ListItem Value="Due">Due</asp:ListItem>
                        <asp:ListItem Value="Refunded">Refunded</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="action-zone">
                <asp:Label ID="lblMessage" runat="server" CssClass="status-message" Visible="false"></asp:Label>
                
                <asp:LinkButton ID="btnSave" runat="server" CssClass="btn-action-teal" OnClick="btnSave_Click">
                    <i class="fa-solid fa-print"></i> Generate & Save Invoice
                </asp:LinkButton>
            </div>

        </div>
    </div>
</asp:Content>