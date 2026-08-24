using System;

using System.Configuration;

using System.Data;

using System.Data.SqlClient;

using System.Web.UI;



namespace HospitalManagement.MyProject.UI_Public

{

    public partial class Specialities : System.Web.UI.Page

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

                BindSpecialitiesGrid();

            }

        }



        private void BindSpecialitiesGrid()

        {

            string selectQuery = "SELECT SpecialityID, SpecialityName, IconClass, Description, IsActive FROM Specialities ORDER BY SpecialityID ASC";



            using (SqlConnection conn = new SqlConnection(connectionString))

            {

                using (SqlCommand cmd = new SqlCommand(selectQuery, conn))

                {

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))

                    {

                        DataTable dt = new DataTable();

                        try

                        {

                            sda.Fill(dt);

                            gvSpecialities.DataSource = dt;

                            gvSpecialities.DataBind();

                        }

                        catch (Exception ex)

                        {

                            ShowAlert("Error loading table data: " + ex.Message, false);

                        }

                    }

                }

            }

        }



        protected void btnSubmitSpeciality_Click(object sender, EventArgs e)

        {

            string insertQuery = @"INSERT INTO Specialities (SpecialityName, IconClass, Description, IsActive, CreatedAt) 

                                   VALUES (@SpecialityName, @IconClass, @Description, @IsActive, @CreatedAt)";



            using (SqlConnection conn = new SqlConnection(connectionString))

            {

                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))

                {

                    string specialityName = txtSpecialityName != null ? txtSpecialityName.Text.Trim() : string.Empty;

                    string iconClass = txtIconClass != null ? txtIconClass.Text.Trim() : string.Empty;

                    string description = txtDescription != null ? txtDescription.Text.Trim() : string.Empty;



                    if (!string.IsNullOrEmpty(iconClass) && !iconClass.Contains(" "))

                    {

                        if (iconClass.StartsWith("fa-"))

                        {

                            iconClass = "fa-solid " + iconClass;

                        }

                    }



                    cmd.Parameters.Add("@SpecialityName", SqlDbType.NVarChar, 100).Value = specialityName;

                    cmd.Parameters.Add("@IconClass", SqlDbType.NVarChar, 50).Value = iconClass;

                    cmd.Parameters.Add("@Description", SqlDbType.NVarChar, 500).Value = description;

                    cmd.Parameters.Add("@IsActive", SqlDbType.Bit).Value = 1;

                    cmd.Parameters.Add("@CreatedAt", SqlDbType.DateTime).Value = DateTime.Now;



                    try

                    {

                        conn.Open();

                        int rowsAffected = cmd.ExecuteNonQuery();



                        if (rowsAffected > 0)

                        {

                            ShowAlert("Success! The new speciality has been added to the database.", true);

                            ClearFormFields();

                            BindSpecialitiesGrid();

                        }

                        else

                        {

                            ShowAlert("Error: Speciality details could not be saved. Please try again.", false);

                        }

                    }

                    catch (SqlException sqlEx)

                    {

                        if (sqlEx.Number == 2627)

                        {

                            ShowAlert("Error: A speciality with this name already exists in your database!", false);

                        }

                        else

                        {

                            ShowAlert("Database SQL Error: " + sqlEx.Message + " (Error Code: " + sqlEx.Number + ")", false);

                        }

                    }

                    catch (Exception ex)

                    {

                        ShowAlert("System Connection Error: " + ex.Message, false);

                    }

                }

            }

        }



        private void ShowAlert(string message, bool isSuccess)

        {

            if (pnlAlert != null && lblAlertMessage != null)

            {

                lblAlertMessage.Text = message;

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

            if (txtSpecialityName != null) txtSpecialityName.Text = string.Empty;

            if (txtIconClass != null) txtIconClass.Text = string.Empty;

            if (txtDescription != null) txtDescription.Text = string.Empty;

        }

    }

}