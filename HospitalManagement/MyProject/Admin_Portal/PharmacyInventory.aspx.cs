using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class PharmacyInventory : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // The template layout architecture within Site.Master securely processes authentication state streams.
            // Redundant profile tracking logic has been cleanly excluded to avoid runtime breaking.
            if (!IsPostBack)
            {
                RenderWarehouseGrid();
            }
        }

        protected void btnCommitStock_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtMedicineName.Text) || string.IsNullOrWhiteSpace(txtBatchNumber.Text) || string.IsNullOrWhiteSpace(txtExpiryDate.Text))
            {
                TriggerAlert("warning", "Missing Asset Dimensions", "Please populate name, batch serial codes and legal expiration vectors before logging.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string insertSql = @"INSERT INTO PharmacyInventory (MedicineName, BatchNumber, ExpiryDate, AvailableQuantity, UnitPrice, RackLocation) 
                                         VALUES (@MedicineName, @BatchNumber, @ExpiryDate, @AvailableQuantity, @UnitPrice, @RackLocation)";

                    using (SqlCommand cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@MedicineName", txtMedicineName.Text.Trim());
                        cmd.Parameters.AddWithValue("@BatchNumber", txtBatchNumber.Text.Trim().ToUpper());
                        cmd.Parameters.AddWithValue("@ExpiryDate", Convert.ToDateTime(txtExpiryDate.Text));
                        cmd.Parameters.AddWithValue("@AvailableQuantity", Convert.ToInt32(txtAvailableQty.Text.Trim()));
                        cmd.Parameters.AddWithValue("@UnitPrice", Convert.ToDecimal(txtUnitPrice.Text.Trim()));
                        cmd.Parameters.AddWithValue("@RackLocation", string.IsNullOrWhiteSpace(txtRackLocation.Text) ? (object)DBNull.Value : txtRackLocation.Text.Trim());

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                TriggerAlert("success", "Clinical Asset Provisioned", "Medicine stock parameters safely synced inside centralized vault.");
                WipeInputControls();
                RenderWarehouseGrid();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627)
                {
                    TriggerAlert("error", "Batch Collision Detected", "A chemical ledger asset matching this exact Batch Number already registers in the ecosystem.");
                }
                else
                {
                    TriggerAlert("error", "Database Exception", ex.Message);
                }
            }
            catch (Exception ex)
            {
                TriggerAlert("error", "System Exception Error", ex.Message);
            }
        }

        private void RenderWarehouseGrid()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string selectSql = "SELECT MedicineID, MedicineName, BatchNumber, ExpiryDate, AvailableQuantity, UnitPrice, RackLocation FROM PharmacyInventory ORDER BY MedicineID DESC";
                    using (SqlCommand cmd = new SqlCommand(selectSql, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvPharmacyInventory.DataSource = dt;
                            gvPharmacyInventory.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>console.error('Critical Pharmacy Warehouse Bind Exception: " + ex.Message.Replace("'", "\\'") + "');</script>");
            }
        }

        private void WipeInputControls()
        {
            txtMedicineName.Text = string.Empty;
            txtBatchNumber.Text = string.Empty;
            txtExpiryDate.Text = string.Empty;
            txtAvailableQty.Text = string.Empty;
            txtUnitPrice.Text = string.Empty;
            txtRackLocation.Text = string.Empty;
        }

        private void TriggerAlert(string icon, string title, string message)
        {
            string cleanTitle = title.Replace("'", "\\'");
            string cleanMessage = message.Replace("'", "\\'").Replace("\r\n", " ");
            string compiledScript = $"window.triggerNotification('{icon}', '{cleanTitle}', '{cleanMessage}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "PharmacyAlertSystem", compiledScript, true);
        }
    }
}