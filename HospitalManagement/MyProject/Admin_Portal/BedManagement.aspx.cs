using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class BedManagement : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindBedGrid();
            }
        }

        private void BindBedGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT BedID, BedNumber, WardName, DailyCharge, IsOccupied FROM Beds ORDER BY BedID DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvBeds.DataSource = dt;
                            gvBeds.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                LogConsoleError("Grid Census Data Engine Pipeline Fault: " + ex.Message);
            }
        }

        protected void btnSaveBed_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtBedNumber.Text.Trim()) || string.IsNullOrEmpty(ddlWardName.SelectedValue) || string.IsNullOrEmpty(txtDailyCharge.Text.Trim()))
            {
                ShowAlert("warning", "Validation Error", "Please fill all mandatory fields prior to asset authorization.");
                return;
            }

            string bedNumber = txtBedNumber.Text.Trim();
            string wardName = ddlWardName.SelectedValue;
            decimal dailyCharge = 0;

            // 🛠️ चेकबॉक्स टिक होने पर सीधा 1 (Occupied) डेटाबेस में जाएगा
            int isOccupiedValue = chkIsOccupied.Checked ? 1 : 0;

            if (!decimal.TryParse(txtDailyCharge.Text.Trim(), out dailyCharge) || dailyCharge < 0)
            {
                ShowAlert("warning", "Arithmetic Discrepancy", "Please provide a valid non-negative numerical format for Daily Charges.");
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "INSERT INTO Beds (BedNumber, WardName, DailyCharge, IsOccupied) VALUES (@BedNumber, @WardName, @DailyCharge, @IsOccupied)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@BedNumber", bedNumber);
                        cmd.Parameters.AddWithValue("@WardName", wardName);
                        cmd.Parameters.AddWithValue("@DailyCharge", dailyCharge);
                        cmd.Parameters.Add("@IsOccupied", SqlDbType.Bit).Value = isOccupiedValue;

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowAlert("success", "Asset Securely Registered", $"Bed asset '{bedNumber}' successfully synchronized.");
                ClearFormFields();
                BindBedGrid();
            }
            catch (Exception ex)
            {
                ShowAlert("error", "Database Transaction Aborted", ex.Message);
            }
        }

        private void ClearFormFields()
        {
            txtBedNumber.Text = string.Empty;
            txtDailyCharge.Text = string.Empty;
            ddlWardName.SelectedIndex = 0;
            chkIsOccupied.Checked = false;
        }

        private string CleanJsString(string input)
        {
            if (string.IsNullOrEmpty(input)) return "";
            return input.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
        }

        private void ShowAlert(string type, string title, string message)
        {
            string script = $"window.triggerAlert('{type}', '{CleanJsString(title)}', '{CleanJsString(message)}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "sweetAlert", script, true);
        }

        private void LogConsoleError(string message)
        {
            string script = $"console.log('Bed Management Hub Diagnostics: {CleanJsString(message)}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "consoleLog", script, true);
        }
    }
}