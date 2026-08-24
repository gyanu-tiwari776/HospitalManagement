using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class AmbulanceFleet : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindFleetGrid();
            }
        }

        protected void btnSaveVehicle_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtVehicleNo.Text) || string.IsNullOrWhiteSpace(txtVehicleModel.Text) || string.IsNullOrWhiteSpace(txtDriverName.Text))
            {
                RenderAlert("warning", "Data Validation Fault", "Please populate all structural fields before asset dispatch.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string insertSql = @"INSERT INTO AmbulanceFleet (VehicleNumber, VehicleModel, DriverName, DriverPhone, VehicleStatus, LastUpdated) 
                                         VALUES (@VehicleNumber, @VehicleModel, @DriverName, @DriverPhone, @VehicleStatus, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@VehicleNumber", txtVehicleNo.Text.Trim().ToUpper());
                        cmd.Parameters.AddWithValue("@VehicleModel", txtVehicleModel.Text.Trim());
                        cmd.Parameters.AddWithValue("@DriverName", txtDriverName.Text.Trim());
                        cmd.Parameters.AddWithValue("@DriverPhone", txtDriverPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@VehicleStatus", ddlStatus.SelectedValue);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                RenderAlert("success", "Asset Boarded Successfully", "Ambulance unit integrated to the emergency engine radar system.");
                ClearFields();
                BindFleetGrid();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627)
                {
                    RenderAlert("error", "Duplicate Registry", "This plate number already exists inside the active vehicle register system.");
                }
                else
                {
                    RenderAlert("error", "Database Operations Error", ex.Message);
                }
            }
            catch (Exception ex)
            {
                RenderAlert("error", "Runtime Exception Error", ex.Message);
            }
        }

        private void BindFleetGrid()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string selectSql = "SELECT VehicleID, VehicleNumber, VehicleModel, DriverName, DriverPhone, VehicleStatus FROM AmbulanceFleet ORDER BY VehicleID DESC";
                    using (SqlCommand cmd = new SqlCommand(selectSql, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvAmbulanceFleet.DataSource = dt;
                            gvAmbulanceFleet.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>console.error('Fleet Log Processing Fault: " + ex.Message.Replace("'", "\\'") + "');</script>");
            }
        }

        protected string GetStatusBadgeClass(object statusObj)
        {
            if (statusObj == null) return "badge-available";

            string status = statusObj.ToString().ToLower().Trim();
            switch (status)
            {
                case "available": return "badge-available";
                case "on duty": return "badge-onduty";
                case "maintenance": return "badge-maintenance";
                default: return "badge-available";
            }
        }

        private void ClearFields()
        {
            txtVehicleNo.Text = string.Empty;
            txtVehicleModel.Text = string.Empty;
            txtDriverName.Text = string.Empty;
            txtDriverPhone.Text = string.Empty;
            ddlStatus.SelectedIndex = 0;
        }

        private void RenderAlert(string iconType, string headerTitle, string messageText)
        {
            string exactTitle = headerTitle.Replace("'", "\\'");
            string exactMessage = messageText.Replace("'", "\\'").Replace("\r\n", " ");
            string triggerScript = $"showNotification('{iconType}', '{exactTitle}', '{exactMessage}');";
            ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "FleetAlertSystem", triggerScript, true);
        }
    }
}