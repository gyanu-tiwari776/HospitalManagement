using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace HospitalManagement.MyProject.UI_Public
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = ddlRole.SelectedValue;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password) || role == "0")
            {
                InjectSweetAlert("error", "Access Denied", "All structural credentials and role domains must be filled out.");
                return;
            }

            string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"].ConnectionString;

            string query = @"
                SELECT 
                    u.UserID, 
                    u.Username, 
                    u.UserRole, 
                    p.UHID 
                FROM StaffUsers u
                LEFT JOIN Patients p ON u.Username = p.FullName
                WHERE u.Username = @Username 
                  AND u.UserPassword = @Password 
                  AND u.UserRole = @UserRole";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.Add("@Username", SqlDbType.NVarChar, 50).Value = username;
                    cmd.Parameters.Add("@Password", SqlDbType.NVarChar, 50).Value = password;
                    cmd.Parameters.Add("@UserRole", SqlDbType.NVarChar, 50).Value = role;

                    try
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string activeUser = reader["Username"].ToString();
                                string activeRole = reader["UserRole"].ToString().Trim();

                                // आवश्यक सेशन्स सेट करना
                                Session["LoggedUser"] = activeUser;
                                Session["Username"] = activeUser;
                                Session["UserRole"] = activeRole;

                                string targetUrl = "";

                                // अगर लॉगिन 'Patient' का है
                                if (activeRole.Equals("Patient", StringComparison.OrdinalIgnoreCase))
                                {
                                    string patientUhid = "";
                                    if (reader["UHID"] != DBNull.Value && reader["UHID"] != null)
                                    {
                                        patientUhid = reader["UHID"].ToString();
                                        Session["UHID"] = patientUhid;
                                        Session["UserID"] = patientUhid;
                                    }
                                    else
                                    {
                                        // अगर UHID नहीं बना है, तो 0 और username सेट करें ताकि क्रैश न हो
                                        Session["UHID"] = "0";
                                        Session["UserID"] = activeUser;
                                    }

                                    targetUrl = VirtualPathUtility.ToAbsolute("~/MyProject/User_Portal/PatientDashboard.aspx?UHID=" + Session["UHID"]);
                                }
                                // बाकी सभी इंटरनल स्टाफ रोल्स के लिए
                                else
                                {
                                    Session["UserID"] = reader["UserID"].ToString();
                                    targetUrl = VirtualPathUtility.ToAbsolute("~/MyProject/Admin_Portal/Dashboard.aspx");
                                }

                                string script = $"window.triggerAlert('success', 'Authenticated!', 'Opening System Panel.'); " +
                                               $"setTimeout(function() {{ window.location.href = '{scriptEncoder(targetUrl)}'; }}, 2200);";

                                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "AuthSuccess", script, true);
                            }
                            else
                            {
                                InjectSweetAlert("error", "Failed Verification", "Invalid username, password, or role match configuration.");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        InjectSweetAlert("error", "Database Failure", ex.Message.Replace("'", "\\'"));
                    }
                }
            }
        }

        private void InjectSweetAlert(string type, string title, string message)
        {
            string cleanMessage = message.Replace("\r", "").Replace("\n", " ");
            string script = $"window.triggerAlert('{type}', '{title}', '{cleanMessage}');";
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "LoginPopupEngine", script, true);
        }

        private string scriptEncoder(string value)
        {
            return value.Replace("'", "\\'");
        }
    }
}