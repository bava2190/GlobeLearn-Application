using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;
using System.Web.UI.WebControls;

namespace GlobeLearn
{
    public partial class ManageCountries : System.Web.UI.Page
    {
        // Connection string from Web.config
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Redirect to login if not Admin
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                btnUpdate.Enabled = false;
                btnDelete.Enabled = false;
                BindGrid();
            }
        }

        // Bind GridView
        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT CountryId, Name, Region, Language, Currency, FlagImageURL FROM Countries ORDER BY Name";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvCountries.DataSource = dt;
                gvCountries.DataBind();
            }
        }

        // Clear form back to Add-mode
        private void ClearForm()
        {
            hfCountryId.Value = "0";
            txtName.Text = "";
            txtRegion.Text = "";
            txtLanguage.Text = "";
            txtCurrency.Text = "";
            txtDescription.Text = "";
            txtEtiquette.Text = "";
            txtCapital.Text = "";
            txtFamousAttraction.Text = "";
            txtGreetingStyle.Text = "";
            imgFlagPreview.Visible = false;
            lblCurrentImage.Text = "";
            btnAdd.Enabled = true;
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
        }

        // Select a row --> populate form for Edit/Delete
        protected void gvCountries_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Read CountryId from the grid (column index 1)
            int countryId = int.Parse(gvCountries.SelectedRow.Cells[1].Text);
            hfCountryId.Value = countryId.ToString();

            // Load full record from DB 
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Countries WHERE CountryId = @id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", countryId);
                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtName.Text = reader["Name"].ToString();
                    txtRegion.Text = reader["Region"].ToString();
                    txtLanguage.Text = reader["Language"].ToString();
                    txtCurrency.Text = reader["Currency"].ToString();
                    txtDescription.Text = reader["Description"].ToString();
                    txtEtiquette.Text = reader["Etiquette"].ToString();
                    txtCapital.Text = reader["Capital"].ToString();
                    txtFamousAttraction.Text = reader["FamousAttraction"].ToString();
                    txtGreetingStyle.Text = reader["GreetingStyle"].ToString();

                    string flagPath = reader["FlagImageURL"].ToString();
                    if (!string.IsNullOrEmpty(flagPath))
                    {
                        imgFlagPreview.ImageUrl = flagPath;
                        imgFlagPreview.Visible = true;
                        lblCurrentImage.Text = " Current: " + Path.GetFileName(flagPath);
                    }
                    else
                    {
                        imgFlagPreview.Visible = false;
                        lblCurrentImage.Text = " No image set.";
                    }
                }
                reader.Close();
            }

            lblMessage.Text = "Country selected. Edit fields then click UPDATE, or click DELETE.";
            lblMessage.ForeColor = System.Drawing.Color.Blue;

            btnAdd.Enabled = false;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
        }

        // Handle flag image upload
        // Returns the saved virtual path, or null if no file was uploaded
        private string SaveFlagImage(string countryName)
        {
            if (fuFlag.HasFile)
            {
                string ext = Path.GetExtension(fuFlag.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".gif" || ext == ".webp")
                {
                    // Build a clean filename:  Japan_flag.jpg
                    string safeName = countryName.Replace(" ", "_").Replace("/", "_");
                    string fileName = safeName + "_flag" + ext;
                    string savePath = Server.MapPath("~/Images/Countries/" + fileName);
                    fuFlag.SaveAs(savePath);
                    return "~/Images/Countries/" + fileName;
                }
                else
                {
                    lblMessage.Text = "Invalid image format. Use JPG, PNG, GIF or WEBP.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
            return null;  // no file uploaded – keep existing
        }

        // ADD
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string region = txtRegion.Text.Trim();
            string language = txtLanguage.Text.Trim();
            string currency = txtCurrency.Text.Trim();
            string description = txtDescription.Text.Trim();
            string etiquette = txtEtiquette.Text.Trim();
            string capital = txtCapital.Text.Trim();
            string famousAttraction = txtFamousAttraction.Text.Trim();
            string greetingStyle = txtGreetingStyle.Text.Trim();
            string flagPath = SaveFlagImage(name);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Countries
                                 (Name, Region, Language, Currency, Description, Etiquette,
                                  Capital, FamousAttraction, GreetingStyle, FlagImageURL, CreatedAt)
                                 VALUES (@Name, @Region, @Language, @Currency, @Description, @Etiquette,
                                         @Capital, @FamousAttraction, @GreetingStyle, @FlagImageURL, GETDATE())";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Region", string.IsNullOrEmpty(region) ? (object)DBNull.Value : region);
                cmd.Parameters.AddWithValue("@Language", string.IsNullOrEmpty(language) ? (object)DBNull.Value : language);
                cmd.Parameters.AddWithValue("@Currency", string.IsNullOrEmpty(currency) ? (object)DBNull.Value : currency);
                cmd.Parameters.AddWithValue("@Description", string.IsNullOrEmpty(description) ? (object)DBNull.Value : description);
                cmd.Parameters.AddWithValue("@Etiquette", string.IsNullOrEmpty(etiquette) ? (object)DBNull.Value : etiquette);
                cmd.Parameters.AddWithValue("@Capital", string.IsNullOrEmpty(capital) ? (object)DBNull.Value : capital);
                cmd.Parameters.AddWithValue("@FamousAttraction", string.IsNullOrEmpty(famousAttraction) ? (object)DBNull.Value : famousAttraction);
                cmd.Parameters.AddWithValue("@GreetingStyle", string.IsNullOrEmpty(greetingStyle) ? (object)DBNull.Value : greetingStyle);
                cmd.Parameters.AddWithValue("@FlagImageURL", flagPath == null ? (object)DBNull.Value : (object)flagPath);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMessage.Text = "Country added successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    ClearForm();
                    BindGrid();
                }
                catch (Exception)
                {
                    lblMessage.Text = "Error adding country. Please check the details and try again.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        // UPDATE
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int countryId = int.Parse(hfCountryId.Value);
            string name = txtName.Text.Trim();
            string flagPath = SaveFlagImage(name);   // null = keep existing image

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Build query conditionally: only update FlagImageURL if a new image was uploaded
                string query;
                if (flagPath != null)
                {
                    query = @"UPDATE Countries
                              SET Name=@Name, Region=@Region, Language=@Language,
                                  Currency=@Currency, Description=@Description,
                                  Etiquette=@Etiquette, Capital=@Capital,
                                  FamousAttraction=@FamousAttraction, GreetingStyle=@GreetingStyle,
                                  FlagImageURL=@FlagImageURL
                              WHERE CountryId=@Id";
                }
                else
                {
                    query = @"UPDATE Countries
                              SET Name=@Name, Region=@Region, Language=@Language,
                                  Currency=@Currency, Description=@Description,
                                  Etiquette=@Etiquette, Capital=@Capital,
                                  FamousAttraction=@FamousAttraction, GreetingStyle=@GreetingStyle
                              WHERE CountryId=@Id";
                }

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Region", txtRegion.Text.Trim());
                cmd.Parameters.AddWithValue("@Language", txtLanguage.Text.Trim());
                cmd.Parameters.AddWithValue("@Currency", txtCurrency.Text.Trim());
                cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                cmd.Parameters.AddWithValue("@Etiquette", txtEtiquette.Text.Trim());
                cmd.Parameters.AddWithValue("@Capital", txtCapital.Text.Trim());
                cmd.Parameters.AddWithValue("@FamousAttraction", txtFamousAttraction.Text.Trim());
                cmd.Parameters.AddWithValue("@GreetingStyle", txtGreetingStyle.Text.Trim());
                cmd.Parameters.AddWithValue("@Id", countryId);
                if (flagPath != null)
                    cmd.Parameters.AddWithValue("@FlagImageURL", flagPath);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMessage.Text = "Country updated successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    ClearForm();
                    BindGrid();
                }
                catch (Exception)
                {
                    lblMessage.Text = "Error updating country. Please try again.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        // DELETE
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            int countryId = int.Parse(hfCountryId.Value);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Countries WHERE CountryId = @Id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Id", countryId);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMessage.Text = "Country deleted successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    ClearForm();
                    BindGrid();
                }
                catch (Exception)
                {
                    lblMessage.Text = "Error deleting country. It may have linked quizzes or forum posts.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        // CLEAR button
        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblMessage.Text = "";
        }
    }
}