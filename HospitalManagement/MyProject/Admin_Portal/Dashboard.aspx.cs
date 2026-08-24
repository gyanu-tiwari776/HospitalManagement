using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // बाइंडिंग लॉगग्ड यूजर इंफो
            if (Session["LoggedUser"] != null)
            {
                lblUserSession.Text = Session["LoggedUser"].ToString();
            }
            else if (Session["Username"] != null)
            {
                lblUserSession.Text = Session["Username"].ToString();
            }

            if (!IsPostBack)
            {
                LoadLiveDashboardData();
            }
        }

        private void LoadLiveDashboardData()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = @"
            SELECT COUNT(*) FROM Patients;
            SELECT COUNT(*) FROM Appointments WHERE CONVERT(DATE, AppointmentDate) = CONVERT(DATE, GETDATE());
            SELECT 
                CASE 
                    WHEN COUNT(*) = 0 THEN 0 
                    ELSE CAST(ROUND((SUM(CASE WHEN IsOccupied = 1 THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 0) AS INT)
                END AS CalculatedOccupancy 
            FROM Beds;
            SELECT COUNT(*) FROM PharmacyInventory;
            SELECT COUNT(*) FROM StoreInventory;
            SELECT 
                (SELECT ISNULL(SUM(TotalPayable), 0) FROM BillingEngine WHERE CONVERT(DATE, BillDate) = CONVERT(DATE, GETDATE())) + 
                (SELECT ISNULL(SUM(NetAmount), 0) FROM PharmacyBilling WHERE CONVERT(DATE, BillDate) = CONVERT(DATE, GETDATE())) +
                (SELECT ISNULL(SUM(TestCost), 0) FROM LaboratoryDesk WHERE CONVERT(DATE, TestDate) = CONVERT(DATE, GETDATE()));
            SELECT TOP 1 HospitalName FROM HospitalSettings;
            SELECT COUNT(*) FROM InsuranceClaims;";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    try
                    {
                        con.Open();
                        using (SqlDataReader rdr = cmd.ExecuteReader())
                        {
                            // 1. Total Patients
                            if (rdr.Read()) { lblTotalPatients.Text = rdr[0] != DBNull.Value ? rdr[0].ToString() : "0"; }

                            // 2. Today's Appointments
                            if (rdr.NextResult() && rdr.Read()) { lblTodayAppointments.Text = rdr[0] != DBNull.Value ? rdr[0].ToString() : "0"; }

                            // 3. Dynamic Bed Occupancy Percentage
                            if (rdr.NextResult() && rdr.Read())
                            {
                                string bedVal = rdr[0] != DBNull.Value ? rdr[0].ToString() : "0";
                                lblBedOccupancy.Text = bedVal.Contains("%") ? bedVal : bedVal + "%";
                            }

                            // 4. Total Unique Pharmacy Stock Items
                            if (rdr.NextResult() && rdr.Read()) { lblTotalMedsStock.Text = rdr[0] != DBNull.Value ? rdr[0].ToString() : "0"; }

                            // 5. Total Store Inventory Items
                            if (rdr.NextResult() && rdr.Read()) { lblTotalStoreItems.Text = rdr[0] != DBNull.Value ? rdr[0].ToString() : "0"; }

                            // 6. Cumulative Live Revenue
                            if (rdr.NextResult() && rdr.Read())
                            {
                                decimal revenue = rdr[0] != DBNull.Value ? Convert.ToDecimal(rdr[0]) : 0m;
                                lblTodayRevenue.Text = revenue.ToString("N2");
                            }

                            // 7. Dynamic Hospital Branding
                            if (rdr.NextResult() && rdr.Read())
                            {
                                string customName = rdr[0] != DBNull.Value ? rdr[0].ToString() : "";
                                if (!string.IsNullOrWhiteSpace(customName)) { litHospitalBrandName.Text = customName; }
                            }

                            // 8. Live Insurance Claims Counter
                            if (rdr.NextResult() && rdr.Read()) { lblInsuranceClaimsCount.Text = rdr[0] != DBNull.Value ? rdr[0].ToString() : "0"; }
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("Admin Load Error: " + ex.Message);
                    }
                }
            }
        }
    }
}