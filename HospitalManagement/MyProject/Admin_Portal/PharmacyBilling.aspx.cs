using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement
{
    public partial class PharmacyBilling : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            if (ConfigurationManager.ConnectionStrings["HospitalDBConn"] != null)
            {
                return ConfigurationManager.ConnectionStrings["HospitalDBConn"].ConnectionString;
            }
            if (ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"] != null)
            {
                return ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"].ConnectionString;
            }

            return @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Session validation and header context mapping is dynamically addressed by Site.Master base engine pipelines.
            if (!IsPostBack)
            {
                ResetStatusFeedback();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            ResetStatusFeedback();

            string totalInput = txtTotal.Text.Trim();
            if (string.IsNullOrEmpty(totalInput))
            {
                ShowFeedback("Error: Total Gross Amount is strictly required.", true);
                return;
            }

            decimal grossAmount = 0;
            if (!decimal.TryParse(totalInput, out grossAmount) || grossAmount < 0)
            {
                ShowFeedback("Error: Please provide a valid positive currency format for Gross Amount.", true);
                return;
            }

            decimal discountAmount = 0;
            if (!string.IsNullOrWhiteSpace(txtDiscount.Text.Trim()))
            {
                if (!decimal.TryParse(txtDiscount.Text.Trim(), out discountAmount) || discountAmount < 0)
                {
                    ShowFeedback("Error: Please enter a valid positive numerical format for Discount.", true);
                    return;
                }
            }

            decimal netPayable = 0;
            string netInput = txtNet.Text.Trim();
            if (string.IsNullOrEmpty(netInput) || !decimal.TryParse(netInput, out netPayable))
            {
                netPayable = (grossAmount - discountAmount) > 0 ? (grossAmount - discountAmount) : 0.00m;
            }

            int? finalUHID = null;
            if (!string.IsNullOrWhiteSpace(txtUHID.Text.Trim()))
            {
                int identityCheck;
                if (int.TryParse(txtUHID.Text.Trim(), out identityCheck))
                {
                    finalUHID = identityCheck;
                }
                else
                {
                    ShowFeedback("Error: Patient UHID must contain integer numbers only.", true);
                    return;
                }
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(GetConnectionString()))
                {
                    string checkTableQuery = @"
                        IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='PharmacyBilling' AND xtype='U')
                        CREATE TABLE PharmacyBilling (
                            BillID INT IDENTITY(1,1) PRIMARY KEY,
                            PatientUHID INT NULL,
                            BillDate DATETIME NOT NULL,
                            TotalAmount DECIMAL(18,2) NOT NULL,
                            DiscountAmount DECIMAL(18,2) NOT NULL,
                            NetAmount DECIMAL(18,2) NOT NULL,
                            PaymentStatus VARCHAR(20) NOT NULL
                        );";

                    string insertQuery = @"
                        INSERT INTO PharmacyBilling 
                        (PatientUHID, BillDate, TotalAmount, DiscountAmount, NetAmount, PaymentStatus) 
                        VALUES 
                        (@PatientUHID, @BillDate, @TotalAmount, @DiscountAmount, @NetAmount, @PaymentStatus);";

                    if (conn.State == ConnectionState.Closed) conn.Open();

                    using (SqlCommand cmdTable = new SqlCommand(checkTableQuery, conn))
                    {
                        cmdTable.ExecuteNonQuery();
                    }

                    using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                    {
                        cmd.Parameters.Add("@PatientUHID", SqlDbType.Int).Value = (object)finalUHID ?? DBNull.Value;
                        cmd.Parameters.Add("@BillDate", SqlDbType.DateTime).Value = DateTime.Now;
                        cmd.Parameters.Add("@TotalAmount", SqlDbType.Decimal).Value = grossAmount;
                        cmd.Parameters.Add("@DiscountAmount", SqlDbType.Decimal).Value = discountAmount;
                        cmd.Parameters.Add("@NetAmount", SqlDbType.Decimal).Value = netPayable;
                        cmd.Parameters.Add("@PaymentStatus", SqlDbType.VarChar, 20).Value = ddlStatus.SelectedValue;

                        cmd.ExecuteNonQuery();

                        ShowFeedback("Invoice compiled and saved successfully to database!", false);
                        ClearFields();
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                ShowFeedback($"Database Connection Error: {sqlEx.Message}", true);
            }
            catch (Exception ex)
            {
                ShowFeedback($"System Error: {ex.Message}", true);
            }
        }

        private void ShowFeedback(string text, bool isError)
        {
            lblMessage.Text = text;
            lblMessage.Visible = true;
            if (isError)
            {
                lblMessage.CssClass = "status-message msg-error";
            }
            else
            {
                lblMessage.CssClass = "status-message msg-success";
            }
        }

        private void ResetStatusFeedback()
        {
            lblMessage.Text = string.Empty;
            lblMessage.Visible = false;
        }

        private void ClearFields()
        {
            txtUHID.Text = string.Empty;
            txtTotal.Text = string.Empty;
            txtDiscount.Text = string.Empty;
            txtNet.Text = "0.00";
            ddlStatus.SelectedIndex = 0;
        }
    }
}