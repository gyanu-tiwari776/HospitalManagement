using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Web.UI;

namespace HospitalManagement.User_Portal
{
    public partial class DownloadReportsTerminal : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var adminHeader = Master.FindControl("adminHeader") ?? Master.FindControl("navBar") ?? Master.FindControl("HeaderContainer");
                if (adminHeader != null)
                {
                    adminHeader.Visible = false;
                }

                string currentUHID = string.Empty;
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

                SetupHeaderLinks(currentUHID);
                BindGrid();
            }
        }

        private void SetupHeaderLinks(string uhid)
        {
            string dashboardUrl = $"~/MyProject/User_Portal/PatientDashboard.aspx?UHID={uhid}";
            string bookingUrl = $"~/MyProject/User_Portal/AppointmentBooking.aspx?UHID={uhid}";
            string prescriptionUrl = $"~/MyProject/User_Portal/MyPrescriptions.aspx?UHID={uhid}";
            string billsUrl = $"~/MyProject/User_Portal/MyBills.aspx?UHID={uhid}";

            lnkHeaderDashboard.NavigateUrl = ResolveUrl(dashboardUrl);
            lnkHeaderHome.NavigateUrl = ResolveUrl(dashboardUrl);
            lnkHeaderBook.NavigateUrl = ResolveUrl(bookingUrl);
            lnkHeaderPrescriptions.NavigateUrl = ResolveUrl(prescriptionUrl);
            lnkHeaderBills.NavigateUrl = ResolveUrl(billsUrl);

            if (Session["Username"] != null)
            {
                lblPatientUser.Text = Session["Username"].ToString();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtUHID.Text) || string.IsNullOrWhiteSpace(txtTest.Text))
            {
                InjectAlert("warning", "Parameters Blank", "Please complete the Patient UHID and Test Investigation name.");
                return;
            }

            try
            {
                string targetRelativePath = "N/A";

                if (fileReport.HasFile)
                {
                    string fileExtension = Path.GetExtension(fileReport.FileName).ToLower();
                    if (fileExtension == ".pdf" || fileExtension == ".png" || fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".docx")
                    {
                        string systemFolderLocation = Server.MapPath("~/UploadedReports/");
                        if (!Directory.Exists(systemFolderLocation))
                        {
                            Directory.CreateDirectory(systemFolderLocation);
                        }

                        string standardizedFileName = Guid.NewGuid().ToString() + "_" + Path.GetFileName(fileReport.FileName);
                        string fullDestinationPath = Path.Combine(systemFolderLocation, standardizedFileName);

                        fileReport.SaveAs(fullDestinationPath);
                        targetRelativePath = "~/UploadedReports/" + standardizedFileName;
                    }
                    else
                    {
                        InjectAlert("warning", "Invalid Format", "Allowed documents are restricted to PDF formats, text briefs, and generic image maps.");
                        return;
                    }
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // 🛠️ फिक्स 1: अब डेटा सीधे आपकी असली 'DownloadReports' टेबल में परफेक्ट कॉलम मैपिंग के साथ इंसर्ट होगा
                    string executionQuery = @"INSERT INTO DownloadReports 
                        (PatientUHID, TestName, SampleType, TestResultValue, NormalRangeReference, ReportStatus, ReportFilePath, UploadedDate) 
                        VALUES 
                        (@PatientUHID, @TestName, @SampleType, @TestResultValue, @NormalRangeReference, @ReportStatus, @ReportFilePath, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(executionQuery, conn))
                    {
                        cmd.Parameters.Add("@PatientUHID", SqlDbType.Int).Value = int.Parse(txtUHID.Text.Trim());
                        cmd.Parameters.Add("@TestName", SqlDbType.VarChar, 150).Value = txtTest.Text.Trim();
                        cmd.Parameters.Add("@SampleType", SqlDbType.VarChar, 50).Value = !string.IsNullOrWhiteSpace(txtSample.Text) ? txtSample.Text.Trim() : "General Specimen";
                        cmd.Parameters.Add("@TestResultValue", SqlDbType.VarChar, 100).Value = !string.IsNullOrWhiteSpace(txtResult.Text) ? txtResult.Text.Trim() : "Pending Result";
                        cmd.Parameters.Add("@NormalRangeReference", SqlDbType.VarChar, 100).Value = !string.IsNullOrWhiteSpace(txtRange.Text) ? txtRange.Text.Trim() : "N/A";
                        cmd.Parameters.Add("@ReportStatus", SqlDbType.VarChar, 30).Value = ddlStatus.SelectedValue;
                        cmd.Parameters.Add("@ReportFilePath", SqlDbType.VarChar, 500).Value = targetRelativePath;

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                InjectAlert("success", "Record Injected", "Pathology diagnostic observation cataloged down inside central server ledger database.");

                string tempUHID = txtUHID.Text.Trim();
                FlushFormControls();
                txtUHID.Text = tempUHID;
                SetupHeaderLinks(tempUHID);
                BindGrid();
            }
            catch (SqlException ex) when (ex.Number == 547)
            {
                InjectAlert("error", "Relational Outbound Fault", "The specified Patient UHID identifier is completely unknown to our Patients master registration.");
            }
            catch (FormatException)
            {
                InjectAlert("error", "Data Parsing Error", "Patient identity reference requires purely integer standard numbers.");
            }
            catch (Exception ex)
            {
                InjectAlert("error", "Terminal Disruption", ex.Message.Replace("'", "\\'"));
            }
        }

        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // 🛠️ फिक्स 2: ग्रिड को भी सुधार दिया गया है ताकि वह असली 'DownloadReports' टेबल का लाइव डेटा दिखाए
                string readQuery = @"SELECT 
                                        ReportID, 
                                        PatientUHID, 
                                        TestName, 
                                        SampleType, 
                                        TestResultValue, 
                                        NormalRangeReference, 
                                        ReportStatus, 
                                        ReportFilePath, 
                                        UploadedDate 
                                     FROM DownloadReports 
                                     ORDER BY ReportID DESC";

                using (SqlCommand cmd = new SqlCommand(readQuery, conn))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dataMatrix = new DataTable();
                        try
                        {
                            conn.Open();
                            sda.Fill(dataMatrix);
                            gvReports.DataSource = dataMatrix;
                            gvReports.DataBind();
                        }
                        catch (Exception ex)
                        {
                            System.Diagnostics.Debug.WriteLine("Grid Bind Error: " + ex.Message);
                            InjectAlert("error", "Grid Synchronization Interrupted", ex.Message.Replace("'", "\\'"));
                        }
                    }
                }
            }
        }

        private void FlushFormControls()
        {
            txtUHID.Text = string.Empty;
            txtTest.Text = string.Empty;
            txtSample.Text = string.Empty;
            txtResult.Text = string.Empty;
            txtRange.Text = string.Empty;
            ddlStatus.SelectedIndex = 0;
        }

        private void InjectAlert(string type, string title, string message)
        {
            string cleanScript = $"window.showSweetAlert('{type}', '{title}', '{message.Replace("'", "\\'")}');";
            Page.ClientScript.RegisterStartupScript(this.GetType(), "SweetAlertScript", cleanScript, true);
        }
    }
}