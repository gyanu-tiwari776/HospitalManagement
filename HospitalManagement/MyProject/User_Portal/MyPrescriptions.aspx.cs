using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement.User_Portal
{
    public partial class MyPrescriptions : System.Web.UI.Page
    {
        // Web.config ke connection string (HospitalDBConn) ka exact use
        private readonly string connStr = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Master page ke default/admin headers ko chupane ka logic
                var adminHeader = Master.FindControl("adminHeader") ?? Master.FindControl("navBar") ?? Master.FindControl("HeaderContainer");
                if (adminHeader != null)
                {
                    adminHeader.Visible = false;
                }

                // Session aur Security Check
                if (Session["UserID"] == null && Session["UHID"] == null && string.IsNullOrEmpty(Request.QueryString["UHID"]))
                {
                    Response.Redirect("../UI_Public/Login.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                string currentUHID = string.Empty;
                if (!string.IsNullOrEmpty(Request.QueryString["UHID"]))
                {
                    txtUHID.Text = Request.QueryString["UHID"].Trim();
                    txtUHID.ReadOnly = true;
                    currentUHID = Request.QueryString["UHID"].Trim();
                }
                else if (Session["UHID"] != null)
                {
                    currentUHID = Session["UHID"].ToString().Trim();
                    txtUHID.Text = currentUHID;
                }
                else if (Session["UserID"] != null)
                {
                    currentUHID = Session["UserID"].ToString().Trim();
                    txtUHID.Text = currentUHID;
                }

                SetupHeaderLinks(currentUHID);
                BindPrescriptions(currentUHID);
            }
        }

        // 🛠️ FIXED: lnkHeaderPrescriptions control error is completely removed from here
        private void SetupHeaderLinks(string uhid)
        {
            string dashboardUrl = $"~/MyProject/User_Portal/PatientDashboard.aspx?UHID={uhid}";
            string bookingUrl = $"~/MyProject/User_Portal/AppointmentBooking.aspx?UHID={uhid}";
            string reportsUrl = $"~/MyProject/User_Portal/DownloadReports.aspx?UHID={uhid}";
            string billsUrl = $"~/MyProject/User_Portal/MyBills.aspx?UHID={uhid}";

            if (lnkHeaderDashboard != null) lnkHeaderDashboard.NavigateUrl = ResolveUrl(dashboardUrl);
            if (lnkHeaderHome != null) lnkHeaderHome.NavigateUrl = ResolveUrl(dashboardUrl);
            if (lnkHeaderBook != null) lnkHeaderBook.NavigateUrl = ResolveUrl(bookingUrl);
            if (lnkHeaderReports != null) lnkHeaderReports.NavigateUrl = ResolveUrl(reportsUrl);
            if (lnkHeaderBills != null) lnkHeaderBills.NavigateUrl = ResolveUrl(billsUrl);

            if (Session["Username"] != null && lblPatientUser != null)
            {
                lblPatientUser.Text = Session["Username"].ToString();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtUHID.Text) || string.IsNullOrWhiteSpace(txtDoctor.Text) || string.IsNullOrWhiteSpace(txtMedicines.Text))
            {
                InjectAlert("warning", "Parameters Blank", "Please complete the Patient UHID, Doctor Name, and Medication details.");
                return;
            }

            try
            {
                using (SqlConnection dbConnection = new SqlConnection(connStr))
                {
                    dbConnection.Open();

                    // Patients table check validation
                    int inputUHID = int.Parse(txtUHID.Text.Trim());
                    string checkPatientQuery = "SELECT COUNT(1) FROM Patients WHERE UHID = @UHID";
                    using (SqlCommand checkPatCmd = new SqlCommand(checkPatientQuery, dbConnection))
                    {
                        checkPatCmd.Parameters.AddWithValue("@UHID", inputUHID);
                        int patientExists = (int)checkPatCmd.ExecuteScalar();
                        if (patientExists == 0)
                        {
                            InjectAlert("error", "Identity Unregistered", $"Patient UHID {inputUHID} master database mein registered nahi hai.");
                            return;
                        }
                    }

                    // Prescriptions table insert operation
                    string insertQuery = @"INSERT INTO Prescriptions (PatientUHID, DoctorName, Diagnosis, MedicinesText, FollowUpDate, DoctorNotes, PrescriptionDate) 
                                         VALUES (@PatientUHID, @DoctorName, @Diagnosis, @MedicinesText, @FollowUpDate, @DoctorNotes, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, dbConnection))
                    {
                        cmd.Parameters.Add("@PatientUHID", SqlDbType.Int).Value = inputUHID;
                        cmd.Parameters.Add("@DoctorName", SqlDbType.VarChar, 100).Value = txtDoctor.Text.Trim();
                        cmd.Parameters.Add("@Diagnosis", SqlDbType.VarChar, 255).Value = string.IsNullOrWhiteSpace(txtDiagnosis.Text) ? (object)DBNull.Value : txtDiagnosis.Text.Trim();
                        cmd.Parameters.Add("@MedicinesText", SqlDbType.VarChar, -1).Value = txtMedicines.Text.Trim();

                        if (DateTime.TryParse(txtFollowUp.Text.Trim(), out DateTime followUpDate))
                            cmd.Parameters.Add("@FollowUpDate", SqlDbType.Date).Value = followUpDate;
                        else
                            cmd.Parameters.Add("@FollowUpDate", SqlDbType.Date).Value = DBNull.Value;

                        cmd.Parameters.Add("@DoctorNotes", SqlDbType.VarChar, -1).Value = string.IsNullOrWhiteSpace(txtNotes.Text) ? (object)DBNull.Value : txtNotes.Text.Trim();

                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            InjectAlert("success", "Prescription Saved", "Prescription records cataloged inside central server ledger database.");

                            string tempUHID = txtUHID.Text.Trim();
                            ClearFormFields();
                            txtUHID.Text = tempUHID;
                            SetupHeaderLinks(tempUHID);
                            BindPrescriptions(tempUHID);
                        }
                        else
                        {
                            InjectAlert("error", "Execution Failed", "Failed to allocate transaction block parameters. Try again.");
                        }
                    }
                }
            }
            catch (SqlException ex) when (ex.Number == 547)
            {
                InjectAlert("error", "Relational Outbound Fault", "The specified Patient identity reference is unknown to our system master tables.");
            }
            catch (FormatException)
            {
                InjectAlert("error", "Data Parsing Error", "Patient identity tracks require purely numeric structural formats.");
            }
            catch (Exception ex)
            {
                InjectAlert("error", "Terminal Disruption", ex.Message.Replace("'", "\\'"));
            }
        }

        private void BindPrescriptions(string uhid)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT PrescriptionID, PatientUHID, DoctorName, Diagnosis, MedicinesText, FollowUpDate, DoctorNotes, PrescriptionDate FROM Prescriptions";

                if (!string.IsNullOrEmpty(uhid))
                {
                    query += " WHERE PatientUHID = @UHID";
                }
                query += " ORDER BY PrescriptionID DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (!string.IsNullOrEmpty(uhid) && int.TryParse(uhid, out int parsedUhid))
                    {
                        cmd.Parameters.Add("@UHID", SqlDbType.Int).Value = parsedUhid;
                    }

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        try
                        {
                            conn.Open();
                            sda.Fill(dt);

                            if (rptPrescriptions != null)
                            {
                                rptPrescriptions.DataSource = dt;
                                rptPrescriptions.DataBind();
                            }
                        }
                        catch (Exception ex)
                        {
                            System.Diagnostics.Debug.WriteLine("Repeater Exception: " + ex.Message);
                        }
                    }
                }
            }
        }

        private void InjectAlert(string type, string title, string message)
        {
            string cleanScript = $"window.showSweetAlert('{type}', '{title}', '{message.Replace("'", "\\'")}');";
            Page.ClientScript.RegisterStartupScript(this.GetType(), "SweetAlertScript", cleanScript, true);
        }

        private void ClearFormFields()
        {
            txtDoctor.Text = string.Empty;
            txtDiagnosis.Text = string.Empty;
            txtMedicines.Text = string.Empty;
            txtFollowUp.Text = string.Empty;
            txtNotes.Text = string.Empty;
        }
    }
}