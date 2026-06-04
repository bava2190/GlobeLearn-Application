using System;
using System.Data.SqlClient;
using System.Configuration;

namespace GlobeLearn
{
    public partial class CountryDetails : System.Web.UI.Page
    {
        // Connection string from Web.config
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only logged-in Members can view country details (Lab 6 pattern)
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Member")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                // Read the ?id= querystring parameter
                string idParam = Request.QueryString["id"];
                int countryId;

                if (!int.TryParse(idParam, out countryId))
                {
                    // Invalid or missing id – show error
                    pnlDetails.Visible = false;
                    lblNotFound.Visible = true;
                    return;
                }

                LoadCountry(countryId);
            }
        }

        // Load and display country data
        private void LoadCountry(int countryId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Countries WHERE CountryId = @id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", countryId);
                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    // Update browser tab title
                    Page.Title = reader["Name"].ToString() + " – GlobeLearn";

                    litName.Text = reader["Name"].ToString();

                    litRegion.Text = string.IsNullOrEmpty(reader["Region"].ToString())
                        ? "N/A" : reader["Region"].ToString();

                    litLanguage.Text = string.IsNullOrEmpty(reader["Language"].ToString())
                        ? "N/A" : reader["Language"].ToString();

                    litCurrency.Text = string.IsNullOrEmpty(reader["Currency"].ToString())
                        ? "N/A" : reader["Currency"].ToString();

                    litDescription.Text = string.IsNullOrEmpty(reader["Description"].ToString())
                        ? "No description available yet." : reader["Description"].ToString();

                    litEtiquette.Text = string.IsNullOrEmpty(reader["Etiquette"].ToString())
                        ? "No etiquette information available yet." : reader["Etiquette"].ToString();

                    litCapital.Text = string.IsNullOrEmpty(reader["Capital"].ToString())
                        ? "N/A" : reader["Capital"].ToString();

                    litGreetingStyle.Text = string.IsNullOrEmpty(reader["GreetingStyle"].ToString())
                        ? "No greeting style information available yet." : reader["GreetingStyle"].ToString();

                    litFamousAttraction.Text = string.IsNullOrEmpty(reader["FamousAttraction"].ToString())
                        ? "No attraction information available yet." : reader["FamousAttraction"].ToString();

                    // Flag image – fall back to placeholder if none set
                    string flagPath = reader["FlagImageURL"].ToString();
                    imgFlag.ImageUrl = string.IsNullOrEmpty(flagPath)
                        ? "~/Images/UI/globe_placeholder.png"
                        : flagPath;
                }
                else
                {
                    // Country ID not found in DB
                    pnlDetails.Visible = false;
                    lblNotFound.Visible = true;
                }

                reader.Close();
            }
        }
        protected void btnStartQuiz_Click(object sender, EventArgs e)
        {
            string idParam = Request.QueryString["id"];
            int countryId;

            // Automatically intercepts what country they are reading and launches its matching questions
            if (int.TryParse(idParam, out countryId))
            {
                Response.Redirect("TakeQuiz.aspx?CountryID=" + countryId);
            }
            else
            {
                Response.Redirect("DiscoverCourses.aspx");
            }
        }
    }
}