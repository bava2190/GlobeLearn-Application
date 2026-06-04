using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;

namespace GlobeLearn
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Hash the typed password
            string hashedInputPassword = HashPassword(password);

            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

            string query = "SELECT Name, Role, AvatarPath FROM Users WHERE Email=@email AND PasswordHash=@password";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand comm = new SqlCommand(query, conn))
                {
                    conn.Open();
                    comm.Parameters.AddWithValue("@email", email);
                    comm.Parameters.AddWithValue("@password", hashedInputPassword);

                    SqlDataReader reader = comm.ExecuteReader();

                    if (reader.Read())
                    {
                        string userRole = reader["Role"].ToString();

                        Session["UserEmail"] = email;
                        Session["UserRole"] = userRole;
                        Session["UserName"] = reader["Name"].ToString();

                        if (reader["AvatarPath"] != DBNull.Value && !string.IsNullOrEmpty(reader["AvatarPath"].ToString()))
                        {
                            Session["AvatarPath"] = reader["AvatarPath"].ToString();
                        }
                        else
                        {
                            Session["AvatarPath"] = "~/Images/Avatars/default_avatar.png";
                        }

                        if (userRole == "Admin")
                        {
                            Response.Redirect("AdminDashboard.aspx");
                        }
                        else
                        {
                            Response.Redirect("MemberDashboard.aspx");
                        }
                    }
                    else
                    {
                        lblLoginError.Text = "Invalid credentials. Please try again.";
                    }

                    reader.Close();
                }
                conn.Close();
                conn.Dispose();
            }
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