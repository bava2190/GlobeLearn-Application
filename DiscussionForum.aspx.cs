using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace GlobeLearn
{
    public partial class DiscussionForum : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null) Response.Redirect("Login.aspx");
            if (!IsPostBack) { LoadForumPosts(); LoadFavoritesSidebar(); }
        }

        private void LoadForumPosts()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT p.*, u.Name as UserName FROM ForumPosts p JOIN Users u ON p.UserId = u.UserId ORDER BY p.Timestamp DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable(); da.Fill(dt);
                rptForum.DataSource = dt; rptForum.DataBind();
            }
        }

        private void LoadFavoritesSidebar()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT p.PostId, CAST(p.Message AS NVARCHAR(MAX)) as Message 
                               FROM Favourites f 
                               JOIN ForumPosts p ON f.PostId = p.PostId 
                               WHERE f.UserId = (SELECT UserId FROM Users WHERE Email=@Email) 
                               GROUP BY p.PostId, CAST(p.Message AS NVARCHAR(MAX))
                               ORDER BY p.PostId DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                da.SelectCommand.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());
                DataTable dt = new DataTable(); da.Fill(dt);
                rptFavoritesSidebar.DataSource = dt; rptFavoritesSidebar.DataBind();
            }
        }

        protected void btnSubmitPost_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtForumMsg.Text)) return;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "INSERT INTO ForumPosts (UserId, CountryId, Message) VALUES ((SELECT UserId FROM Users WHERE Email=@Email), 1, @Msg)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());
                cmd.Parameters.AddWithValue("@Msg", txtForumMsg.Text.Trim());
                conn.Open(); cmd.ExecuteNonQuery();
            }
            txtForumMsg.Text = ""; LoadForumPosts();
        }

        protected void rptForum_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string email = Session["UserEmail"].ToString();
            int id = Convert.ToInt32(e.CommandArgument);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                if (e.CommandName == "Favorite")
                {
                    string sql = "IF NOT EXISTS (SELECT 1 FROM Favourites WHERE PostId=@PID AND UserId=(SELECT UserId FROM Users WHERE Email=@E)) " +
                                 "INSERT INTO Favourites (UserId, PostId) SELECT UserId, @PID FROM Users WHERE Email=@E";
                    new SqlCommand(sql, conn) { Parameters = { new SqlParameter("@PID", id), new SqlParameter("@E", email) } }.ExecuteNonQuery();
                    LoadFavoritesSidebar();
                }
                else if (e.CommandName == "UpdatePost")
                {
                    string newMsg = ((TextBox)e.Item.FindControl("txtEditMsg")).Text;
                    new SqlCommand("UPDATE ForumPosts SET Message=@M, EditedAt=GETDATE() WHERE PostId=@PID", conn) { Parameters = { new SqlParameter("@M", newMsg), new SqlParameter("@PID", id) } }.ExecuteNonQuery();
                }
                else if (e.CommandName == "DeletePost")
                {
                    new SqlCommand("DELETE FROM ForumComments WHERE PostId=@PID; DELETE FROM Favourites WHERE PostId=@PID; DELETE FROM ForumPosts WHERE PostId=@PID;", conn) { Parameters = { new SqlParameter("@PID", id) } }.ExecuteNonQuery();
                    LoadFavoritesSidebar();
                }
                else if (e.CommandName == "AddComment")
                {
                    string cText = ((TextBox)e.Item.FindControl("txtNewComment")).Text;
                    if (!string.IsNullOrWhiteSpace(cText))
                    {
                        string sql = "INSERT INTO ForumComments (PostId, UserId, CommentText, Rating) SELECT @PID, UserId, @T, 0 FROM Users WHERE Email=@E";
                        new SqlCommand(sql, conn) { Parameters = { new SqlParameter("@PID", id), new SqlParameter("@T", cText), new SqlParameter("@E", email) } }.ExecuteNonQuery();
                    }
                }
            }
            LoadForumPosts();
        }

        // Handles child comments actions (Update and Delete) within the nested structure safely
        protected void rptComments_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int cid = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                if (e.CommandName == "UpdateComment")
                {
                    string newCommentText = ((TextBox)e.Item.FindControl("txtEditCommentMsg")).Text;
                    new SqlCommand("UPDATE ForumComments SET CommentText=@T, EditedAt=GETDATE() WHERE CommentId=@CID", conn) { Parameters = { new SqlParameter("@T", newCommentText), new SqlParameter("@CID", cid) } }.ExecuteNonQuery();
                }
                else if (e.CommandName == "DeleteComment")
                {
                    new SqlCommand("DELETE FROM ForumComments WHERE CommentId=@CID", conn) { Parameters = { new SqlParameter("@CID", cid) } }.ExecuteNonQuery();
                }
            }
            LoadForumPosts(); // Forces absolute parent container rebind to sync newly edited visual text instantly
        }

        // Direct Command Router: Ensures arrow calculations process instantly across all rows without getting lost
        protected void lnkRate_Command(object sender, CommandEventArgs e)
        {
            int cid = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                if (e.CommandName == "RateCUp")
                {
                    new SqlCommand("UPDATE ForumComments SET Rating += 1 WHERE CommentId=@CID", conn) { Parameters = { new SqlParameter("@CID", cid) } }.ExecuteNonQuery();
                }
                else if (e.CommandName == "RateCDown")
                {
                    new SqlCommand("UPDATE ForumComments SET Rating -= 1 WHERE CommentId=@CID AND Rating > 0", conn) { Parameters = { new SqlParameter("@CID", cid) } }.ExecuteNonQuery();
                }
            }
            LoadForumPosts(); // Refreshes page state right away to showcase incremental metrics change
        }

        protected void rptFavoritesSidebar_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Unfavorite")
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "DELETE FROM Favourites WHERE PostId=@PID AND UserId=(SELECT UserId FROM Users WHERE Email=@Email)";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@PID", e.CommandArgument);
                    cmd.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadFavoritesSidebar();
            }
        }

        protected void rptForum_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;

                bool isAdmin = IsAdmin();
                bool isOwner = row["UserName"].ToString() == GetCurrentUserName();

                ((LinkButton)e.Item.FindControl("btnDeletePost")).Visible = isAdmin || isOwner;
                ((LinkButton)e.Item.FindControl("btnShowEdit")).Visible = isOwner;

                Repeater rptC = (Repeater)e.Item.FindControl("rptComments");

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = "SELECT c.*, u.Name as UserName FROM ForumComments c JOIN Users u ON c.UserId = u.UserId WHERE c.PostId = @PID ORDER BY c.Timestamp ASC";
                    SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                    da.SelectCommand.Parameters.AddWithValue("@PID", row["PostId"]);
                    DataTable dt = new DataTable(); da.Fill(dt);
                    rptC.DataSource = dt; rptC.DataBind();
                }
            }
        }

        public string GetCurrentUserName()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT Name FROM Users WHERE Email=@E", conn);
                cmd.Parameters.AddWithValue("@E", Session["UserEmail"].ToString());
                conn.Open(); return cmd.ExecuteScalar()?.ToString();
            }
        }

        public bool IsAdmin()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT Role FROM Users WHERE Email=@E", conn);
                cmd.Parameters.AddWithValue("@E", Session["UserEmail"].ToString());
                conn.Open(); return cmd.ExecuteScalar()?.ToString() == "Admin";
            }
        }
    }
}