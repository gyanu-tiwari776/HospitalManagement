using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class HospitalSettings : System.Web.UI.Page
    {
        // Admin Dashboard ke standard connection string pattern ke anusaar
        private readonly string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCurrentHospitalSettings();
            }
        }

        private void LoadCurrentHospitalSettings()
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // Ek hi single row control parameter configuration maintain karne ke liye SettingID = 1
                string query = "SELECT TOP 1 HospitalName, ContactNumber, EmailID, UpdatedAt FROM HospitalSettings WHERE SettingID = 1";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Form Inputs load karna
                                txtHospitalName.Text = reader["HospitalName"] != DBNull.Value ? reader["HospitalName"].ToString() : "";
                                txtContactNumber.Text = reader["ContactNumber"] != DBNull.Value ? reader["ContactNumber"].ToString() : "";
                                txtEmailID.Text = reader["EmailID"] != DBNull.Value ? reader["EmailID"].ToString() : "";

                                // Operational Active Live Previews load karna
                                lblPreviewName.Text = txtHospitalName.Text;
                                lblPreviewPhone.Text = txtContactNumber.Text;
                                lblPreviewEmail.Text = txtEmailID.Text;

                                // Stamp tracking time handle karna
                                if (reader["UpdatedAt"] != DBNull.Value)
                                {
                                    lblLastUpdated.Text = Convert.ToDateTime(reader["UpdatedAt"]).ToString("dd-MMM-yyyy hh:mm tt");
                                }
                                else
                                {
                                    lblLastUpdated.Text = "Never";
                                }
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("Load Settings Error: " + ex.Message);
                        InjectAlert("error", "Data Load Interrupted", ex.Message.Replace("'", "\\'"));
                    }
                }
            }
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            string hospitalName = txtHospitalName.Text.Trim();
            string contactNumber = txtContactNumber.Text.Trim();
            string emailID = txtEmailID.Text.Trim();

            if (string.IsNullOrEmpty(hospitalName) || string.IsNullOrEmpty(contactNumber) || string.IsNullOrEmpty(emailID))
            {
                InjectAlert("warning", "Parameters Blank", "All system configuration parameters are required.");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connString))
            {
                // Pehle check karte hain ki ID 1 majood hai ya nahi, taaki UPSERT pattern tight chale
                string checkQuery = "SELECT COUNT(1) FROM HospitalSettings WHERE SettingID = 1";
                string executeQuery = "";

                try
                {
                    conn.Open();
                    bool rowExists = false;

                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        rowExists = (int)checkCmd.ExecuteScalar() > 0;
                    }

                    if (rowExists)
                    {
                        // Row exist karti hai to UPDATE hoga
                        executeQuery = @"UPDATE HospitalSettings 
                                         SET HospitalName = @HospitalName, 
                                             ContactNumber = @ContactNumber, 
                                             EmailID = @EmailID, 
                                             UpdatedAt = GETDATE() 
                                         WHERE SettingID = 1";
                    }
                    else
                    {
                        // System first initialize case mein INSERT hoga
                        executeQuery = @"INSERT INTO HospitalSettings (SettingID, HospitalName, ContactNumber, EmailID, UpdatedAt) 
                                         VALUES (1, @HospitalName, @ContactNumber, @EmailID, GETDATE())";
                    }

                    using (SqlCommand cmd = new SqlCommand(executeQuery, conn))
                    {
                        cmd.Parameters.Add("@HospitalName", SqlDbType.VarChar, 150).Value = hospitalName;
                        cmd.Parameters.Add("@ContactNumber", SqlDbType.VarChar, 20).Value = contactNumber;
                        cmd.Parameters.Add("@EmailID", SqlDbType.VarChar, 100).Value = emailID;

                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            InjectAlert("success", "Configuration Saved", "Hospital master parameter controls updated successfully.");
                            LoadCurrentHospitalSettings(); // Refresh view matrix
                        }
                        else
                        {
                            InjectAlert("error", "Execution Failed", "Failed to update transaction block parameters.");
                        }
                    }
                }
                catch (Exception ex)
                {
                    InjectAlert("error", "Terminal Disruption", ex.Message.Replace("'", "\\'"));
                }
            }
        }

        private void InjectAlert(string type, string title, string message)
        {
            // Frontend script window.triggerAlert element ke anusaar synchronous script injection
            string cleanScript = $"window.triggerAlert('{type}', '{title}', '{message.Replace("'", "\\'")}');";
            Page.ClientScript.RegisterStartupScript(this.GetType(), "SettingsAlertScript", cleanScript, true);
        }
    }
}