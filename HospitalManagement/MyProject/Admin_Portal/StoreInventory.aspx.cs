using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class StoreInventory : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // The template workspace context within Site.Master automatically audits employee session variables.
            // Duplicate tracking entities have been cleanly skipped to guarantee thread safety.
            if (!IsPostBack)
            {
                RenderWarehouseGrid();
            }
        }

        protected void btnSaveItem_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtItemName.Text) || string.IsNullOrWhiteSpace(txtStockQuantity.Text) || string.IsNullOrWhiteSpace(txtMinRequiredQty.Text))
            {
                TriggerAlert("warning", "Missing Dimensions", "Please populate all structural inventory parameters before logging.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    // Exact schema parameters matching: ItemName, ItemCategory, StockQuantity, MinimumRequiredQuantity, LastSuppliedDate
                    string insertSql = @"INSERT INTO StoreInventory (ItemName, ItemCategory, StockQuantity, MinimumRequiredQuantity, LastSuppliedDate) 
                                         VALUES (@ItemName, @ItemCategory, @StockQuantity, @MinimumRequiredQuantity, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertSql, con))
                    {
                        cmd.Parameters.AddWithValue("@ItemName", txtItemName.Text.Trim());
                        cmd.Parameters.AddWithValue("@ItemCategory", ddlCategory.SelectedValue);
                        cmd.Parameters.AddWithValue("@StockQuantity", Convert.ToInt32(txtStockQuantity.Text.Trim()));
                        cmd.Parameters.AddWithValue("@MinimumRequiredQuantity", Convert.ToInt32(txtMinRequiredQty.Text.Trim()));

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                TriggerAlert("success", "Asset Provisioned", "Logistics material parameters successfully committed inside centralized vault.");
                WipeFormControls();
                RenderWarehouseGrid();
            }
            catch (Exception ex)
            {
                TriggerAlert("error", "Database Rejection Exception", ex.Message);
            }
        }

        private void RenderWarehouseGrid()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string selectSql = "SELECT ItemID, ItemName, ItemCategory, StockQuantity, MinimumRequiredQuantity, LastSuppliedDate FROM StoreInventory ORDER BY ItemID DESC";
                    using (SqlCommand cmd = new SqlCommand(selectSql, con))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvStoreInventory.DataSource = dt;
                            gvStoreInventory.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>console.error('Critical Store Warehouse Bind Exception: " + ex.Message.Replace("'", "\\'") + "');</script>");
            }
        }

        private void WipeFormControls()
        {
            txtItemName.Text = string.Empty;
            txtStockQuantity.Text = string.Empty;
            txtMinRequiredQty.Text = string.Empty;
            ddlCategory.SelectedIndex = 0;
        }

        private void TriggerAlert(string icon, string title, string message)
        {
            string cleanTitle = title.Replace("'", "\\'");
            string cleanMessage = message.Replace("'", "\\'").Replace("\r\n", " ");
            string compiledScript = $"window.triggerNotification('{icon}', '{cleanTitle}', '{cleanMessage}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "StoreAlertSystem", compiledScript, true);
        }
    }
}