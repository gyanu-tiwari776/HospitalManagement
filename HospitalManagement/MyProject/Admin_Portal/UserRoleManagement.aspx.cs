using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class UserRoleManagement : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                RefreshControlCenter();
            }
        }

        private void RefreshControlCenter()
        {
            BindSmartMetrics();
            BindRoleGrid();
        }

        private void BindSmartMetrics()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT COUNT(*) FROM UserRoleManagement;";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        lblTotalRoles.Text = cmd.ExecuteScalar()?.ToString() ?? "0";
                    }
                }
            }
            catch (Exception ex)
            {
                LogConsoleError(ex.Message);
            }
        }

        private void BindRoleGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT RoleID, UserRole, AccessibleModules, IsActive FROM UserRoleManagement ORDER BY RoleID DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvUserRoles.DataSource = dt;
                            gvUserRoles.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                LogConsoleError(ex.Message);
            }
        }

        protected void btnSaveRole_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtUserRole.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "triggerAlert('warning', 'Validation Error', 'Role Name cannot be empty!');", true);
                return;
            }

            StringBuilder modulesBuilder = new StringBuilder();
            foreach (ListItem item in cblModules.Items)
            {
                if (item.Selected)
                {
                    if (modulesBuilder.Length > 0) modulesBuilder.Append(",");
                    modulesBuilder.Append(item.Value);
                }
            }

            string userRole = txtUserRole.Text.Trim();
            string accessibleModules = modulesBuilder.ToString();
            bool isActive = chkIsActive.Checked;
            string updatedBy = Session["Username"] != null ? Session["Username"].ToString() : "SystemAdmin";

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string checkQuery = "SELECT COUNT(*) FROM UserRoleManagement WHERE UserRole = @UserRole";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@UserRole", userRole);
                        conn.Open();
                        int exists = (int)checkCmd.ExecuteScalar();
                        conn.Close();

                        if (exists > 0)
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "triggerAlert('error', 'Conflict', 'This Role already exists in the system registry!');", true);
                            return;
                        }
                    }

                    string insertQuery = @"INSERT INTO UserRoleManagement (UserRole, AccessibleModules, IsActive, UpdatedBy, LastUpdated) 
                                           VALUES (@UserRole, @AccessibleModules, @IsActive, @UpdatedBy, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserRole", userRole);
                        cmd.Parameters.AddWithValue("@AccessibleModules", string.IsNullOrEmpty(accessibleModules) ? (object)DBNull.Value : accessibleModules);
                        cmd.Parameters.AddWithValue("@IsActive", isActive);
                        cmd.Parameters.AddWithValue("@UpdatedBy", updatedBy);

                        conn.Open();
                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "triggerAlert('success', 'Saved Successfully', 'New Role permissions matrix applied.');", true);
                            ClearForm();
                            RefreshControlCenter();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"triggerAlert('error', 'Database Error', '{CleanJsString(ex.Message)}');", true);
            }
        }

        protected void gvUserRoles_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRole")
            {
                int roleId = Convert.ToInt32(e.CommandArgument);
                try
                {
                    using (SqlConnection conn = new SqlConnection(connString))
                    {
                        string query = "DELETE FROM UserRoleManagement WHERE RoleID = @RoleID";
                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@RoleID", roleId);
                            conn.Open();
                            cmd.ExecuteNonQuery();

                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "triggerAlert('success', 'Dropped', 'Role rule deleted from database system.');", true);
                            RefreshControlCenter();
                        }
                    }
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"triggerAlert('error', 'Command Failed', '{CleanJsString(ex.Message)}');", true);
                }
            }
        }

        protected string FormatModules(string dbValue)
        {
            if (string.IsNullOrEmpty(dbValue)) return "<span style='color:gray; font-style:italic;'>No Modules Assigned</span>";

            string[] modules = dbValue.Split(',');
            StringBuilder sb = new StringBuilder();
            foreach (string mod in modules)
            {
                sb.Append($"<span class='module-chip'>{mod}</span>");
            }
            return sb.ToString();
        }

        private void ClearForm()
        {
            txtUserRole.Text = "";
            chkIsActive.Checked = true;
            foreach (ListItem item in cblModules.Items)
            {
                item.Selected = false;
            }
        }

        private string CleanJsString(string input)
        {
            return input.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
        }

        private void LogConsoleError(string message)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"console.log('Matrix Schema Diagnostics: {CleanJsString(message)}');", true);
        }
    }
}