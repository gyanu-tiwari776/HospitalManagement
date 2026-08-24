using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement.MyProject.UI_Public
{
    public partial class Contact : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
                                          ?? @"Data Source=.;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (pnlAlert != null)
                {
                    pnlAlert.Visible = false;
                }
            }
        }

        protected void btnSubmitQuery_Click(object sender, EventArgs e)
        {
            string insertQuery = @"INSERT INTO Contacts (FullName, EmailID, Subject, MessageText, SubmittedAt, IsReplied, AdminNotes) 
                                   VALUES (@FullName, @EmailID, @Subject, @MessageText, @SubmittedAt, @IsReplied, @AdminNotes)";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                {
                    string fullName = txtFullName != null ? txtFullName.Text.Trim() : string.Empty;
                    string emailID = txtEmailID != null ? txtEmailID.Text.Trim() : string.Empty;
                    string subject = txtSubject != null ? txtSubject.Text.Trim() : string.Empty;
                    string messageText = txtMessageText != null ? txtMessageText.Text.Trim() : string.Empty;

                    cmd.Parameters.Add("@FullName", SqlDbType.NVarChar, 100).Value = fullName;
                    cmd.Parameters.Add("@EmailID", SqlDbType.NVarChar, 100).Value = emailID;
                    cmd.Parameters.Add("@Subject", SqlDbType.NVarChar, 150).Value = subject;
                    cmd.Parameters.Add("@MessageText", SqlDbType.NVarChar, -1).Value = messageText;
                    cmd.Parameters.Add("@SubmittedAt", SqlDbType.DateTime).Value = DateTime.Now;
                    cmd.Parameters.Add("@IsReplied", SqlDbType.Bit).Value = 0;
                    cmd.Parameters.Add("@AdminNotes", SqlDbType.NVarChar, -1).Value = DBNull.Value;

                    try
                    {
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowAlert("Thank you! Your query has been successfully recorded. Our team will get back to you shortly.", true);
                            ClearFormFields();
                        }
                        else
                        {
                            ShowAlert("Something went wrong. Your query could not be sent. Please try again.", false);
                        }
                    }
                    catch (SqlException sqlEx)
                    {
                        System.Diagnostics.Debug.WriteLine("SQL Error: " + sqlEx.Message);
                        ShowAlert("Database SQL Error: " + sqlEx.Message + " (Error Code: " + sqlEx.Number + ")", false);
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("General Error: " + ex.Message);
                        ShowAlert("System Connection Error: " + ex.Message, false);
                    }
                }
            }
        }

        private void ShowAlert(string errorMessage, bool isSuccess)
        {
            if (pnlAlert != null && lblAlertMessage != null)
            {
                lblAlertMessage.Text = errorMessage;
                if (isSuccess)
                {
                    pnlAlert.CssClass = "alert alert-success alert-dismissible fade show bg-transparent border-success text-success mb-4";
                }
                else
                {
                    pnlAlert.CssClass = "alert alert-danger alert-dismissible fade show bg-transparent border-danger text-danger mb-4";
                }
                pnlAlert.Visible = true;
            }
        }

        private void ClearFormFields()
        {
            if (txtFullName != null) txtFullName.Text = string.Empty;
            if (txtEmailID != null) txtEmailID.Text = string.Empty;
            if (txtSubject != null) txtSubject.Text = string.Empty;
            if (txtMessageText != null) txtMessageText.Text = string.Empty;
        }
    }
}