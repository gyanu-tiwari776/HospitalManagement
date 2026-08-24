using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class InsuranceClaimsPage : System.Web.UI.Page
    {
        // Connection string architecture selection
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // The master page container automatically intercepts session routing constraints
            if (!IsPostBack)
            {
                BindClaimsGrid();
            }
        }

        protected void btnSaveClaim_Click(object sender, EventArgs e)
        {
            // Validating inputs
            if (string.IsNullOrWhiteSpace(txtPatientUHID.Text) || string.IsNullOrWhiteSpace(txtProviderName.Text) || string.IsNullOrWhiteSpace(txtPolicyNumber.Text))
            {
                TriggerAlert("warning", "Validation Alert", "Please fill all required insurance data points.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    // Strict field parameters insertion matching your table structure
                    string insertSql = @"INSERT INTO InsuranceClaims 
                                        (PatientUHID, InsuranceProviderName, PolicyNumber, SumInsured, PreAuthStatus, ClaimAmountSubmitted, ClaimStatus, RecordCreatedDate) 
                                        VALUES 
                                        (@PatientUHID, @InsuranceProviderName, @PolicyNumber, @SumInsured, @PreAuthStatus, @ClaimAmountSubmitted, @ClaimStatus, CAST(GETDATE() AS DATE))";

                    using (SqlCommand cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@PatientUHID", txtPatientUHID.Text.Trim());
                        cmd.Parameters.AddWithValue("@InsuranceProviderName", txtProviderName.Text.Trim());
                        cmd.Parameters.AddWithValue("@PolicyNumber", txtPolicyNumber.Text.Trim());
                        cmd.Parameters.AddWithValue("@SumInsured", Convert.ToDecimal(txtSumInsured.Text.Trim()));
                        cmd.Parameters.AddWithValue("@PreAuthStatus", ddlPreAuthStatus.SelectedValue);
                        cmd.Parameters.AddWithValue("@ClaimAmountSubmitted", Convert.ToDecimal(txtClaimSubmitted.Text.Trim()));
                        cmd.Parameters.AddWithValue("@ClaimStatus", ddlClaimStatus.SelectedValue);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                TriggerAlert("success", "Claim Dispatched", "Insurance ledger data record committed successfully to the core system.");
                ClearFormFields();
                BindClaimsGrid(); // Refresh dataset in real-time grid log
            }
            catch (Exception ex)
            {
                TriggerAlert("error", "Database Execution Error", ex.Message);
            }
        }

        private void BindClaimsGrid()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string fetchSql = "SELECT ClaimID, PatientUHID, InsuranceProviderName, PolicyNumber, SumInsured, PreAuthStatus, ClaimAmountSubmitted, ClaimStatus, RecordCreatedDate FROM InsuranceClaims ORDER BY ClaimID DESC";
                    using (SqlCommand cmd = new SqlCommand(fetchSql, con))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            gvClaimsLog.DataSource = dt;
                            gvClaimsLog.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>console.error('Failed to load claims stream: " + ex.Message.Replace("'", "\\'") + "');</script>");
            }
        }

        private void ClearFormFields()
        {
            txtPatientUHID.Text = string.Empty;
            txtProviderName.Text = string.Empty;
            txtPolicyNumber.Text = string.Empty;
            txtSumInsured.Text = string.Empty;
            txtClaimSubmitted.Text = string.Empty;
            ddlPreAuthStatus.SelectedIndex = 0;
            ddlClaimStatus.SelectedIndex = 0;
        }

        private void TriggerAlert(string icon, string title, string message)
        {
            string cleanTitle = title.Replace("'", "\\'");
            string cleanMessage = message.Replace("'", "\\'").Replace("\r\n", " ");
            string script = $"window.triggerAlert('{icon}', '{cleanTitle}', '{cleanMessage}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "InsuranceEngineAlert", script, true);
        }
    }
}