using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class StaffHrControl : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // The template workspace context within Site.Master automatically manages employee authentication states.
            // Redundant non-existent local view component references have been completely excluded to guarantee stability.
            if (!IsPostBack)
            {
                // Setting Default Joining Date as Today
                txtJoiningDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                RenderStaffGrid();
            }
        }

        protected void btnSaveStaff_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFullName.Text) || string.IsNullOrWhiteSpace(txtSalary.Text))
            {
                TriggerAlert("warning", "Data Incomplete", "Please input full legal name and payroll configuration parameters.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    // Exact database schema: FullName, MobileNumber, Designation, Department, JoiningDate, Salary, IsActive
                    string insertSql = @"INSERT INTO StaffHrControl (FullName, MobileNumber, Designation, Department, JoiningDate, Salary, IsActive) 
                                         VALUES (@FullName, @MobileNumber, @Designation, @Department, @JoiningDate, @Salary, @IsActive)";

                    using (SqlCommand cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@MobileNumber", string.IsNullOrWhiteSpace(txtMobileNumber.Text) ? (object)DBNull.Value : txtMobileNumber.Text.Trim());
                        cmd.Parameters.AddWithValue("@Designation", string.IsNullOrWhiteSpace(txtDesignation.Text) ? (object)DBNull.Value : txtDesignation.Text.Trim());
                        cmd.Parameters.AddWithValue("@Department", ddlDepartment.SelectedValue);
                        cmd.Parameters.AddWithValue("@JoiningDate", Convert.ToDateTime(txtJoiningDate.Text));
                        cmd.Parameters.AddWithValue("@Salary", Convert.ToDecimal(txtSalary.Text.Trim()));
                        cmd.Parameters.AddWithValue("@IsActive", Convert.ToInt32(ddlIsActive.SelectedValue)); // Saved as INT (1 or 0)

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                TriggerAlert("success", "Staff Onboarded", "Personnel parameters mapped and recorded successfully.");
                WipeHRForm();
                RenderStaffGrid();
            }
            catch (Exception ex)
            {
                TriggerAlert("error", "Database Violation", ex.Message);
            }
        }

        private void RenderStaffGrid()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string selectSql = "SELECT EmployeeID, FullName, MobileNumber, Designation, Department, JoiningDate, Salary, IsActive FROM StaffHrControl ORDER BY EmployeeID DESC";
                    using (SqlCommand cmd = new SqlCommand(selectSql, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvStaffDirectory.DataSource = dt;
                            gvStaffDirectory.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>console.error('HR Directory Bind Exception: " + ex.Message.Replace("'", "\\'") + "');</script>");
            }
        }

        private void WipeHRForm()
        {
            txtFullName.Text = string.Empty;
            txtMobileNumber.Text = string.Empty;
            txtDesignation.Text = string.Empty;
            txtSalary.Text = string.Empty;
            txtJoiningDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            ddlDepartment.SelectedIndex = 0;
            ddlIsActive.SelectedIndex = 0;
        }

        private void TriggerAlert(string icon, string title, string message)
        {
            string cleanTitle = title.Replace("'", "\\'");
            string cleanMessage = message.Replace("'", "\\'").Replace("\r\n", " ");
            string compiledScript = $"window.triggerNotification('{icon}', '{cleanTitle}', '{cleanMessage}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "HRSystemAlertEngine", compiledScript, true);
        }
    }
}