using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class LaboratoryDesk : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtTestDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
                LoadDoctorsDropdown();
                BindLabGrid();
            }
        }

        private void LoadDoctorsDropdown()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT DoctorID, 'Dr. ' + DoctorName + ' (' + Specialization + ')' AS DocDetails FROM Doctors WHERE IsActive = 1 ORDER BY DoctorName ASC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        ddlDoctors.Items.Clear();
                        ddlDoctors.Items.Add(new ListItem("-- Select Prescribing Doctor --", "0"));

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                ddlDoctors.Items.Add(new ListItem(reader["DocDetails"].ToString(), reader["DoctorID"].ToString()));
                            }
                        }
                    }
                }
            }
            catch (Exception)
            {
                ddlDoctors.Items.Clear();
                ddlDoctors.Items.Add(new ListItem("-- Select Prescribing Doctor --", "0"));
                ddlDoctors.Items.Add(new ListItem("Dr. Internal Duty Consultant", "1"));
                ddlDoctors.Items.Add(new ListItem("Dr. External On-Call Specialist", "2"));
            }
        }

        protected void lnkSearch_Click(object sender, EventArgs e)
        {
            string searchParam = txtSearch.Text.Trim();
            if (string.IsNullOrEmpty(searchParam))
            {
                ShowAlert("warning", "Missing Context", "Please specify a profile identifier.");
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
                                hfPatientUHID.Value = reader["UHID"].ToString();
                                lblPatientName.Text = reader["FullName"].ToString();
                                lblPatientInfo.Text = reader["Age"].ToString() + " Years / " + reader["Gender"].ToString();
                                divPatientMeta.Attributes["class"] = "status-box-feedback active-display";
                            }
                            else
                            {
                                ResetPatientContext();
                                ShowAlert("error", "Profile Not Located", "No patient entry matched your search query.");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("error", "Query Execution Fault", ex.Message);
            }
        }

        protected void btnSubmitRequest_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hfPatientUHID.Value) || ddlDoctors.SelectedIndex <= 0)
            {
                ShowAlert("warning", "Validation Error", "Please verify patient profile and assign a prescribing doctor.");
                return;
            }

            if (string.IsNullOrEmpty(txtTestName.Text.Trim()))
            {
                ShowAlert("warning", "Validation Error", "Please specify the investigation test name.");
                return;
            }

            decimal cost = 0;
            if (!decimal.TryParse(txtTestCost.Text.Trim(), out cost) || cost < 0)
            {
                ShowAlert("warning", "Pricing Error", "Please provide a valid financial test cost.");
                return;
            }

            DateTime testDate;
            if (!DateTime.TryParse(txtTestDate.Text, out testDate))
            {
                testDate = DateTime.Now;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string insertQuery = @"INSERT INTO LaboratoryDesk (PatientUHID, TestName, RequestedByDoctorID, TestDate, TestCost, TestResultSummary, TestStatus) 
                                           VALUES (@PatientUHID, @TestName, @RequestedByDoctorID, @TestDate, @TestCost, @TestResultSummary, @TestStatus)";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@PatientUHID", hfPatientUHID.Value);
                        cmd.Parameters.AddWithValue("@TestName", txtTestName.Text.Trim());
                        cmd.Parameters.AddWithValue("@RequestedByDoctorID", Convert.ToInt32(ddlDoctors.SelectedValue));
                        cmd.Parameters.AddWithValue("@TestDate", testDate);
                        cmd.Parameters.AddWithValue("@TestCost", cost);
                        cmd.Parameters.AddWithValue("@TestResultSummary", string.IsNullOrEmpty(txtSummary.Text.Trim()) ? (object)DBNull.Value : txtSummary.Text.Trim());
                        cmd.Parameters.AddWithValue("@TestStatus", ddlTestStatus.SelectedValue);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowAlert("success", "Lab Order Logged", "Laboratory investigation request safely recorded.");
                ClearFormFields();
                BindLabGrid();
            }
            catch (Exception ex)
            {
                ShowAlert("error", "Database Operations Error", ex.Message);
            }
        }

        private void BindLabGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT TOP 20 TestRequestID, PatientUHID, TestName, TestCost, TestDate, TestStatus FROM LaboratoryDesk ORDER BY TestRequestID DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvLabOrders.DataSource = dt;
                            gvLabOrders.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>console.log('Lab Grid Error: " + ex.Message.Replace("'", "\\'") + "');</script>");
            }
        }

        private void ClearFormFields()
        {
            txtSearch.Text = "";
            txtTestName.Text = "";
            txtTestCost.Text = "";
            txtSummary.Text = "";
            ddlTestStatus.SelectedIndex = 0;
            ddlDoctors.SelectedIndex = 0;
            txtTestDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
            ResetPatientContext();
        }

        private void ResetPatientContext()
        {
            hfPatientUHID.Value = "";
            lblPatientName.Text = "-";
            lblPatientInfo.Text = "-";
            divPatientMeta.Attributes["class"] = "status-box-feedback";
        }

        private void ShowAlert(string type, string title, string message)
        {
            string cleanTitle = title.Replace("'", "\\'");
            string cleanMsg = message.Replace("'", "\\'").Replace("\r\n", " ");
            string script = $"window.triggerAlert('{type}', '{cleanTitle}', '{cleanMsg}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetAlert", script, true);
        }
    }
}