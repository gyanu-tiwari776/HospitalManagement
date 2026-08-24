using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class OpdConsultation : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // यहाँ कोई lblUserSession का नामोनिशान नहीं होना चाहिए
            if (!IsPostBack)
            {
                PopulatePatients();
                PopulateDoctors();
                BindConsultationLog();
            }
        }

        private void PopulatePatients()
        {
            string query = "SELECT UHID, CAST(UHID AS VARCHAR) + ' - ' + FullName AS PatientInfo FROM Patients ORDER BY UHID DESC";
            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    ddlPatient.DataSource = cmd.ExecuteReader();
                    ddlPatient.DataTextField = "PatientInfo";
                    ddlPatient.DataValueField = "UHID";
                    ddlPatient.DataBind();
                }
            }
            ddlPatient.Items.Insert(0, new ListItem("-- Select Patient (UHID) --", ""));
        }

        private void PopulateDoctors()
        {
            string query = "SELECT DoctorID, 'Dr. ' + DoctorName + ' (' + Specialization + ')' AS DocInfo FROM Doctors WHERE IsActive = 1";
            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    ddlDoctor.DataSource = cmd.ExecuteReader();
                    ddlDoctor.DataTextField = "DocInfo";
                    ddlDoctor.DataValueField = "DoctorID";
                    ddlDoctor.DataBind();
                }
            }
            ddlDoctor.Items.Insert(0, new ListItem("-- Select Consultant --", ""));
        }

        protected void ddlDoctor_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlDoctor.SelectedValue))
            {
                lblDocFee.Text = "Fee: ₹0.00";
                return;
            }

            string query = "SELECT ConsultationFee FROM Doctors WHERE DoctorID = @DocID";
            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DocID", ddlDoctor.SelectedValue);
                    conn.Open();
                    object fee = cmd.ExecuteScalar();
                    if (fee != null)
                    {
                        lblDocFee.Text = $"Fee: ₹{Convert.ToDecimal(fee):N2}";
                    }
                }
            }
        }

        private void BindConsultationLog()
        {
            string query = @"SELECT C.ConsultationID, P.FullName AS PatientName, 'Dr. ' + D.DoctorName AS DoctorName, 
                            ISNULL(C.Vitals_BP, 'N/A') + ' | ' + CAST(ISNULL(C.Vitals_Pulse, 0) AS VARCHAR) + ' bpm | ' + CAST(ISNULL(C.Vitals_Temperature, 0) AS VARCHAR) + '°F' AS Vitals, 
                            C.Diagnosis 
                            FROM OpdConsultations C
                            JOIN Patients P ON C.PatientUHID = P.UHID
                            JOIN Doctors D ON C.DoctorID = D.DoctorID
                            ORDER BY C.ConsultationID DESC";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlDataAdapter da = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvConsultations.DataSource = dt;
                    gvConsultations.DataBind();
                }
            }
        }

        protected void btnSaveConsultation_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlPatient.SelectedValue) || string.IsNullOrEmpty(ddlDoctor.SelectedValue))
            {
                InjectSweetAlert("error", "Selection Required", "Please select both Patient and Doctor to log data.");
                return;
            }

            string queryConsultation = @"INSERT INTO OpdConsultations (PatientUHID, DoctorID, Vitals_BP, Vitals_Pulse, Vitals_Temperature, Symptoms, Diagnosis, PrescriptionMedicines, FollowUpDate) 
                                        VALUES (@UHID, @DocID, @BP, @Pulse, @Temp, @Symptoms, @Diagnosis, @Prescription, @FollowUp)";

            string queryAppointment = @"INSERT INTO Appointments (PatientUHID, DoctorID, AppointmentDate, TimeSlot, AppointmentType, AppointmentStatus, TokenNumber, CreatedOn) 
                                       VALUES (@UHID, @DocID, GETDATE(), '10:00 AM', 'OPD', 'Confirmed', 1, GETDATE())";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                conn.Open();
                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        using (SqlCommand cmd = new SqlCommand(queryConsultation, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@UHID", ddlPatient.SelectedValue);
                            cmd.Parameters.AddWithValue("@DocID", ddlDoctor.SelectedValue);
                            cmd.Parameters.AddWithValue("@BP", string.IsNullOrEmpty(txtBP.Text) ? (object)DBNull.Value : txtBP.Text.Trim());
                            cmd.Parameters.AddWithValue("@Pulse", string.IsNullOrEmpty(txtPulse.Text) ? (object)DBNull.Value : Convert.ToInt32(txtPulse.Text));
                            cmd.Parameters.AddWithValue("@Temp", string.IsNullOrEmpty(txtTemperature.Text) ? (object)DBNull.Value : Convert.ToDecimal(txtTemperature.Text));
                            cmd.Parameters.AddWithValue("@Symptoms", string.IsNullOrEmpty(txtSymptoms.Text) ? (object)DBNull.Value : txtSymptoms.Text.Trim());
                            cmd.Parameters.AddWithValue("@Diagnosis", string.IsNullOrEmpty(txtDiagnosis.Text) ? (object)DBNull.Value : txtDiagnosis.Text.Trim());
                            cmd.Parameters.AddWithValue("@Prescription", string.IsNullOrEmpty(txtPrescription.Text) ? (object)DBNull.Value : txtPrescription.Text.Trim());
                            cmd.Parameters.AddWithValue("@FollowUp", string.IsNullOrEmpty(txtFollowUpDate.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtFollowUpDate.Text));

                            cmd.ExecuteNonQuery();
                        }

                        using (SqlCommand cmdApp = new SqlCommand(queryAppointment, conn, transaction))
                        {
                            cmdApp.Parameters.AddWithValue("@UHID", ddlPatient.SelectedValue);
                            cmdApp.Parameters.AddWithValue("@DocID", ddlDoctor.SelectedValue);

                            cmdApp.ExecuteNonQuery();
                        }

                        transaction.Commit();

                        InjectSweetAlert("success", "Record Saved", "Clinical Consultation case logged & Dashboard updated successfully!");

                        txtBP.Text = txtPulse.Text = txtTemperature.Text = txtSymptoms.Text = txtDiagnosis.Text = txtPrescription.Text = txtFollowUpDate.Text = string.Empty;
                        ddlPatient.SelectedIndex = ddlDoctor.SelectedIndex = 0;
                        lblDocFee.Text = "Fee: ₹0.00";
                        BindConsultationLog();
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        InjectSweetAlert("error", "Execution Failed", ex.Message.Replace("'", "\\'"));
                    }
                }
            }
        }

        private void InjectSweetAlert(string type, string title, string message)
        {
            string script = $"window.triggerAlert('{type}', '{title}', '{message}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "PopupAlertEngine", script, true);
        }
    }
}