using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace GlobeLearn
{
    public partial class MyFavorites : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null) Response.Redirect("Login.aspx");

            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Joins based on your finalized ERD schema
                string sql = "SELECT u.Name as UserName, p.Message, f.SavedAt FROM Favourites f " +
                             "JOIN ForumPosts p ON f.PostId = p.PostId " +
                             "JOIN Users u ON p.UserId = u.UserId " +
                             "WHERE f.UserId = (SELECT UserId FROM Users WHERE Email = @Email) " +
                             "ORDER BY f.SavedAt DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                da.SelectCommand.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvFavorites.DataSource = dt;
                gvFavorites.DataBind();
            }
        }
    }
}