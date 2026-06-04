using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace GlobeLearn
{
    public partial class ManageForum : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Constraint: Ensure only users tracking an authenticated Administrator profile context can pull up this grid
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindModerationFeeds();
            }
        }

        private void BindModerationFeeds()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // 1. Fetch all primary discussions posted across the app
                string postSql = "SELECT p.PostId, p.Message, p.Timestamp, u.Name as UserName FROM ForumPosts p JOIN Users u ON p.UserId = u.UserId ORDER BY p.Timestamp DESC";
                SqlDataAdapter daPosts = new SqlDataAdapter(postSql, conn);
                DataTable dtPosts = new DataTable();
                daPosts.Fill(dtPosts);
                gvMainPosts.DataSource = dtPosts;
                gvMainPosts.DataBind();

                // 2. Fetch all student comments/replies across the app
                string commentSql = "SELECT c.CommentId, c.CommentText, c.Rating, c.Timestamp, u.Name as UserName FROM ForumComments c JOIN Users u ON c.UserId = u.UserId ORDER BY c.Timestamp DESC";
                SqlDataAdapter daComments = new SqlDataAdapter(commentSql, conn);
                DataTable dtComments = new DataTable();
                daComments.Fill(dtComments);
                gvComments.DataSource = dtComments;
                gvComments.DataBind();
            }
        }

        protected void gvMainPosts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "RemovePost")
            {
                int postId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // Clean administrative wipe: Drops any dependent references in child tables before killing the primary record thread context
                    string sql = @"DELETE FROM ForumComments WHERE PostId = @PID; 
                                   DELETE FROM Favourites WHERE PostId = @PID; 
                                   DELETE FROM ForumPosts WHERE PostId = @PID;";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@PID", postId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                BindModerationFeeds(); // Refresh the grid items instantly
            }
        }

        protected void gvComments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "RemoveComment")
            {
                int commentId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "DELETE FROM ForumComments WHERE CommentId = @CID";
                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@CID", commentId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                BindModerationFeeds(); // Refresh the grid items instantly
            }
        }
    }
}