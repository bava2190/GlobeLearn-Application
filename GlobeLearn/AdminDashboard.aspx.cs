using System;
using System.IO;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace GlobeLearn
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Security Check
            if (Session["UserEmail"] == null || Session["UserRole"]?.ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadAdminData();
            }
        }

        private void LoadAdminData()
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

                    // Fill in the UI
                    lblAdminName.Text = name;
                    txtUpdateName.Text = name;

                    // Set Avatar
                    string finalAvatarPath = string.IsNullOrEmpty(avatar) ? "~/Avatars/default_avatar.png" : avatar;
                    imgAdminAvatar.ImageUrl = finalAvatarPath;
                }
            }
        }

        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;
            string avatarPath = imgAdminAvatar.ImageUrl;

            // 1. Handle File Upload (Avatar)
            if (fuAdminAvatar.HasFile)
            {
                try
                {
                    string fileName = Path.GetFileName(fuAdminAvatar.FileName);
                    string folderPath = Server.MapPath("~/Avatars/");

                    if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                    fuAdminAvatar.SaveAs(folderPath + fileName);
                    avatarPath = "~/Avatars/" + fileName;
                }
                catch (Exception ex)
                {
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                    lblStatus.Text = "Upload error: " + ex.Message;
                    return;
                }
            }

            // 2. Check if the admin typed a new password
            bool isChangingPassword = !string.IsNullOrEmpty(txtNewPassword.Text);

            // 3. Update Database
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Users SET Name = @Name, AvatarPath = @Avatar";

                if (isChangingPassword)
                {
                    sql += ", Password = @Password";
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

                // Update Session so the Navigation bar updates instantly
                Session["UserName"] = txtUpdateName.Text.Trim();

                lblStatus.ForeColor = System.Drawing.Color.Green;
                lblStatus.Text = "Success! Admin profile updated.";

                // Clear passwords 
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";

                // Refresh UI
                LoadAdminData();
            }
        }
    }
}