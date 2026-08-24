using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement.User_Portal
{
    public partial class AppointmentBooking : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var adminHeader = Master.FindControl("adminHeader") ?? Master.FindControl("navBar") ?? Master.FindControl("HeaderContainer");
                if (adminHeader != null)
                {
                    adminHeader.Visible = false;
                }

                if (Session["UserID"] == null)
                {
                    Response.Redirect("../UI_Public/Login.aspx");
                    return;
                }

                txtCreatedByUser.Text = Session["UserID"].ToString();
                txtCreatedByUser.ReadOnly = true;

                string currentUHID = string.Empty;
                if (!string.IsNullOrEmpty(Request.QueryString["UHID"]))
                {
                    txtPatientUHID.Text = Request.QueryString["UHID"];
                    txtPatientUHID.ReadOnly = true;
                    currentUHID = Request.QueryString["UHID"].Trim();
                }
                else if (Session["UHID"] != null)
                {
                    currentUHID = Session["UHID"].ToString().Trim();
                }

                SetupHeaderLinks(currentUHID);
            }
        }

        private void SetupHeaderLinks(string uhid)
        {
            string dashboardUrl = $"~/MyProject/User_Portal/PatientDashboard.aspx?UHID={uhid}";
            string prescriptionUrl = $"~/MyProject/User_Portal/MyPrescriptions.aspx?UHID={uhid}";
            string reportsUrl = $"~/MyProject/User_Portal/DownloadReports.aspx?UHID={uhid}";
            string billsUrl = $"~/MyProject/User_Portal/MyBills.aspx?UHID={uhid}";

            lnkHeaderDashboard.NavigateUrl = ResolveUrl(dashboardUrl);
            lnkHeaderHome.NavigateUrl = ResolveUrl(dashboardUrl);
            lnkHeaderPrescriptions.NavigateUrl = ResolveUrl(prescriptionUrl);
            lnkHeaderReports.NavigateUrl = ResolveUrl(reportsUrl);
            lnkHeaderBills.NavigateUrl = ResolveUrl(billsUrl);

            if (Session["Username"] != null)
            {
                lblPatientUser.Text = Session["Username"].ToString();
            }
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            lblMessage.CssClass = "msg-box";
            lblMessage.Text = "";

            if (string.IsNullOrEmpty(txtPatientUHID.Text) ||
                string.IsNullOrEmpty(ddlDepartment.SelectedValue) ||
                string.IsNullOrEmpty(txtDoctorName.Text) ||
                string.IsNullOrEmpty(txtApptDate.Text) ||
                string.IsNullOrEmpty(txtFee.Text))
            {
                ShowFeedbackMessage("Please fill in all the required fields (*).", false);
                return;
            }

            using (SqlConnection dbConnection = new SqlConnection(connString))
            {
                try
                {
                    dbConnection.Open();

                    // 🛠️ सुरक्षा जाँच 1: क्या यह Patient UHID सचमुच 'Patients' टेबल में रजिस्टर्ड है?
                    int inputUHID = Convert.ToInt32(txtPatientUHID.Text.Trim());
                    string checkPatientQuery = "SELECT COUNT(1) FROM Patients WHERE UHID = @UHID";
                    using (SqlCommand checkPatCmd = new SqlCommand(checkPatientQuery, dbConnection))
                    {
                        checkPatCmd.Parameters.AddWithValue("@UHID", inputUHID);
                        int patientExists = (int)checkPatCmd.ExecuteScalar();
                        if (patientExists == 0)
                        {
                            // अगर पेशेंट रजिस्टर्ड नहीं है, तो यहीं रोक दो और यूजर को साफ़ मैसेज दिखाओ
                            ShowFeedbackMessage($"Patient UHID <b>{inputUHID}</b> मास्टर डेटाबेस में रजिस्टर्ड नहीं है। कृपया सही UHID दर्ज करें।", false);
                            return;
                        }
                    }

                    // 🛠️ सुरक्षा जाँच 2: क्या यह UserID 'Users' टेबल में मौजूद है?
                    object finalUserId = DBNull.Value;
                    if (int.TryParse(txtCreatedByUser.Text.Trim(), out int parsedUserId))
                    {
                        string checkUserQuery = "SELECT COUNT(1) FROM Users WHERE UserID = @UID";
                        using (SqlCommand checkCmd = new SqlCommand(checkUserQuery, dbConnection))
                        {
                            checkCmd.Parameters.AddWithValue("@UID", parsedUserId);
                            int userExists = (int)checkCmd.ExecuteScalar();
                            if (userExists > 0)
                            {
                                finalUserId = parsedUserId;
                            }
                        }
                    }

                    Random random = new Random();
                    int generatedToken = random.Next(1000, 9999);

                    string insertQuery = @"
                        INSERT INTO PatientAppointments (TokenNumber, PatientUHID, Department, DoctorName, AppointmentDate, AppointmentType, ConsultationFee, CreatedByPatient, Status) 
                        VALUES (@Token, @UHID, @Dept, @Doctor, @Date, @Type, @Fee, @CreatedBy, 'Pending')";

                    using (SqlCommand insertCommand = new SqlCommand(insertQuery, dbConnection))
                    {
                        insertCommand.Parameters.AddWithValue("@Token", generatedToken);
                        insertCommand.Parameters.AddWithValue("@UHID", inputUHID);
                        insertCommand.Parameters.AddWithValue("@Dept", ddlDepartment.SelectedValue);
                        insertCommand.Parameters.AddWithValue("@Doctor", txtDoctorName.Text.Trim());
                        insertCommand.Parameters.AddWithValue("@Date", Convert.ToDateTime(txtApptDate.Text));
                        insertCommand.Parameters.AddWithValue("@Type", ddlApptType.SelectedValue);
                        insertCommand.Parameters.AddWithValue("@Fee", Convert.ToDecimal(txtFee.Text.Trim()));
                        insertCommand.Parameters.AddWithValue("@CreatedBy", finalUserId);

                        int rowsAffected = insertCommand.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowFeedbackMessage($"Appointment Booked Successfully! Your Token Number is: <b>{generatedToken}</b>", true);
                            ClearFormFields();
                        }
                        else
                        {
                            ShowFeedbackMessage("Failed to allocate slot. Try again.", false);
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowFeedbackMessage($"Database Error: {ex.Message}", false);
                }
            }
        }

        private void ShowFeedbackMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            if (isSuccess)
            {
                lblMessage.CssClass = "msg-box msg-box-active msg-success";
            }
            else
            {
                lblMessage.CssClass = "msg-box msg-box-active msg-error";
            }
        }

        private void ClearFormFields()
        {
            if (!txtPatientUHID.ReadOnly)
            {
                txtPatientUHID.Text = "";
            }
            ddlDepartment.SelectedIndex = 0;
            txtDoctorName.Text = "";
            txtApptDate.Text = "";
            ddlApptType.SelectedIndex = 0;
            txtFee.Text = "";
        }
    }
}