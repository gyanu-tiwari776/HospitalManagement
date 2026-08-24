using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace HospitalManagement.MyProject.User_Portal
{
    public partial class PatientDashboard : Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // मास्टर पेज के डिफ़ॉल्ट एडमिन हेडर को छिपाने का लॉजिक
                var adminHeader = Master.FindControl("adminHeader") ?? Master.FindControl("navBar") ?? Master.FindControl("HeaderContainer");
                if (adminHeader != null)
                {
                    adminHeader.Visible = false;
                }

                string currentUHID = GetCurrentUHID();

                if (!string.IsNullOrEmpty(currentUHID))
                {
                    lblUHIDBadge.Text = (currentUHID == "0") ? "Pending Setup" : currentUHID;
                    SetupQuickLinks(currentUHID);
                    LoadDashboardData(currentUHID);
                }
                else
                {
                    Response.Redirect("~/Login.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
            }
        }

        private string GetCurrentUHID()
        {
            if (Request.QueryString["UHID"] != null && !string.IsNullOrWhiteSpace(Request.QueryString["UHID"].ToString()))
                return Request.QueryString["UHID"].ToString().Trim();

            if (Session["UHID"] != null && !string.IsNullOrWhiteSpace(Session["UHID"].ToString()))
                return Session["UHID"].ToString().Trim();

            if (Session["UserID"] != null && !string.IsNullOrWhiteSpace(Session["UserID"].ToString()))
                return Session["UserID"].ToString().Trim();

            return string.Empty;
        }

        private void SetupQuickLinks(string uhid)
        {
            string safeUhid = (string.IsNullOrEmpty(uhid) || uhid == "0") ? "" : uhid;

            string targetUrl = $"~/MyProject/User_Portal/AppointmentBooking.aspx?UHID={safeUhid}";
            string prescriptionUrl = $"~/MyProject/User_Portal/MyPrescriptions.aspx?UHID={safeUhid}";
            string reportsUrl = $"~/MyProject/User_Portal/DownloadReports.aspx?UHID={safeUhid}";
            string billsUrl = $"~/MyProject/User_Portal/MyBills.aspx?UHID={safeUhid}";

            lnkBookAppointment.NavigateUrl = ResolveUrl(targetUrl);
            lnkPrescriptions.NavigateUrl = ResolveUrl(prescriptionUrl);
            lnkLabReports.NavigateUrl = ResolveUrl(reportsUrl);
            lnkBills.NavigateUrl = ResolveUrl(billsUrl);

            lnkHeaderBook.NavigateUrl = ResolveUrl(targetUrl);
            lnkHeaderPrescriptions.NavigateUrl = ResolveUrl(prescriptionUrl);
            lnkHeaderReports.NavigateUrl = ResolveUrl(reportsUrl);
            lnkHeaderBills.NavigateUrl = ResolveUrl(billsUrl);

            if (Session["Username"] != null)
            {
                lblPatientUser.Text = Session["Username"].ToString();
            }
        }

        private void LoadDashboardData(string uhid)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // 1. मरीज का पर्सनल प्रोफाइल डेटा लोड करना (UHID या Username के आधार पर)
                    try
                    {
                        LoadPatientProfile(conn, uhid);
                    }
                    catch (Exception exProfile)
                    {
                        System.Diagnostics.Debug.WriteLine("Profile Load Trace Error: " + exProfile.Message);
                        lblProfileName.Text = Session["Username"] != null ? Session["Username"].ToString() : "Registered Patient";
                    }

                    // 2. काउंटर्स और अपॉइंटमेंट लिस्ट ग्रिड लोड करना (अगर UHID मान्य है तभी)
                    if (uhid != "0" && !string.IsNullOrEmpty(uhid))
                    {
                        LoadAnalyticsCountersSingleQuery(conn, uhid);
                        LoadRecentAppointments(conn, uhid);
                    }
                    else
                    {
                        // अगर UHID नहीं है तो Default 0 वैल्यू दिखाएं ताकि पेज फटे नहीं
                        lblCountAppointments.Text = "0";
                        lblCountPrescriptions.Text = "0";
                        lblCountReports.Text = "0";
                        lblTotalDue.Text = "0.00";
                    }
                }
            }
            catch (Exception ex)
            {
                string cleanErr = ex.Message.Replace("'", "\\'");
                Response.Write("<div style='background:red; color:white; padding:10px; font-weight:bold; position:relative; z-index:9999;'>Dashboard Error: " + cleanErr + "</div>");
            }
        }

        private void LoadPatientProfile(SqlConnection conn, string uhid)
        {
            string query = "";
            SqlCommand cmd;

            if (uhid != "0" && !string.IsNullOrEmpty(uhid))
            {
                query = "SELECT TOP 1 FullName, Age, Gender, BloodGroup, MobileNumber, EmailID, PatientAddress FROM Patients WHERE UHID = @UHID";
                cmd = new SqlCommand(query, conn);
                AddUhidParameter(cmd, uhid);
            }
            else
            {
                query = "SELECT TOP 1 FullName, Age, Gender, BloodGroup, MobileNumber, EmailID, PatientAddress FROM Patients WHERE FullName = @Username";
                cmd = new SqlCommand(query, conn);
                string unam = Session["Username"] != null ? Session["Username"].ToString() : "";
                cmd.Parameters.Add("@Username", SqlDbType.VarChar, 50).Value = unam;
            }

            using (cmd)
            {
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        string pName = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "Patient";
                        lblTopName.Text = pName;
                        lblProfileName.Text = pName;

                        string age = reader["Age"] != DBNull.Value ? reader["Age"].ToString() : "-";
                        string gender = reader["Gender"] != DBNull.Value ? reader["Gender"].ToString() : "-";
                        lblProfileAgeGender.Text = $"{age} Years / {gender}";

                        lblProfileBlood.Text = reader["BloodGroup"] != DBNull.Value ? reader["BloodGroup"].ToString() : "-";
                        lblProfileMobile.Text = reader["MobileNumber"] != DBNull.Value ? reader["MobileNumber"].ToString() : "-";
                        lblProfileEmail.Text = reader["EmailID"] != DBNull.Value ? reader["EmailID"].ToString() : "-";
                        lblProfileAddress.Text = reader["PatientAddress"] != DBNull.Value ? reader["PatientAddress"].ToString() : "-";
                    }
                    else
                    {
                        string fallbackName = Session["Username"] != null ? Session["Username"].ToString() : "New Patient";
                        lblTopName.Text = fallbackName;
                        lblProfileName.Text = fallbackName;
                        lblUHIDBadge.Text = "Pending Setup";
                    }
                }
            }
        }

        private void LoadAnalyticsCountersSingleQuery(SqlConnection conn, string uhid)
        {
            string query = @"
                SELECT COUNT(1) FROM PatientAppointments WHERE PatientUHID = @UHID;
                SELECT COUNT(1) FROM Prescriptions WHERE PatientUHID = @UHID;
                SELECT COUNT(1) FROM DownloadReports WHERE PatientUHID = @UHID;
                SELECT ISNULL(SUM(TotalAmount), 0) FROM Bills WHERE PatientUHID = @UHID AND PaymentStatus = 'Due';";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                if (int.TryParse(uhid.Trim(), out int parsedUhid))
                {
                    cmd.Parameters.Add("@UHID", SqlDbType.Int).Value = parsedUhid;
                }
                else
                {
                    cmd.Parameters.Add("@UHID", SqlDbType.VarChar, 50).Value = uhid.Trim();
                }

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read()) lblCountAppointments.Text = reader[0].ToString();
                    if (reader.NextResult() && reader.Read()) lblCountPrescriptions.Text = reader[0].ToString();
                    if (reader.NextResult() && reader.Read()) lblCountReports.Text = reader[0].ToString();

                    if (reader.NextResult() && reader.Read())
                    {
                        decimal totalDue = Convert.ToDecimal(reader[0]);
                        lblTotalDue.Text = totalDue.ToString("N2");
                    }
                }
            }
        }

        private void LoadRecentAppointments(SqlConnection conn, string uhid)
        {
            string query = @"SELECT TOP 10 TokenNumber, DoctorName, Department, AppointmentDate, Status 
                             FROM PatientAppointments 
                             WHERE PatientUHID = @UHID 
                             ORDER BY AppointmentDate DESC";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                AddUhidParameter(cmd, uhid);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvRecentAppointments.DataSource = dt;
                    gvRecentAppointments.DataBind();
                }
            }
        }

        private void AddUhidParameter(SqlCommand cmd, string uhid)
        {
            if (int.TryParse(uhid.Trim(), out int parsedUhid))
                cmd.Parameters.Add("@UHID", SqlDbType.Int).Value = parsedUhid;
            else
                cmd.Parameters.Add("@UHID", SqlDbType.VarChar, 50).Value = uhid.Trim();
        }
    }
}