using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class PatientRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🛠️ सुरक्षा और सेशन का सारा काम अब 'Site.Master' का 'EvaluateActiveSessionContext()' बैकग्राउंड में ऑटोमैटिक संभाल रहा है।
            if (!IsPostBack)
            {
                // यहाँ पेज लोड का शुरुआती फ्रेश स्टेट रहेगा।
            }
        }

        protected void btnRegisterPatient_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string mobileNumber = txtMobileNumber.Text.Trim();
            string ageStr = txtAge.Text.Trim();
            string gender = ddlGender.SelectedValue;
            string bloodGroup = ddlBloodGroup.SelectedValue;
            string emailID = txtEmailID.Text.Trim();
            string address = txtPatientAddress.Text.Trim();

            // 1. कोर फ़ील्ड्स वैलिडेशन पाइपलाइन
            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(mobileNumber) ||
                string.IsNullOrEmpty(ageStr) || string.IsNullOrEmpty(gender))
            {
                InjectSweetAlert("error", "Intake Fault", "Crucial fields are missing. Please enter Name, Mobile, Age and Gender.");
                return;
            }

            string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
                ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString;

            // 2. आपके डेटाबेस के हिसाब से कस्टमाइज्ड टी-एसक्यूएल क्वेरी
            string query = @"INSERT INTO Patients (FullName, Age, Gender, BloodGroup, MobileNumber, EmailID, PatientAddress) 
                             VALUES (@FullName, @Age, @Gender, @BloodGroup, @MobileNumber, @EmailID, @PatientAddress);
                             
                             -- डैशबोर्ड स्टैट्स को रीयल-टाइम अपडेट करने का लॉजिक
                             UPDATE DashboardStats 
                             SET TotalPatients = (SELECT COUNT(*) FROM Patients),
                                 LastUpdated = GETDATE()
                             WHERE StatID = (SELECT TOP 1 StatID FROM DashboardStats ORDER BY StatID DESC);";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName);
                    cmd.Parameters.AddWithValue("@Age", Convert.ToInt32(ageStr));
                    cmd.Parameters.AddWithValue("@Gender", gender);
                    cmd.Parameters.AddWithValue("@BloodGroup", string.IsNullOrEmpty(bloodGroup) ? (object)DBNull.Value : bloodGroup);
                    cmd.Parameters.AddWithValue("@MobileNumber", mobileNumber);
                    cmd.Parameters.AddWithValue("@EmailID", string.IsNullOrEmpty(emailID) ? (object)DBNull.Value : emailID);
                    cmd.Parameters.AddWithValue("@PatientAddress", string.IsNullOrEmpty(address) ? (object)DBNull.Value : address);

                    try
                    {
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // नया सिस्टम जनरेटेड UHID पता लगाने के लिए सुरक्षित क्वेरी
                            string idQuery = "SELECT TOP 1 UHID FROM Patients WHERE MobileNumber = @MobileNumber ORDER BY UHID DESC";
                            int newUHID = 1001;

                            using (SqlCommand idCmd = new SqlCommand(idQuery, conn))
                            {
                                idCmd.Parameters.AddWithValue("@MobileNumber", mobileNumber);
                                object res = idCmd.ExecuteScalar();
                                if (res != null) { newUHID = Convert.ToInt32(res); }
                            }

                            // सफलता का पॉपअप ट्रिगर
                            InjectSweetAlert("success", "Profile Registered", $"Patient onboarding successful! Generated System UHID: {newUHID}");
                            ClearFormFields();
                        }
                    }
                    catch (SqlException ex)
                    {
                        if (ex.Number == 2627) // डुप्लिकेट मोबाइल नंबर रिस्ट्रिक्शन (Unique Key Constraint)
                        {
                            InjectSweetAlert("warning", "Duplicate Constraint", "This mobile number is already mapped to another active patient file.");
                        }
                        else
                        {
                            InjectSweetAlert("error", "SQL Execution Fault", ex.Message.Replace("'", "\\'").Replace("\r\n", " "));
                        }
                    }
                    catch (Exception ex)
                    {
                        InjectSweetAlert("error", "Application Pipeline Failure", ex.Message.Replace("'", "\\'").Replace("\r\n", " "));
                    }
                }
            }
        }

        private void ClearFormFields()
        {
            txtFullName.Text = string.Empty;
            txtMobileNumber.Text = string.Empty;
            txtAge.Text = string.Empty;
            ddlGender.SelectedIndex = 0;
            ddlBloodGroup.SelectedIndex = 0;
            txtEmailID.Text = string.Empty;
            txtPatientAddress.Text = string.Empty;
        }

        private void InjectSweetAlert(string type, string title, string message)
        {
            string script = $"window.triggerAlert('{type}', '{title}', '{message}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "PopupAlertEngine", script, true);
        }
    }
}