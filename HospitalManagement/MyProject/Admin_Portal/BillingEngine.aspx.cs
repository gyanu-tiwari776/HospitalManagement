using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class BillingEngine : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagement_db;Integrated Security=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Site.Master context automatically audits and handles secure employee nodes session.
                // The redundant, non-existent litUserSession reference has been completely stripped out.
                BindUHIDDropdown();
                BindTransactionGrid();
            }
        }

        protected void btnGenerateInvoice_Click(object sender, EventArgs e)
        {
            if (ddlConsultation.SelectedIndex <= 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "triggerAlert('error', 'Validation Error', 'Please select a valid Patient UHID!');", true);
                return;
            }

            int patientUHID = Convert.ToInt32(ddlConsultation.SelectedValue);
            decimal consultationFee = string.IsNullOrEmpty(txtDocFee.Text) ? 0.00m : Convert.ToDecimal(txtDocFee.Text);
            decimal pharmacyCharges = string.IsNullOrEmpty(txtPharmacyCharges.Text) ? 0.00m : Convert.ToDecimal(txtPharmacyCharges.Text);
            decimal labCharges = string.IsNullOrEmpty(txtLabCharges.Text) ? 0.00m : Convert.ToDecimal(txtLabCharges.Text);
            decimal roomCharges = string.IsNullOrEmpty(txtRoomCharges.Text) ? 0.00m : Convert.ToDecimal(txtRoomCharges.Text);
            decimal discount = string.IsNullOrEmpty(txtDiscount.Text) ? 0.00m : Convert.ToDecimal(txtDiscount.Text);

            decimal subTotal = consultationFee + pharmacyCharges + labCharges + roomCharges;
            decimal taxGst = subTotal * 0.05m;
            decimal totalPayable = (subTotal + taxGst) - discount;
            if (totalPayable < 0) totalPayable = 0.00m;

            string paymentMode = ddlPaymentMode.SelectedValue;
            string paymentStatus = "Paid";

            string insertQuery = @"INSERT INTO BillingEngine 
                (PatientUHID, BillDate, ConsultationFees, RoomCharges, PharmacyCharges, LabCharges, TaxGST, TotalPayable, PaymentMode, PaymentStatus) 
                VALUES 
                (@PatientUHID, GETDATE(), @ConsultationFees, @RoomCharges, @PharmacyCharges, @LabCharges, @TaxGST, @TotalPayable, @PaymentMode, @PaymentStatus);";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@PatientUHID", patientUHID);
                    cmd.Parameters.AddWithValue("@ConsultationFees", consultationFee);
                    cmd.Parameters.AddWithValue("@RoomCharges", roomCharges);
                    cmd.Parameters.AddWithValue("@PharmacyCharges", pharmacyCharges);
                    cmd.Parameters.AddWithValue("@LabCharges", labCharges);
                    cmd.Parameters.AddWithValue("@TaxGST", taxGst);
                    cmd.Parameters.AddWithValue("@TotalPayable", totalPayable);
                    cmd.Parameters.AddWithValue("@PaymentMode", paymentMode);
                    cmd.Parameters.AddWithValue("@PaymentStatus", paymentStatus);

                    try
                    {
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "alert", "triggerAlert('success', 'Settled!', 'Transaction finalized and ledger saved successfully.');", true);
                            ResetFormFields();
                            BindTransactionGrid();
                        }
                    }
                    catch (Exception ex)
                    {
                        string errorMsg = ex.Message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", $"triggerAlert('error', 'Database Error', '{errorMsg}');", true);
                    }
                }
            }
        }

        private void BindUHIDDropdown()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT UHID, CAST(UHID AS VARCHAR) + ' - ' + FullName AS PatientInfo FROM Patients";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            ddlConsultation.DataSource = dt;
                            ddlConsultation.DataTextField = "PatientInfo";
                            ddlConsultation.DataValueField = "UHID";
                            ddlConsultation.DataBind();
                            ddlConsultation.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Active UHID --", "0"));
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                string errorMsg = ex.Message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('SQL Error in Dropdown: {errorMsg}');", true);
            }
        }

        private void BindTransactionGrid()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = @"SELECT 
                                        'INV-' + CAST(b.BillID AS VARCHAR) AS BillNumber, 
                                        p.FullName AS PatientName, 
                                        b.TotalPayable AS TotalAmount 
                                     FROM BillingEngine b
                                     INNER JOIN Patients p ON b.PatientUHID = p.UHID
                                     ORDER BY b.BillDate DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            gvTransactions.DataSource = dt;
                            gvTransactions.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                string errorMsg = ex.Message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"console.log('Grid Bind Error: {errorMsg}');", true);
            }
        }

        private void ResetFormFields()
        {
            ddlConsultation.SelectedIndex = 0;
            txtDocFee.Text = "0.00";
            txtPharmacyCharges.Text = "";
            txtLabCharges.Text = "";
            txtRoomCharges.Text = "0.00";
            txtDiscount.Text = "";
            txtRemarks.Text = "";
        }

        protected void ddlConsultation_SelectedIndexChanged(object sender, EventArgs e) { }
        protected void gvTransactions_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e) { }
    }
}