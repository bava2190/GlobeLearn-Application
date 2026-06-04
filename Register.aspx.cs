using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Security.Cryptography;
using System.Text;

namespace GlobeLearn
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Form.Enctype = "multipart/form-data";
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblError.Text = "";
            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

            // Start with the default avatar
            string avatarPath = "~/Avatars/default_avatar.png";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 1. Check for Duplicate Email 
                string checkSql = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                using (SqlCommand checkCmd = new SqlCommand(checkSql, conn))
                {
                    checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    if ((int)checkCmd.ExecuteScalar() > 0)
                    {
                        lblError.Text = "An account with this email already exists.";
                        return;
                    }
                }

                // 2. Handle Image Upload during registration
                if (fuAvatar.HasFile)
                {
                    try
                    {
                        string fileName = Path.GetFileName(fuAvatar.FileName);

                        // Saves the file into the project's Avatars folder
                        string folderPath = Server.MapPath("~/Avatars/");

                        // Create directory if it doesn't exist
                        if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                        fuAvatar.SaveAs(folderPath + fileName);
                        avatarPath = "~/Avatars/" + fileName;
                    }
                    catch (Exception ex)
                    {
                        lblError.Text = "Error uploading image: " + ex.Message;
                        return;
                    }
                }

                // Hash the user's chosen password
                string hashedPassword = HashPassword(txtPassword.Text.Trim());

                // 3. Insert user 
                string insertSql = "INSERT INTO Users (Name, Email, PasswordHash, Role, AvatarPath) " +
                                   "VALUES (@Name, @Email, @Password, 'Member', @Avatar)";

                using (SqlCommand cmd = new SqlCommand(insertSql, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", hashedPassword); 
                    cmd.Parameters.AddWithValue("@Avatar", avatarPath);

                    cmd.ExecuteNonQuery();
                }
            }

            // Redirect to login
            Response.Redirect("Login.aspx");
        }

        // SHA-256 Hashing helper method
        private string HashPassword(string password)
        {
            using (SHA256 sha256Hash = SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }
    }
}