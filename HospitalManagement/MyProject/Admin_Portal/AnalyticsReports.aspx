<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AnalyticsReports.aspx.cs" Inherits="HospitalManagement.MyProject.Admin_Portal.AnalyticsReports" Title="CarePulse | Financial Analytics & Intelligence" %>



<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

    <style>

        :root {

            --brand-glow: #00e676;

            --body-bg: #f8fafc;

            --card-border-blue: #3b82f6;

            --text-muted: #64748b;

            --success-green: #10b981;

            --danger-red: #ef4444;

            --warning-amber: #f59e0b;

            --primary-dark: #0f172a;

        }



        .analytics-workspace-wrapper {

            padding: 40px; 

            box-sizing: border-box; 

            max-width: 1400px; 

            margin: 0 auto;

            width: 100%;

        }



        /* Smart Metrics Row */

        .metrics-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 35px; }

        .metric-card {

            background: white; border-radius: 16px; padding: 20px;

            display: flex; align-items: center; justify-content: space-between;

            box-shadow: 0 4px 20px rgba(0,0,0,0.02); border-left: 5px solid var(--card-border-blue);

        }

        .metric-card.revenue { border-left-color: var(--success-green); }

        .metric-card.pharmacy { border-left-color: var(--warning-amber); }

        .metric-card.lab { border-left-color: #a855f7; }

        

        .metric-info .metric-label { font-size: 12px; color: var(--text-muted); font-weight: 600; text-transform: uppercase; margin-bottom: 5px; }

        .metric-info .metric-value { font-size: 22px; font-weight: 700; color: var(--primary-dark); }

        .metric-icon { width: 48px; height: 48px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 20px; }

        .metric-card.revenue .metric-icon { background: rgba(16,185,129,0.1); color: var(--success-green); }

        .metric-card.pharmacy .metric-icon { background: rgba(245,158,11,0.1); color: var(--warning-amber); }

        .metric-card.lab .metric-icon { background: rgba(168,85,247,0.1); color: #a855f7; }

        .metric-card.consultation .metric-icon { background: rgba(59,130,246,0.1); color: var(--card-border-blue); }



        /* Layout Architecture */

        .analytics-layout { display: grid; grid-template-columns: 1fr; gap: 30px; }

        .table-card { 

            background: white; border-radius: 16px; padding: 30px; 

            box-shadow: 0 4px 25px rgba(0,0,0,0.02); border-top: 5px solid var(--card-border-blue); 

            margin-bottom: 30px;

        }

        .table-card h3 { margin-top: 0; margin-bottom: 25px; color: var(--primary-dark); display: flex; align-items: center; justify-content: space-between; font-size: 20px; }

        .table-card h3 span { display: flex; align-items: center; gap: 10px; }

        .table-card h3 i { color: var(--card-border-blue); }



        /* Controls Framework */

        .filter-row { display: flex; gap: 20px; align-items: flex-end; margin-bottom: 20px; background: #f8fafc; padding: 20px; border-radius: 12px; flex-wrap: wrap; }

        .form-group { margin-bottom: 0; flex: 1; min-width: 180px; }

        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: #475569; font-size: 13px; }

        .form-control { 

            width: 100%; padding: 11px 14px; border: 1px solid #cbd5e1; border-radius: 8px; 

            box-sizing: border-box; font-size: 13px; background-color: white; color: #334155; outline: none; transition: border-color 0.2s;

        }

        .form-control:focus { border-color: var(--card-border-blue); }

        .btn-filter {

            background: #1e293b; color: white; border: none; padding: 11px 24px;

            border-radius: 8px; font-size: 13px; font-weight: 600; cursor: pointer; transition: all 0.2s; height: 40px;

        }

        .btn-filter:hover { background: #0f172a; }

        .btn-success { background: var(--success-green); }

        .btn-success:hover { background: #059669; }



        /* GridView Styling */

        .grid-view { width: 100%; border-collapse: collapse; font-size: 13px; background: white; margin-top: 15px; }

        .grid-view th { background-color: #f8fafc; color: var(--text-muted); font-weight: 600; text-align: left; padding: 14px; border-bottom: 2px solid #e2e8f0; }

        .grid-view td { padding: 14px; border-bottom: 1px solid #e2e8f0; color: #334155; }

        .grid-view tr:hover { background-color: #f8fafc; }

        .empty-grid-msg { padding: 35px 10px; color: var(--text-muted); font-style: italic; text-align: center; display: block; }

    </style>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script type="text/javascript">

        function triggerAlert(type, title, message) {

            Swal.fire({ icon: type, title: title, text: message, confirmButtonColor: '#1e293b' });

        }

    </script>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="analytics-workspace-wrapper">

        <!-- Smart Strategic KPI Cards Grid -->

        <div class="metrics-grid">

            <div class="metric-card revenue">

                <div class="metric-info">

                    <div class="metric-label">Total Saved Revenue Entries</div>

                    <div class="metric-value"><asp:Label ID="lblTotalRevenue" runat="server" Text="₹0.00"></asp:Label></div>

                </div>

                <div class="metric-icon"><i class="fa-solid fa-money-bill-trend-up"></i></div>

            </div>

            <div class="metric-card consultation">

                <div class="metric-info">

                    <div class="metric-label">Financial Summaries</div>

                    <div class="metric-value"><asp:Label ID="lblFinancialCount" runat="server" Text="0"></asp:Label></div>

                </div>

                <div class="metric-icon"><i class="fa-solid fa-coins"></i></div>

            </div>

            <div class="metric-card pharmacy">

                <div class="metric-info">

                    <div class="metric-label">Clinical Reports</div>

                    <div class="metric-value"><asp:Label ID="lblClinicalCount" runat="server" Text="0"></asp:Label></div>

                </div>

                <div class="metric-icon"><i class="fa-solid fa-notes-medical"></i></div>

            </div>

            <div class="metric-card lab">

                <div class="metric-info">

                    <div class="metric-label">Inventory Overviews</div>

                    <div class="metric-value"><asp:Label ID="lblInventoryCount" runat="server" Text="0"></asp:Label></div>

                </div>

                <div class="metric-icon"><i class="fa-solid fa-boxes-stacked"></i></div>

            </div>

        </div>



        <div class="analytics-layout">

            <!-- Data Entry Panel Panel -->

            <div class="table-card" style="border-top-color: var(--success-green);">

                <h3><span><i class="fa-solid fa-folder-plus" style="color:var(--success-green);"></i> Log New Intelligence Report Summary</span></h3>

                <div class="filter-row" style="background: #f8fafc;">

                    <div class="form-group">

                        <label>Report Dynamic Name</label>

                        <asp:TextBox ID="txtReportName" runat="server" CssClass="form-control" Placeholder="e.g., July Monthly Revenue" required="required" />

                    </div>

                    <div class="form-group">

                        <label>Report Domain Classification</label>

                        <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-control">

                            <asp:ListItem Text="Financial" Value="Financial" />

                            <asp:ListItem Text="Clinical" Value="Clinical" />

                            <asp:ListItem Text="Inventory" Value="Inventory" />

                        </asp:DropDownList>

                    </div>

                    <div class="form-group">

                        <label>Total Aggregated Count</label>

                        <asp:TextBox ID="txtTotalCount" runat="server" CssClass="form-control" TextMode="Number" Placeholder="e.g., 145" required="required" />

                    </div>

                    <div class="form-group">

                        <label>Total Realized Revenue (₹)</label>

                        <asp:TextBox ID="txtTotalRevenue" runat="server" CssClass="form-control" Placeholder="e.g., 75000.00" required="required" />

                    </div>

                    <asp:Button ID="btnSaveReport" runat="server" Text="Save to Database" CssClass="btn-filter btn-success" OnClick="btnSaveReport_Click" />

                </div>

            </div>



            <!-- Ledger Records Grid -->

            <div class="table-card">

                <h3>

                    <span><i class="fa-solid fa-chart-column"></i> Real-time Analytics Database Ledger</span>

                </h3>



                <div class="filter-row">

                    <div class="form-group">

                        <label>Filter by Classification Type</label>

                        <asp:DropDownList ID="ddlTypeFilter" runat="server" CssClass="form-control">

                            <asp:ListItem Text="-- All Categories --" Value="ALL" />

                            <asp:ListItem Text="Financial Only" Value="Financial" />

                            <asp:ListItem Text="Clinical Only" Value="Clinical" />

                            <asp:ListItem Text="Inventory Only" Value="Inventory" />

                        </asp:DropDownList>

                    </div>

                    <asp:Button ID="btnApplyFilter" runat="server" Text="Filter Ledger Grid" CssClass="btn-filter" OnClick="btnApplyFilter_Click" />

                </div>



                <asp:GridView ID="gvAnalyticsGrid" runat="server" AutoGenerateColumns="False" CssClass="grid-view" GridLines="None">

                    <Columns>

                        <asp:BoundField DataField="ReportID" HeaderText="Report ID" />

                        <asp:BoundField DataField="ReportName" HeaderText="Report Identifier / Name" />

                        <asp:BoundField DataField="ReportType" HeaderText="Category Type" />

                        <asp:BoundField DataField="TotalCount" HeaderText="Aggregated Count" DataFormatString="{0:N0}" />

                        <asp:BoundField DataField="TotalRevenue" HeaderText="Total Realized Revenue" DataFormatString="₹{0:N2}" ItemStyle-Font-Bold="true" />

                        <asp:BoundField DataField="GeneratedDate" HeaderText="Insertion Timestamp" DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" />

                    </Columns>

                    <EmptyDataTemplate>

                        <span class="empty-grid-msg">

                            <i class="fa-solid fa-filter-circle-xmark" style="font-size: 26px; margin-bottom: 10px; color: #cbd5e1; display:block;"></i>

                            AnalyticsReports table is currently empty or no entries found matching selection criteria.

                        </span>

                    </EmptyDataTemplate>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>