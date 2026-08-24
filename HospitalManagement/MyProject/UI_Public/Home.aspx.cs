using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.Services;
using System.Collections.Generic;

namespace HospitalManagement.MyProject.UI_Public
{
    public partial class Home : Page
    {
        private static string connectionString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString
            ?? ConfigurationManager.ConnectionStrings["HospitalDBConnectionString"]?.ConnectionString
            ?? @"Data Source=gyanu\91787;Initial Catalog=HospitalManagementDB;Integrated Security=True;TrustServerCertificate=True;";

        public string dynamicTotalPatients = "0";
        public string dynamicTodayAppointments = "0";
        public string dynamicBedOccupancy = "0";
        public string dynamicSyncRate = "99";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 🔥 हर नए यूज़र के लिए एक यूनीक चैट सेशन ID बनाएगा 🔥
                if (Session["ChatSessionID"] == null)
                {
                    Session["ChatSessionID"] = Guid.NewGuid().ToString();
                }

                FetchLiveOperationalMetrics();
                BindDynamicRepeaters();
            }
        }

        private void FetchLiveOperationalMetrics()
        {
            string query = @"
                SELECT COUNT(*) FROM Patients;
                SELECT COUNT(*) FROM PatientAppointments WHERE CONVERT(DATE, AppointmentDate) = CONVERT(DATE, GETDATE());
                SELECT COUNT(*) FROM Beds;
                
                SELECT 
                    (SELECT COUNT(*) FROM Bills WHERE PaymentStatus = 'Paid') + 
                    (SELECT COUNT(*) FROM PharmacyBilling WHERE PaymentStatus = 'Paid') AS TotalPaid,
                    (SELECT COUNT(*) FROM Bills) + 
                    (SELECT COUNT(*) FROM PharmacyBilling) AS TotalBills;";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                dynamicTotalPatients = reader[0] != DBNull.Value ? reader[0].ToString() : "0";
                            }

                            if (reader.NextResult() && reader.Read())
                            {
                                dynamicTodayAppointments = reader[0] != DBNull.Value ? reader[0].ToString() : "0";
                            }

                            if (reader.NextResult() && reader.Read())
                            {
                                dynamicBedOccupancy = reader[0] != DBNull.Value ? reader[0].ToString() : "0";
                            }

                            if (reader.NextResult() && reader.Read())
                            {
                                int totalPaid = reader[0] != DBNull.Value ? Convert.ToInt32(reader[0]) : 0;
                                int totalBills = reader[1] != DBNull.Value ? Convert.ToInt32(reader[1]) : 0;

                                if (totalBills > 0)
                                {
                                    double syncRate = ((double)totalPaid / totalBills) * 100;
                                    dynamicSyncRate = Math.Round(syncRate).ToString();
                                }
                                else
                                {
                                    dynamicSyncRate = "100";
                                }
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine("Telemetry query execution exception: " + ex.Message);
                    }
                }
            }
        }

        private void BindDynamicRepeaters()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string specialitiesQuery = "SELECT SpecialityName, IconClass, Description FROM Specialities WHERE IsActive = 1";
                string doctorsQuery = "SELECT DoctorName, Specialization, Qualification FROM Doctors WHERE IsActive = 1";

                try
                {
                    conn.Open();

                    // 1. Bind Specialities
                    using (SqlDataAdapter daSpec = new SqlDataAdapter(specialitiesQuery, conn))
                    {
                        DataTable dtSpec = new DataTable();
                        daSpec.Fill(dtSpec);
                        if (dtSpec != null && dtSpec.Rows.Count > 0)
                        {
                            if (rptSpecialities != null)
                            {
                                rptSpecialities.DataSource = dtSpec;
                                rptSpecialities.DataBind();
                            }
                            if (phFallbackSpecialities != null) phFallbackSpecialities.Visible = false;
                        }
                        else
                        {
                            if (phFallbackSpecialities != null) phFallbackSpecialities.Visible = true;
                        }
                    }

                    // 2. Bind Doctors
                    using (SqlDataAdapter daDoc = new SqlDataAdapter(doctorsQuery, conn))
                    {
                        DataTable dtDoc = new DataTable();
                        daDoc.Fill(dtDoc);
                        if (dtDoc != null && dtDoc.Rows.Count > 0)
                        {
                            if (rptDoctors != null)
                            {
                                rptDoctors.DataSource = dtDoc;
                                rptDoctors.DataBind();
                            }
                            if (phFallbackDoctors != null) phFallbackDoctors.Visible = false;
                        }
                        else
                        {
                            if (phFallbackDoctors != null) phFallbackDoctors.Visible = true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("CRITICAL DATABIND EXCEPTION LOG: " + ex.Message);

                    if (phFallbackSpecialities != null) phFallbackSpecialities.Visible = true;
                    if (phFallbackDoctors != null) phFallbackDoctors.Visible = true;
                }
            }
        }

        // =========================================================================
        // 🔥 LIVE CHAT WEBMETHODS FOR DATABASE (यहाँ डेटाबेस में चैट सेव होगी) 🔥
        // =========================================================================

        public class ChatMessage
        {
            public string Sender { get; set; }
            public string Text { get; set; }
        }

        [WebMethod(EnableSession = true)]
        public static string SaveChatMessage(string sender, string messageText)
        {
            string sessionID = System.Web.HttpContext.Current.Session["ChatSessionID"]?.ToString();
            if (string.IsNullOrEmpty(sessionID))
            {
                sessionID = Guid.NewGuid().ToString();
                System.Web.HttpContext.Current.Session["ChatSessionID"] = sessionID;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    // टेबल में मैसेज इन्सर्ट कर रहे हैं
                    string query = "INSERT INTO EmergencyChats (SessionID, Sender, MessageText) VALUES (@SessionID, @Sender, @MessageText)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@SessionID", sessionID);
                        cmd.Parameters.AddWithValue("@Sender", sender);
                        cmd.Parameters.AddWithValue("@MessageText", messageText);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                return "Success";
            }
            catch (Exception ex)
            {
                return "Error: " + ex.Message;
            }
        }

        [WebMethod(EnableSession = true)]
        public static List<ChatMessage> GetChatHistory()
        {
            List<ChatMessage> chatHistory = new List<ChatMessage>();
            string sessionID = System.Web.HttpContext.Current.Session["ChatSessionID"]?.ToString();

            if (string.IsNullOrEmpty(sessionID))
            {
                return chatHistory;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    // पेज लोड होने पर पुरानी चैट डेटाबेस से ला रहे हैं
                    string query = "SELECT Sender, MessageText FROM EmergencyChats WHERE SessionID = @SessionID ORDER BY Timestamp ASC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@SessionID", sessionID);
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                chatHistory.Add(new ChatMessage
                                {
                                    Sender = reader["Sender"].ToString(),
                                    Text = reader["MessageText"].ToString()
                                });
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Chat Load Error: " + ex.Message);
            }

            return chatHistory;
        }
    }
}