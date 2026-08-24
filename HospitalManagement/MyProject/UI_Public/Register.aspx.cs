using System;

using System.Configuration;

using System.Data;

using System.Data.SqlClient;

using System.Web.UI;



namespace HospitalManagement.MyProject.UI_Public

{

    public partial class Register : System.Web.UI.Page

    {

        protected void Page_Load(object sender, EventArgs e)

        {

        }



        protected void btnRegister_Click(object sender, EventArgs e)

        {

            string username = txtUsername.Text.Trim();

            string password = txtPassword.Text.Trim();

            string role = ddlRole.SelectedValue;



            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password) || role == "0")

            {

                InjectSweetAlert("error", "Validation Fault", "All operational parameters are strictly required to create an account.");

                return;

            }



            string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"].ConnectionString;

            string query = "INSERT INTO StaffUsers (Username, UserPassword, UserRole) VALUES (@Username, @UserPassword, @UserRole)";



            using (SqlConnection conn = new SqlConnection(connString))

            {

                using (SqlCommand cmd = new SqlCommand(query, conn))

                {

                    cmd.Parameters.AddWithValue("@Username", username);

                    cmd.Parameters.AddWithValue("@UserPassword", password);

                    cmd.Parameters.AddWithValue("@UserRole", role);



                    try

                    {

                        conn.Open();

                        int rowsAffected = cmd.ExecuteNonQuery();



                        if (rowsAffected > 0)

                        {

                            InjectSweetAlert("success", "Success!", $"Account created successfully for {username} as {role}.");



                            txtUsername.Text = string.Empty;

                            txtPassword.Text = string.Empty;

                            ddlRole.SelectedIndex = 0;

                        }

                    }

                    catch (SqlException ex)

                    {

                        if (ex.Number == 2627)

                        {

                            InjectSweetAlert("warning", "Duplicate User", "This username is already linked within our system registry data.");

                        }

                        else

                        {

                            InjectSweetAlert("error", "Database Exception", ex.Message.Replace("'", "\\'").Replace("\r\n", " "));

                        }

                    }

                    catch (Exception ex)

                    {

                        InjectSweetAlert("error", "System Processing Fault", ex.Message.Replace("'", "\\'").Replace("\r\n", " "));

                    }

                }

            }

        }



        private void InjectSweetAlert(string type, string title, string message)

        {

            string cleanMessage = message.Replace("\r", "").Replace("\n", " ");

            string script = $"window.triggerAlert('{type}', '{title}', '{cleanMessage}');";



            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "PopupAlertEngine", script, true);

        }

    }

}