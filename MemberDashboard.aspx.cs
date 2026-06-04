using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

namespace GlobeLearn
{
    public partial class MemberDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Security Check
            if (Session["UserEmail"] == null || Session["UserRole"]?.ToString() != "Member")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadUserData();
            }
        }

        private void LoadUserData()
        {
            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT Name, AvatarPath FROM Users WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    string name = reader["Name"].ToString();
                    string avatar = reader["AvatarPath"].ToString();

                    // Update UI elements
                    lblUserName.Text = name;
                    txtUpdateName.Text = name;

                    string finalAvatarPath = string.IsNullOrEmpty(avatar) ? "~/Avatars/default_avatar.png" : avatar;
                    imgAvatarHeader.ImageUrl = finalAvatarPath;
                }
            }
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            // Safety Check: Stop if validation (like passwords matching) fails
            if (!Page.IsValid)
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;
            string avatarPath = imgAvatarHeader.ImageUrl;

            // 1. Handle File Upload (Avatar)
            if (fuMemberAvatar.HasFile)
            {
                try
                {
                    string fileName = Path.GetFileName(fuMemberAvatar.FileName);
                    string folderPath = Server.MapPath("~/Avatars/");

                    if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                    fuMemberAvatar.SaveAs(folderPath + fileName);
                    avatarPath = "~/Avatars/" + fileName;
                }
                catch (Exception ex)
                {
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                    lblStatus.Text = "Upload error: " + ex.Message;
                    return;
                }
            }

            // 2. Check if password is being changed
            bool isChangingPassword = !string.IsNullOrEmpty(txtNewPassword.Text);

            // 3. Update Database
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Start the query string
                string sql = "UPDATE Users SET Name = @Name, AvatarPath = @Avatar";

                if (isChangingPassword)
                {
                    // Add password field if user provided a new one
                    sql += ", PasswordHash = @Password"; 
                }

                sql += " WHERE Email = @Email";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Name", txtUpdateName.Text.Trim());
                cmd.Parameters.AddWithValue("@Avatar", avatarPath);
                cmd.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());

                if (isChangingPassword)
                {
                    cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text);
                }

                conn.Open();
                cmd.ExecuteNonQuery();

                // 4. Update the Session so the Master Page displays the new name immediately
                Session["UserName"] = txtUpdateName.Text.Trim();

                lblStatus.ForeColor = System.Drawing.Color.Green;
                lblStatus.Text = "Success! Profile updated.";

                // Clear the password boxes for security
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";

                // Refresh the displayed data
                LoadUserData();
            }
        }
    protected void lnkTakeQuizDashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("DiscoverCourses.aspx");
        } 
    }
} 