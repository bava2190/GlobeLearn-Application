using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace GlobeLearn
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Only run if a user is logged in
            if (Session["UserEmail"] != null)
            {
                if (!IsPostBack)
                {
                    SetAdminVisibility();
                }
            }
        }

        private void SetAdminVisibility()
        {
            // Requirement: Authorization logic for Administrator module
            if (Session["UserRole"] != null && Session["UserRole"].ToString() == "Admin")
            {
                // This looks for the <li> in your Site.Master with id="adminLink"
                var adminLink = (System.Web.UI.HtmlControls.HtmlGenericControl)FindControl("adminLink");
                if (adminLink != null)
                {
                    adminLink.Visible = true;
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Standard logout logic as seen in your original file
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}