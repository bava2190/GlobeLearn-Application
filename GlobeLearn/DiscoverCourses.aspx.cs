using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace GlobeLearn
{
    public partial class DiscoverCourses : System.Web.UI.Page
    {
        // Connection string from Web.config
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only logged-in Members can access this page (Lab 6 pattern)
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Member")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindCountries(null);   // load all countries on first visit
            }
        }

        // ── Bind Repeater ─────────────────────────────────────────────────
        // Pass a search keyword to filter; null = show all
        private void BindCountries(string keyword)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd;

                if (string.IsNullOrEmpty(keyword))
                {
                    // Show all countries
                    string query = "SELECT CountryId, Name, Region, FlagImageURL FROM Countries ORDER BY Name";
                    cmd = new SqlCommand(query, conn);
                }
                else
                {
                    // Filter by name OR region (LIKE search)
                    string query = @"SELECT CountryId, Name, Region, FlagImageURL
                                     FROM Countries
                                     WHERE Name LIKE @kw OR Region LIKE @kw
                                     ORDER BY Name";
                    cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@kw", "%" + keyword + "%");
                }

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptCountries.DataSource = dt;
                rptCountries.DataBind();

                // Show "no results" message if empty
                lblNoResults.Visible = (dt.Rows.Count == 0);
            }
        }

        // ── Search button ─────────────────────────────────────────────────
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindCountries(txtSearch.Text.Trim());
        }

        // ── Show All button ───────────────────────────────────────────────
        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            BindCountries(null);
        }
    }
}
