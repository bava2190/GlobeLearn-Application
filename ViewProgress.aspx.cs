using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace GlobeLearn
{
    public partial class ViewProgress : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserProgressGrid();
            }
        }

        private void LoadUserProgressGrid()
        {
            string userEmail = Session["UserEmail"].ToString();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                
                string query = @"
                    SELECT c.Name AS CountryName, p.Status, p.LastUpdated, p.QuizAttempts 
                    FROM Progress p
                    INNER JOIN Countries c ON p.CountryID = c.CountryID
                    INNER JOIN Users u ON p.UserID = u.UserId
                    WHERE u.Email = @Email";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", userEmail);
                    DataTable dt = new DataTable();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        conn.Open();
                        da.Fill(dt);
                    }

                    
                    gvUserProgress.DataSource = dt;
                    gvUserProgress.DataBind();
                }
            }
        }
    }
}