<%@ Page Title="Discharge Summary Desk" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DischargeSummary.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.DischargeSummary" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* MAPPED DIRECTLY TO SITE.MASTER AQUATIC CHROMATIC SCHEME VARIABLES */
        .page-wrapper {
            padding: 40px;
            max-width: 1440px;
            margin: 0 auto;
            box-sizing: border-box;
        }

        .page-header {
            margin-bottom: 35px;
            border-bottom: 1px solid rgba(0, 121, 107, 0.08);
            padding-bottom: 20px;
        }

        .page-header h2 {
            color: var(--dark-teal);
            font-weight: 700;
            margin: 0;
            font-size: 28px;
            letter-spacing: -0.5px;
        }

        .page-header p {
            color: var(--text-muted);
            margin: 6px 0 0 0;
            font-size: 14.5px;
        }

        .main-layout {
            display: grid;
            grid-template-columns: 1.25fr 1.75fr;
            gap: 30px;
            align-items: start;
        }

        @media (max-width: 1200px) {
            .main-layout { grid-template-columns: 1fr; }
        }

        /* PANEL CARDS ARCHITECTURE */
        .panel-card {
            background: var(--panel-white);
            border-radius: 16px;
            padding: 30px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.03);
            position: relative;
            overflow: hidden;
            box-sizing: border-box;
        }

        .panel-card.card-left::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-teal), var(--cyan-accent));
        }

        .panel-card.card-right::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--cyan-accent), var(--dark-teal));
        }

        .panel-title {
            font-size: 16px;
            color: var(--dark-teal);
            font-weight: 700;
            margin-bottom: 25px;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 12px;
            border-bottom: 2px solid #e2e8f0;
        }

        /* FORMS & INPUT CONTROLS */
        .form-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 5px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--dark-teal);
            font-weight: 600;
            font-size: 13.5px;
        }

        .form-control-custom, .form-select-custom {
            width: 100%;
            padding: 13px 16px;
            border: 1px solid transparent;
            border-radius: 8px;
            color: var(--text-dark);
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            background-color: #f1f5f9;
            transition: all 0.2s ease;
            box-sizing: border-box;
        }

        .form-control-custom:focus, .form-select-custom:focus {
            background-color: #FFFFFF;
            border-color: var(--primary-teal);
            box-shadow: 0 0 0 3px rgba(0, 121, 107, 0.12);
            outline: none;
        }

        /* Patient Info Context Meta Banner */
        .status-box {
            background: rgba(0, 121, 107, 0.03);
            border: 1px solid rgba(0, 121, 107, 0.15);
            border-left: 4px solid var(--primary-teal);
            border-radius: 10px;
            padding: 14px 18px;
            margin-bottom: 25px;
            font-size: 13.5px;
            color: var(--text-dark);
            display: none;
            line-height: 1.6;
        }

        .status-box.active {
            display: block;
            animation: fadeIn 0.4s ease;
        }

        /* Action Exec Button */
        .btn-action-discharge {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, var(--primary-teal), var(--dark-teal));
            border: none;
            color: #ffffff !important;
            font-weight: 600;
            border-radius: 30px;
            cursor: pointer;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            font-size: 14.5px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            text-decoration: none;
            box-shadow: 0 4px 14px rgba(0, 121, 107, 0.2);
            margin-top: 10px;
        }

        .btn-action-discharge:hover {
            transform: translateY(-1.5px);
            box-shadow: 0 6px 20px rgba(0, 121, 107, 0.35);
        }

        /* GRIDVIEW DESIGN LAYER */
        .grid-container {
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
            max-height: 480px;
        }

        .corporate-grid {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
            background: #FFFFFF;
        }

        .corporate-grid th {
            background-color: #F8FAFC;
            color: var(--primary-teal);
            font-weight: 600;
            text-align: left;
            padding: 14px 18px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .corporate-grid td {
            padding: 14px 18px;
            border-bottom: 1px solid #e2e8f0;
            color: var(--text-dark);
            font-size: 13.5px;
            vertical-align: middle;
        }

        .corporate-grid tr:hover {
            background-color: #F8FAFC;
        }

        .btn-select-pill {
            background-color: var(--primary-teal);
            color: white !important;
            padding: 6px 14px;
            border-radius: 50px;
            font-size: 12px;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.2s ease;
        }

        .btn-select-pill:hover {
            background-color: var(--dark-teal);
            transform: translateY(-1px);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-5px); }
            to { opacity: 1; transform: translateY(0); }
        }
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
                    background: '#ffffff',
                    color: '#1e293b',
                    confirmButtonColor: '#00796b'
                });
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 🛠️ FIXED: Added missing ScriptManager at the top of the content workspace context -->
    <asp:ScriptManager ID="SM_DischargeEngine" runat="server" />

    <asp:UpdatePanel ID="UP_DischargeDesk" runat="server">
        <ContentTemplate>
            <div class="page-wrapper">
                <div class="page-header">
                    <h2>Discharge Summary Desk</h2>
                    <p>Manage active floor departures, finalize clinical discharge transcripts, and release allocated medical beds.</p>
                </div>

                <div class="main-layout">
                    
                    <!-- LEFT COLUMN: Active Admitted Patients Grid Card -->
                    <div class="panel-card card-left">
                        <div class="panel-title">
                            <i class="fa-solid fa-bed" style="color: var(--primary-teal);"></i> Admitted Census Tracker
                        </div>
                        <p style="font-size: 13.5px; color: var(--text-muted); margin-top: -15px; margin-bottom: 20px;">
                            Select an active inpatient from the pool below to generate summary paperwork.
                        </p>
                        
                        <div class="grid-container">
                            <asp:GridView ID="gvActiveAdmissions" runat="server" AutoGenerateColumns="False" 
                                CssClass="corporate-grid" GridLines="None" DataKeyNames="AdmissionID,BedID,FullName,PatientUHID" 
                                OnSelectedIndexChanged="gvActiveAdmissions_SelectedIndexChanged">
                                <Columns>
                                    <asp:TemplateField HeaderText="Patient">
                                        <ItemTemplate>
                                            <strong><%# Eval("FullName") %></strong><br />
                                            <span style="font-size:11.5px; color: var(--text-muted);">UHID: <%# Eval("PatientUHID") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="BedNumber" HeaderText="Bed / Ward" />
                                    <asp:BoundField DataField="AdmissionDate" HeaderText="Admit Date" DataFormatString="{0:dd-MMM-yyyy}" />
                                    <asp:TemplateField HeaderStyle-Width="100px">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkSelect" runat="server" CommandName="Select" CssClass="btn-select-pill">
                                                <i class="fa-solid fa-file-pen"></i> Select
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataTemplate>
                                    <div style="padding: 30px; text-align: center; color: var(--text-muted); font-size: 14px;">
                                        <i class="fa-solid fa-circle-check" style="color: var(--primary-teal); font-size: 28px; margin-bottom: 12px;"></i><br />
                                        No active patients currently admitted in the wards.
                                    </div>
                                </EmptyDataTemplate>
                            </asp:GridView>
                        </div>
                    </div>

                    <!-- RIGHT COLUMN: Discharge Formalities Form Card -->
                    <div class="panel-card card-right">
                        <div class="panel-title">
                            <i class="fa-solid fa-file-invoice" style="color: var(--primary-teal);"></i> Discharge Protocol & Clinical Summary
                        </div>

                        <!-- Selected Patient Context Banner -->
                        <div id="divPatientMeta" runat="server" class="status-box">
                            <i class="fa-solid fa-hospital-user" style="color: var(--primary-teal); margin-right: 6px;"></i> 
                            <strong>Active Profile:</strong> <asp:Label ID="lblMetaName" runat="server" Text="-" /> 
                            <span style="margin: 0 12px; color: #e2e8f0;">|</span>
                            <strong>Allotted Bed:</strong> <asp:Label ID="lblMetaBed" runat="server" Text="-" />
                            <asp:HiddenField ID="hfAdmissionID" runat="server" />
                            <asp:HiddenField ID="hfBedID" runat="server" />
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Condition at Discharge</label>
                                <asp:DropDownList ID="ddlCondition" runat="server" CssClass="form-select-custom">
                                    <asp:ListItem Value="Stable / Recovered">Stable / Recovered</asp:ListItem>
                                    <asp:ListItem Value="Significantly Improved">Significantly Improved</asp:ListItem>
                                    <asp:ListItem Value="LAMA (Left Against Medical Advice)">LAMA (Left Against Medical Advice)</asp:ListItem>
                                    <asp:ListItem Value="Shifted / Referred to Higher Center">Shifted / Referred to Higher Center</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="form-group">
                                <label>Discharge Date & Time</label>
                                <asp:TextBox ID="txtDischargeDate" runat="server" CssClass="form-control-custom" TextMode="DateTimeLocal" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Course in Hospital / Treatment Summary</label>
                            <asp:TextBox ID="txtTreatmentSummary" runat="server" CssClass="form-control-custom" TextMode="MultiLine" Rows="3" 
                                Placeholder="Brief history of treatment provided during ward stay, surgeries performed, and response..." />
                        </div>

                        <div class="form-group">
                            <label>Advice on Discharge (Home Medications & Care)</label>
                            <asp:TextBox ID="txtAdvice" runat="server" CssClass="form-control-custom" TextMode="MultiLine" Rows="4" 
                                Placeholder="1. Complete rest for 7 days.&#10;2. Tab MultiVitamin -- Once Daily after breakfast.&#10;3. Review in OPD after 1 week or immediately if fever spikes." />
                        </div>

                        <asp:LinkButton ID="btnProcessDischarge" runat="server" CssClass="btn-action-discharge" OnClick="btnProcessDischarge_Click">
                            <i class="fa-solid fa-circle-check"></i> Approve & Execute Patient Discharge
                        </asp:LinkButton>
                    </div>

                </div>
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>