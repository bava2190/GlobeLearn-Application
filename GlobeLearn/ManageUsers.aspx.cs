using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;

namespace GlobeLearn
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                btnUpdate.Enabled = false;
                btnDelete.Enabled = false;
            }
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtName.Text = GridView1.SelectedRow.Cells[2].Text;
            txtEmail.Text = GridView1.SelectedRow.Cells[3].Text;

            if (ddlRole.Items.FindByValue(GridView1.SelectedRow.Cells[4].Text) != null)
            {
                ddlRole.SelectedValue = GridView1.SelectedRow.Cells[4].Text;
            }

            lblMessage.Text = "User selected for Update/Delete.";
            lblMessage.ForeColor = System.Drawing.Color.Blue;

            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
            btnAdd.Enabled = false;
            txtEmail.Enabled = false; // Prevent Admin from changing the primary key during update
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            SqlDataSource1.Update();

            lblMessage.Text = "User updated successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;

            txtEmail.Text = "";
            txtName.Text = "";
            txtEmail.Enabled = true;

            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
            btnAdd.Enabled = true;

            GridView1.DataBind();
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (txtEmail.Text == Session["UserEmail"].ToString())
            {
                lblMessage.Text = "Error: You cannot delete your own account!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            SqlDataSource1.Delete();

            lblMessage.Text = "User deleted successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;

            txtEmail.Text = "";
            txtName.Text = "";
            txtEmail.Enabled = true;

            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
            btnAdd.Enabled = true;

            GridView1.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string name = txtName.Text.Trim();
            string role = ddlRole.SelectedValue;
            string avatarPath = "~/Avatars/default_avatar.png";

            // Assign a default password for admin-created accounts
            string defaultPassword = "Welcome@123";

            // Hash the password before sending it to SQL Server
            string hashedPassword = HashPassword(defaultPassword);

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(name))
            {
                lblMessage.Text = "Please fill in Email and Name to add a user.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;
            string query = "INSERT INTO Users (Email, Name, PasswordHash, Role, AvatarPath) VALUES (@Email, @Name, @Password, @Role, @AvatarPath)";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand comm = new SqlCommand(query, conn))
                {
                    conn.Open();
                    comm.Parameters.AddWithValue("@Email", email);
                    comm.Parameters.AddWithValue("@Name", name);
                    comm.Parameters.AddWithValue("@Password", hashedPassword); // Passes the secure hash string
                    comm.Parameters.AddWithValue("@Role", role);
                    comm.Parameters.AddWithValue("@AvatarPath", avatarPath);

                    try
                    {
                        int result = comm.ExecuteNonQuery();
                        if (result > 0)
                        {
                            lblMessage.Text = $"User added! Temporary password is: {defaultPassword}";
                            lblMessage.ForeColor = System.Drawing.Color.Green;

                            GridView1.DataBind();

                            txtEmail.Text = "";
                            txtName.Text = "";
                        }
                    }
                    catch (Exception)
                    {
                        lblMessage.Text = "Error adding user. (Does this email already exist?)";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            // Clear inputs
            txtEmail.Text = "";
            txtName.Text = "";
            ddlRole.SelectedIndex = 0;

            // Reset buttons
            btnAdd.Enabled = true;
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
            txtEmail.Enabled = true;

            // Clear message
            lblMessage.Text = "";

            // Clear GridView selection
            GridView1.SelectedIndex = -1;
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