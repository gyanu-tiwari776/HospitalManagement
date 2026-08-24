using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HospitalManagement
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetNoStore();

            if (!IsPostBack)
            {
                EvaluateActiveSessionContext();
            }
        }

        // 🔥 FIX: यह नया फंक्शन किसी भी प्लेसहोल्डर को अंदर तक जाकर ढूँढ निकालेगा 🔥
        private Control FindControlRecursive(Control rootControl, string controlID)
        {
            if (rootControl.ID == controlID) return rootControl;
            foreach (Control controlToSearch in rootControl.Controls)
            {
                Control controlToReturn = FindControlRecursive(controlToSearch, controlID);
                if (controlToReturn != null) return controlToReturn;
            }
            return null;
        }

        private void EvaluateActiveSessionContext()
        {
            string currentPath = Request.Url.AbsolutePath.ToLower();

            // 1. हेडर कंट्रोल्स ढूँढना
            PlaceHolder phGuestNav = (PlaceHolder)FindControlRecursive(this, "phGuestNav");
            PlaceHolder phAuthNav = (PlaceHolder)FindControlRecursive(this, "phAuthNav");
            Label lblUserBadge = (Label)FindControlRecursive(this, "lblUserBadge");

            PlaceHolder phDoctor = (PlaceHolder)FindControlRecursive(this, "phDoctor");
            PlaceHolder phNurse = (PlaceHolder)FindControlRecursive(this, "phNurse");
            PlaceHolder phLab = (PlaceHolder)FindControlRecursive(this, "phLab");
            PlaceHolder phPharmacy = (PlaceHolder)FindControlRecursive(this, "phPharmacy");
            PlaceHolder phBillingDesk = (PlaceHolder)FindControlRecursive(this, "phBillingDesk");
            PlaceHolder phSuperAdmin = (PlaceHolder)FindControlRecursive(this, "phSuperAdmin");

            // 2. साइडबार कंट्रोल्स ढूँढना (अब कोई भी कंट्रोल गायब नहीं होगा)
            PlaceHolder phSidebarContainer = (PlaceHolder)FindControlRecursive(this, "phSidebarContainer");
            PlaceHolder phSideDoctor = (PlaceHolder)FindControlRecursive(this, "phSideDoctor");
            PlaceHolder phSideNurse = (PlaceHolder)FindControlRecursive(this, "phSideNurse");
            PlaceHolder phSideLab = (PlaceHolder)FindControlRecursive(this, "phSideLab");
            PlaceHolder phSidePharmacy = (PlaceHolder)FindControlRecursive(this, "phSidePharmacy");
            PlaceHolder phSideBillingDesk = (PlaceHolder)FindControlRecursive(this, "phSideBillingDesk");
            PlaceHolder phSideSuperAdmin = (PlaceHolder)FindControlRecursive(this, "phSideSuperAdmin");

            if (phGuestNav == null || phAuthNav == null) return;

            // सबसे पहले सबको छुपा दें
            if (phSidebarContainer != null) phSidebarContainer.Visible = false;
            if (phDoctor != null) phDoctor.Visible = false;
            if (phNurse != null) phNurse.Visible = false;
            if (phLab != null) phLab.Visible = false;
            if (phPharmacy != null) phPharmacy.Visible = false;
            if (phBillingDesk != null) phBillingDesk.Visible = false;
            if (phSuperAdmin != null) phSuperAdmin.Visible = false;

            if (phSideDoctor != null) phSideDoctor.Visible = false;
            if (phSideNurse != null) phSideNurse.Visible = false;
            if (phSideLab != null) phSideLab.Visible = false;
            if (phSidePharmacy != null) phSidePharmacy.Visible = false;
            if (phSideBillingDesk != null) phSideBillingDesk.Visible = false;
            if (phSideSuperAdmin != null) phSideSuperAdmin.Visible = false;

            if (Session["LoggedUser"] != null && Session["UserRole"] != null)
            {
                string username = Session["LoggedUser"].ToString();
                string userRole = Session["UserRole"].ToString().Trim();

                phGuestNav.Visible = false;
                phAuthNav.Visible = true;

                if (lblUserBadge != null)
                {
                    lblUserBadge.Text = $"{username} ({userRole})";
                }

                if (userRole.Equals("Patient", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = false;
                    if (currentPath.Contains("/admin_portal/")) Response.Redirect("~/MyProject/UI_Public/Home.aspx");
                    return;
                }

                // 🎯 रोल के हिसाब से मेनू को चालू करना
                if (userRole.Equals("Admin", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = true;
                    if (phSuperAdmin != null) phSuperAdmin.Visible = true;
                    if (phSideSuperAdmin != null) phSideSuperAdmin.Visible = true;
                }
                else if (userRole.Equals("Doctor", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = true;
                    if (phDoctor != null) phDoctor.Visible = true;
                    if (phSideDoctor != null) phSideDoctor.Visible = true;
                }
                else if (userRole.Equals("Nurse", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = true;
                    if (phNurse != null) phNurse.Visible = true;
                    if (phSideNurse != null) phSideNurse.Visible = true;
                }
                else if (userRole.Equals("Lab Technician", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = true;
                    if (phLab != null) phLab.Visible = true;
                    if (phSideLab != null) phSideLab.Visible = true;
                }
                else if (userRole.Equals("Pharmacist", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = true;
                    if (phPharmacy != null) phPharmacy.Visible = true;
                    if (phSidePharmacy != null) phSidePharmacy.Visible = true;
                }
                else if (userRole.Equals("Receptionist", StringComparison.OrdinalIgnoreCase) ||
                         userRole.Equals("Accountant", StringComparison.OrdinalIgnoreCase))
                {
                    if (phSidebarContainer != null) phSidebarContainer.Visible = true;
                    if (phBillingDesk != null) phBillingDesk.Visible = true;
                    if (phSideBillingDesk != null) phSideBillingDesk.Visible = true;
                }
            }
            else
            {
                phGuestNav.Visible = true;
                phAuthNav.Visible = false;
                if (phSidebarContainer != null) phSidebarContainer.Visible = false;

                if (currentPath.Contains("/admin_portal/") || currentPath.Contains("/user_portal/"))
                {
                    Response.Redirect("~/MyProject/UI_Public/Login.aspx");
                }
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Session.RemoveAll();

            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-24);
            }

            Response.Redirect("~/MyProject/UI_Public/Login.aspx");
        }
    }
}