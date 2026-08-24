using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class DischargeSummary : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // HTML5 datetime-local compatible format initialization
                txtDischargeDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
                BindActiveAdmissionsGrid();
            }
        }

        private void BindActiveAdmissionsGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = @"SELECT ipd.AdmissionID, ipd.PatientUHID, p.FullName, b.BedID, b.BedNumber + ' (' + b.WardName + ')' AS BedNumber, ipd.AdmissionDate 
                                     FROM IpdAdmissions ipd
                                     INNER JOIN Patients p ON ipd.PatientUHID = p.UHID
                                     INNER JOIN Beds b ON ipd.BedID = b.BedID
                                     WHERE ipd.AdmissionStatus = 'Admitted'
                                     ORDER BY ipd.AdmissionID DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvActiveAdmissions.DataSource = dt;
                            gvActiveAdmissions.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("error", "Grid Bind Error", "Database se active patients fetch nahi ho paaye: " + ex.Message);
            }
        }

        protected void gvActiveAdmissions_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow row = gvActiveAdmissions.SelectedRow;

                string admissionId = gvActiveAdmissions.DataKeys[row.RowIndex].Values["AdmissionID"].ToString();
                string bedId = gvActiveAdmissions.DataKeys[row.RowIndex].Values["BedID"].ToString();
                string patientName = gvActiveAdmissions.DataKeys[row.RowIndex].Values["FullName"].ToString();
                string uhid = gvActiveAdmissions.DataKeys[row.RowIndex].Values["PatientUHID"].ToString();

                hfAdmissionID.Value = admissionId;
                hfBedID.Value = bedId;

                lblMetaName.Text = patientName + " (UHID: " + uhid + ")";
                lblMetaBed.Text = Server.HtmlDecode(row.Cells[1].Text);

                divPatientMeta.Attributes["class"] = "status-box active";
            }
            catch (Exception ex)
            {
                ShowAlert("error", "Selection Error", "Patient select karne mein dikkat aayi: " + ex.Message);
            }
        }

        protected void btnProcessDischarge_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfAdmissionID.Value) || string.IsNullOrEmpty(hfBedID.Value))
            {
                ShowAlert("warning", "Patient Not Selected", "Kripya grid se pehle kisi active patient ko select karein.");
                return;
            }

            int admissionId = Convert.ToInt32(hfAdmissionID.Value);
            int bedId = Convert.ToInt32(hfBedID.Value);
            string condition = ddlCondition.SelectedValue;
            string summary = txtTreatmentSummary.Text.Trim();
            string advice = txtAdvice.Text.Trim();

            DateTime dischargeDate = DateTime.Now;
            string rawDate = txtDischargeDate.Text.Replace("T", " ");
            if (!DateTime.TryParse(rawDate, out dischargeDate))
            {
                dischargeDate = DateTime.Now;
            }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();

                try
                {
                    // 1. Insert Summary Data
                    string insertSummary = @"INSERT INTO DischargeSummaries 
                                            (AdmissionID, DischargeDate, ConditionAtDischarge, TreatmentSummary, AdviceOnDischarge) 
                                            VALUES 
                                             Black(@AdmissionID, @DischargeDate, @ConditionAtDischarge, @TreatmentSummary, @AdviceOnDischarge)";

                    using (SqlCommand cmdInsert = new SqlCommand(insertSummary, conn, transaction))
                    {
                        cmdInsert.Parameters.AddWithValue("@AdmissionID", admissionId);
                        cmdInsert.Parameters.AddWithValue("@DischargeDate", dischargeDate);
                        cmdInsert.Parameters.AddWithValue("@ConditionAtDischarge", condition);
                        cmdInsert.Parameters.AddWithValue("@TreatmentSummary", string.IsNullOrEmpty(summary) ? (object)DBNull.Value : summary);
                        cmdInsert.Parameters.AddWithValue("@AdviceOnDischarge", string.IsNullOrEmpty(advice) ? (object)DBNull.Value : advice);
                        cmdInsert.ExecuteNonQuery();
                    }

                    // 2. Change IPD Admission Status state to Discharged
                    string updateAdmission = "UPDATE IpdAdmissions SET AdmissionStatus = 'Discharged' WHERE AdmissionID = @AdmissionID";
                    using (SqlCommand cmdUpdate = new SqlCommand(updateAdmission, conn, transaction))
                    {
                        cmdUpdate.Parameters.AddWithValue("@AdmissionID", admissionId);
                        cmdUpdate.ExecuteNonQuery();
                    }

                    // 3. Beds optimization release (IsOccupied = 0 i.e. Vacant)
                    string releaseBed = "UPDATE Beds SET IsOccupied = 0 WHERE BedID = @BedID";
                    using (SqlCommand cmdBed = new SqlCommand(releaseBed, conn, transaction))
                    {
                        cmdBed.Parameters.AddWithValue("@BedID", bedId);
                        cmdBed.ExecuteNonQuery();
                    }

                    // 4. Update Dashboard metrics safely
                    try
                    {
                        string updateDashboard = "UPDATE DashboardStats SET BedOccupancy = CASE WHEN BedOccupancy > 0 THEN BedOccupancy - 1 ELSE 0 END, LastUpdated = GETDATE()";
                        using (SqlCommand cmdDash = new SqlCommand(updateDashboard, conn, transaction))
                        {
                            cmdDash.ExecuteNonQuery();
                        }
                    }
                    catch { /* Handled silently if metrics table relies on custom context views */ }

                    transaction.Commit();

                    ShowAlert("success", "Discharged successfully", "Patient summary report table mein register ho gayi hai aur bed free ho chuka hai!");
                    ClearForm();
                    BindActiveAdmissionsGrid();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    ShowAlert("error", "Database Transaction Failed", "Error logging operational pipeline: " + ex.Message);
                }
            }
        }

        private void ClearForm()
        {
            txtTreatmentSummary.Text = "";
            txtAdvice.Text = "";
            ddlCondition.SelectedIndex = 0;
            txtDischargeDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
            divPatientMeta.Attributes["class"] = "status-box";
            hfAdmissionID.Value = "";
            hfBedID.Value = "";
            lblMetaName.Text = "-";
            lblMetaBed.Text = "-";
        }

        private string CleanJsString(string input)
        {
            if (string.IsNullOrEmpty(input)) return "";
            return input.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
        }

        private void ShowAlert(string type, string title, string message)
        {
            string script = $"triggerAlert('{type}', '{CleanJsString(title)}', '{CleanJsString(message)}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "dischargeAlert", script, true);
        }
    }
}