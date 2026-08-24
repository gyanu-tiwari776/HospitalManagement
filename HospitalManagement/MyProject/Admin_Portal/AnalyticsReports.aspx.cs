using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class AnalyticsReports : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                RefreshPageData();
            }
        }

        private void RefreshPageData()
        {
            LoadExecutiveKPIs();
            BindAnalyticsReportsGrid("ALL");
        }

        private void LoadExecutiveKPIs()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"SELECT 
                                    ISNULL(SUM(TotalRevenue), 0) as OverallRevenue,
                                    COUNT(CASE WHEN ReportType = 'Financial' THEN 1 END) as FinancialCount,
                                    COUNT(CASE WHEN ReportType = 'Clinical' THEN 1 END) as ClinicalCount,
                                    COUNT(CASE WHEN ReportType = 'Inventory' THEN 1 END) as InventoryCount
                                 FROM AnalyticsReports";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    try
                    {
                        con.Open();
                        using (SqlDataReader rdr = cmd.ExecuteReader())
                        {
                            if (rdr.Read())
                            {
                                lblTotalRevenue.Text = "₹" + Convert.ToDecimal(rdr["OverallRevenue"]).ToString("N2");
                                lblFinancialCount.Text = rdr["FinancialCount"].ToString();
                                lblClinicalCount.Text = rdr["ClinicalCount"].ToString();
                                lblInventoryCount.Text = rdr["InventoryCount"].ToString();
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowSweetAlert("error", "KPI Computation Failure", ex.Message);
                    }
                }
            }
        }

        private void BindAnalyticsReportsGrid(string filterType)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "SELECT ReportID, ReportName, ReportType, TotalCount, TotalRevenue, GeneratedDate FROM AnalyticsReports ";

                if (filterType != "ALL")
                {
                    query += " WHERE ReportType = @FilterType ORDER BY ReportID DESC";
                }
                else
                {
                    query += " ORDER BY ReportID DESC";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (filterType != "ALL")
                    {
                        cmd.Parameters.AddWithValue("@FilterType", filterType);
                    }

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        try
                        {
                            sda.Fill(dt);
                            gvAnalyticsGrid.DataSource = dt;
                            gvAnalyticsGrid.DataBind();
                        }
                        catch (Exception ex)
                        {
                            ShowSweetAlert("error", "Ledger Data Fetch Error", ex.Message);
                        }
                    }
                }
            }
        }

        protected void btnSaveReport_Click(object sender, EventArgs e)
        {
            string name = txtReportName.Text.Trim();
            string type = ddlReportType.SelectedValue;
            int count = 0;
            decimal revenue = 0;

            if (string.IsNullOrEmpty(name))
            {
                ShowSweetAlert("warning", "Missing Fields", "Please enter a valid report name identifier.");
                return;
            }

            int.TryParse(txtTotalCount.Text, out count);
            decimal.TryParse(txtTotalRevenue.Text, out revenue);

            using (SqlConnection con = new SqlConnection(connString))
            {
                string insertQuery = @"INSERT INTO AnalyticsReports (ReportName, ReportType, TotalCount, TotalRevenue) 
                                       VALUES (@ReportName, @ReportType, @TotalCount, @TotalRevenue)";

                using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                {
                    cmd.Parameters.AddWithValue("@ReportName", name);
                    cmd.Parameters.AddWithValue("@ReportType", type);
                    cmd.Parameters.AddWithValue("@TotalCount", count);
                    cmd.Parameters.AddWithValue("@TotalRevenue", revenue);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();

                        ShowSweetAlert("success", "Report Saved Successfully", "Analytics entry has been stored into Database Matrix.");
                        ResetInputFields();
                        RefreshPageData();
                    }
                    catch (Exception ex)
                    {
                        ShowSweetAlert("error", "SQL Insertion Execution Halted", ex.Message);
                    }
                }
            }
        }

        protected void btnApplyFilter_Click(object sender, EventArgs e)
        {
            BindAnalyticsReportsGrid(ddlTypeFilter.SelectedValue);
        }

        private void ResetInputFields()
        {
            txtReportName.Text = "";
            txtTotalCount.Text = "";
            txtTotalRevenue.Text = "";
            ddlReportType.SelectedIndex = 0;
        }

        private void ShowSweetAlert(string type, string title, string message)
        {
            string cleanTitle = title.Replace("'", "\\'");
            string cleanMessage = message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
            string script = $"triggerAlert('{type}', '{cleanTitle}', '{cleanMessage}');";
            ScriptManager.RegisterStartupScript(this.Page, GetType(), "analyticsAlert", script, true);
        }
    }
}