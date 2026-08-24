using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class IpdAdmission : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
                LoadAvailableBeds();
                BindAdmissionGrid();
            }
        }

        private void LoadAvailableBeds()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT BedID, BedNumber + ' [' + WardName + ' - ₹' + CAST(CAST(DailyCharge AS INT) AS VARCHAR) + '/Day]' AS Details FROM Beds WHERE IsOccupied = 0 ORDER BY WardName, BedNumber ASC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        ddlBeds.Items.Clear();
                        ddlBeds.Items.Add(new ListItem("-- Select Available Bed --", "0"));

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                ddlBeds.Items.Add(new ListItem(reader["Details"].ToString(), reader["BedID"].ToString()));
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                LogConsoleError("Bed Loader Fault: " + ex.Message);
            }
        }

        private void BindAdmissionGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT AdmissionID, PatientUHID, BedID, AdmissionDate, AdmissionStatus, PrimaryDiagnosis FROM IpdAdmissions ORDER BY AdmissionID DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvAdmissions.DataSource = dt;
                            gvAdmissions.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                LogConsoleError("Grid Census Failure: " + ex.Message);
            }
        }

        protected void lnkSearch_Click(object sender, EventArgs e)
        {
            string searchParam = txtSearchPatient.Text.Trim();
            if (string.IsNullOrEmpty(searchParam))
            {
                ShowAlert("warning", "Empty Parameters", "Please enter a valid UHID or Mobile Number.");
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT UHID, FullName, Age, Gender FROM Patients WHERE CAST(UHID AS VARCHAR) = @Search OR MobileNumber = @Search";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Search", searchParam);
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                hfUHID.Value = reader["UHID"].ToString();
                                lblMetaName.Text = reader["FullName"].ToString();
                                lblMetaDetails.Text = reader["Age"].ToString() + " Years / " + reader["Gender"].ToString();
                                divPatientMeta.Attributes["class"] = "status-box active";
                            }
                            else
                            {
                                ResetMetadataContext();
                                ShowAlert("error", "No Identity Record", "No patient profile found.");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("error", "Search Query Fault", ex.Message);
            }
        }

        protected void btnAdmit_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfUHID.Value) || ddlBeds.SelectedIndex <= 0)
            {
                ShowAlert("warning", "Integrity Violation", "Please search/select patient profile and allocate an available bed.");
                return;
            }

            string patientUhid = hfUHID.Value;
            int bedId = Convert.ToInt32(ddlBeds.SelectedValue);
            string admissionStatus = ddlStatus.SelectedValue;
            string primaryDiagnosis = txtReason.Text.Trim();

            DateTime admissionDate;
            if (!DateTime.TryParse(txtDate.Text, out admissionDate))
            {
                admissionDate = DateTime.Now;
            }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();

                try
                {
                    string insertQuery = @"INSERT INTO IpdAdmissions (PatientUHID, BedID, AdmissionDate, AdmissionStatus, PrimaryDiagnosis) 
                                           VALUES (@PatientUHID, @BedID, @AdmissionDate, @AdmissionStatus, @PrimaryDiagnosis)";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, conn, transaction))
                    {
                        cmd.Parameters.AddWithValue("@PatientUHID", patientUhid);
                        cmd.Parameters.AddWithValue("@BedID", bedId);
                        cmd.Parameters.AddWithValue("@AdmissionDate", admissionDate);
                        cmd.Parameters.AddWithValue("@AdmissionStatus", admissionStatus);
                        cmd.Parameters.AddWithValue("@PrimaryDiagnosis", string.IsNullOrEmpty(primaryDiagnosis) ? (object)DBNull.Value : primaryDiagnosis);

                        cmd.ExecuteNonQuery();
                    }

                    string updateBedQuery = "UPDATE Beds SET IsOccupied = 1 WHERE BedID = @BedID";
                    using (SqlCommand cmdBed = new SqlCommand(updateBedQuery, conn, transaction))
                    {
                        cmdBed.Parameters.AddWithValue("@BedID", bedId);
                        cmdBed.ExecuteNonQuery();
                    }

                    transaction.Commit();

                    ShowAlert("success", "Record Saved", "IPD Admission execution completed and bed securely allocated.");
                    ClearForm();
                    LoadAvailableBeds();
                    BindAdmissionGrid();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    ShowAlert("error", "Transaction Failure", ex.Message);
                }
            }
        }

        private void ClearForm()
        {
            txtSearchPatient.Text = "";
            txtReason.Text = "";
            txtDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
            ddlBeds.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            ResetMetadataContext();
        }

        private void ResetMetadataContext()
        {
            divPatientMeta.Attributes["class"] = "status-box";
            hfUHID.Value = "";
            lblMetaName.Text = "-";
            lblMetaDetails.Text = "-";
        }

        private string CleanJsString(string input)
        {
            if (string.IsNullOrEmpty(input)) return "";
            return input.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
        }

        private void ShowAlert(string type, string title, string message)
        {
            string script = $"triggerAlert('{type}', '{CleanJsString(title)}', '{CleanJsString(message)}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetAlert", script, true);
        }

        private void LogConsoleError(string message)
        {
            string script = $"console.log('IPD Diagnostics: {CleanJsString(message)}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "consoleLog", script, true);
        }
    }
}