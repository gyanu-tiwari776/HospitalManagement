using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.User_Portal
{
    public partial class MyBills : System.Web.UI.Page
    {
        // web.config के अनुसार सटीक कनेक्शन स्ट्रिंग मैपिंग
        private readonly string connStr = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 🛠️ मास्टर पेज के डिफ़ॉल्ट एडमिन हेडर को पूरी तरह छिपाने का सर्वर लॉजिक
                var adminHeader = Master.FindControl("adminHeader") ?? Master.FindControl("navBar") ?? Master.FindControl("HeaderContainer");
                if (adminHeader != null)
                {
                    adminHeader.Visible = false;
                }

                string currentUHID = string.Empty;
                // आने वाले URL QueryString (?UHID=1003) से पैरामीटर कैप्चर करना
                if (!string.IsNullOrEmpty(Request.QueryString["UHID"]))
                {
                    txtUHID.Text = Request.QueryString["UHID"].Trim();
                    currentUHID = Request.QueryString["UHID"].Trim();
                }
                else if (Session["UHID"] != null)
                {
                    currentUHID = Session["UHID"].ToString().Trim();
                    txtUHID.Text = currentUHID;
                }

                // नए हेडर लिंक्स बाइंडिंग और प्रोफाइल अपडेट लॉजिक
                SetupHeaderLinks(currentUHID);
            }
        }

        // 🛠️ फिक्स्ड मेथड: फ्रंटएंड आईडी और बैकएंड पाथ का 100% सटीक मिलान
        private void SetupHeaderLinks(string uhid)
        {
            string dashboardUrl = $"~/MyProject/User_Portal/PatientDashboard.aspx?UHID={uhid}";
            string bookingUrl = $"~/MyProject/User_Portal/AppointmentBooking.aspx?UHID={uhid}";
            string prescriptionUrl = $"~/MyProject/User_Portal/MyPrescriptions.aspx?UHID={uhid}";
            string reportsUrl = $"~/MyProject/User_Portal/DownloadReports.aspx?UHID={uhid}";

            // 🛠️ फ्रंटएंड की आईडी (lnkHeaderDashboard, lnkHeaderHome, lnkHeaderReports आदि) से मैपिंग सिंक की गई
            lnkHeaderDashboard.NavigateUrl = ResolveUrl(dashboardUrl);
            lnkHeaderHome.NavigateUrl = ResolveUrl(dashboardUrl);
            lnkHeaderBook.NavigateUrl = ResolveUrl(bookingUrl);
            lnkHeaderPrescriptions.NavigateUrl = ResolveUrl(prescriptionUrl);
            lnkHeaderReports.NavigateUrl = ResolveUrl(reportsUrl);

            // टॉप प्रोफाइल बार में लॉगिन यूजर का नाम बाइंड करना
            if (Session["Username"] != null)
            {
                lblPatientUser.Text = Session["Username"].ToString();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtUHID.Text))
            {
                lblMsg.Text = "Warning: Patient UHID is mandatory.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                decimal fees = decimal.Parse(txtFees.Text.Trim());
                decimal medicine = decimal.Parse(txtMedicine.Text.Trim());
                decimal lab = decimal.Parse(txtLab.Text.Trim());
                decimal tax = decimal.Parse(txtTax.Text.Trim());
                decimal total = fees + medicine + lab + tax;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO Bills (PatientUHID, ConsultationFees, MedicineCharges, LabCharges, TaxAmount, TotalAmount, PaymentStatus, PaymentMode, InvoiceDate) 
                                     VALUES (@UHID, @Fees, @Med, @Lab, @Tax, @Total, 'Due', @Mode, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UHID", int.Parse(txtUHID.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Fees", fees);
                        cmd.Parameters.AddWithValue("@Med", medicine);
                        cmd.Parameters.AddWithValue("@Lab", lab);
                        cmd.Parameters.AddWithValue("@Tax", tax);
                        cmd.Parameters.AddWithValue("@Total", total);
                        cmd.Parameters.AddWithValue("@Mode", ddlMode.SelectedValue);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMsg.Text = "Bill generated successfully! Total Amount: " + total.ToString("N2");
                lblMsg.ForeColor = System.Drawing.Color.Green;

                // फॉर्म सबमिशन के बाद लिंक्स प्रिजर्व रखने के लिए री-बाइंड
                string savedUHID = txtUHID.Text.Trim();
                SetupHeaderLinks(savedUHID);
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}