using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace HospitalManagement.MyProject.Admin_Portal
{
    public partial class DoctorMaster : System.Web.UI.Page
    {
        private string connString = ConfigurationManager.ConnectionStrings["HospitalDBConn"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🛠️ FIXED: 'lblUserSession' वाली वो समस्या पैदा करने वाली लाइन यहाँ से पूरी तरह हटा दी गई है।
            // अब आपके सेशन और ऑथेंटिकेशन को Site.Master का 'EvaluateActiveSessionContext()' मेथड खुद हैंडल कर रहा है।
            if (!IsPostBack)
            {
                BindDoctorsGrid();
            }
        }

        private void BindDoctorsGrid()
        {
            string query = "SELECT DoctorID, DoctorName, Specialization, RegNumber, ConsultationFee FROM Doctors WHERE IsActive = 1 ORDER BY DoctorID DESC";
            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlDataAdapter da = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvDoctors.DataSource = dt;
                    gvDoctors.DataBind();
                }
            }
        }

        protected void btnSaveDoctor_Click(object sender, EventArgs e)
        {
            string name = txtDocName.Text.Trim();
            string spec = txtSpecialization.Text.Trim();
            string qual = txtQualification.Text.Trim();
            string reg = txtRegNum.Text.Trim();
            string feeStr = txtFee.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(spec) || string.IsNullOrEmpty(reg) || string.IsNullOrEmpty(feeStr))
            {
                InjectSweetAlert("error", "Validation Error", "Please fill in all mandatory fields.");
                return;
            }

            string query = "INSERT INTO Doctors (DoctorName, Specialization, Qualification, RegNumber, ConsultationFee) VALUES (@Name, @Spec, @Qual, @Reg, @Fee)";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Spec", spec);
                    cmd.Parameters.AddWithValue("@Qual", string.IsNullOrEmpty(qual) ? (object)DBNull.Value : qual);
                    cmd.Parameters.AddWithValue("@Reg", reg);
                    cmd.Parameters.AddWithValue("@Fee", Convert.ToDecimal(feeStr));

                    try
                    {
                        conn.Open();
                        cmd.ExecuteNonQuery();
                        InjectSweetAlert("success", "Doctor Onboarded", "Clinician profile registered successfully!");

                        // Form Clear & Grid Refresh Pipeline
                        txtDocName.Text = txtSpecialization.Text = txtQualification.Text = txtRegNum.Text = txtFee.Text = string.Empty;
                        BindDoctorsGrid();
                    }
                    catch (SqlException ex)
                    {
                        if (ex.Number == 2627)
                            InjectSweetAlert("warning", "Duplicate Entry", "This MCI Registration Number already exists.");
                        else
                            InjectSweetAlert("error", "Database Error", ex.Message.Replace("'", "\\'"));
                    }
                }
            }
        }

        private void InjectSweetAlert(string type, string title, string message)
        {
            string script = $"window.triggerAlert('{type}', '{title}', '{message}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "PopupAlertEngine", script, true);
        }
    }
}