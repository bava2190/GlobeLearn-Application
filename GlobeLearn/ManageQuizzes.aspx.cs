using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

namespace GlobeLearn
{
    public partial class ManageQuizzes : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindCountriesDropdown();
                BindQuestionsGrid();
            }
        }

        private void BindCountriesDropdown()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT CountryId, Name FROM Countries ORDER BY Name ASC";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    ddlCountry.DataSource = cmd.ExecuteReader();
                    ddlCountry.DataTextField = "Name";
                    ddlCountry.DataValueField = "CountryId";
                    ddlCountry.DataBind();
                }
            }
        }

        private void BindQuestionsGrid()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT q.QuestionId, c.Name as CountryName, CAST(q.QuestionText AS NVARCHAR(MAX)) as QuestionText, q.Difficulty FROM QuizQuestions q JOIN Countries c ON q.CountryId = c.CountryId ORDER BY q.QuestionId DESC";
                using (SqlDataAdapter da = new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvQuestions.DataSource = dt;
                    gvQuestions.DataBind();
                }
            }
        }

        protected void gvQuestions_SelectedIndexChanged(object sender, EventArgs e)
        {
            int questionId = Convert.ToInt32(gvQuestions.SelectedDataKey.Value);
            ViewState["SelectedQuestionId"] = questionId;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string qQuery = "SELECT CountryId, CAST(QuestionText AS NVARCHAR(MAX)) as QuestionText, Difficulty FROM QuizQuestions WHERE QuestionId = @QID";
                using (SqlCommand cmd = new SqlCommand(qQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@QID", questionId);
                    using (SqlDataReader rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            ddlCountry.SelectedValue = rdr["CountryId"].ToString();
                            ddlDifficulty.SelectedValue = rdr["Difficulty"].ToString();
                            txtQuestionText.Text = rdr["QuestionText"].ToString();
                        }
                    }
                }

               

                string optQuery = "SELECT OptionText, IsCorrect FROM QuizOptions WHERE QuestionId = @QID ORDER BY OptionId ASC";
                using (SqlCommand cmdOpt = new SqlCommand(optQuery, conn))
                {
                    cmdOpt.Parameters.AddWithValue("@QID", questionId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmdOpt))
                    {
                        DataTable dtOpts = new DataTable();
                        da.Fill(dtOpts);

                        if (dtOpts.Rows.Count >= 4)
                        {
                            txtOpt1.Text = dtOpts.Rows[0]["OptionText"].ToString();
                            rbOpt1.Checked = Convert.ToBoolean(dtOpts.Rows[0]["IsCorrect"]);

                            txtOpt2.Text = dtOpts.Rows[1]["OptionText"].ToString();
                            rbOpt2.Checked = Convert.ToBoolean(dtOpts.Rows[1]["IsCorrect"]);

                            txtOpt3.Text = dtOpts.Rows[2]["OptionText"].ToString();
                            rbOpt3.Checked = Convert.ToBoolean(dtOpts.Rows[2]["IsCorrect"]);

                            txtOpt4.Text = dtOpts.Rows[3]["OptionText"].ToString();
                            rbOpt4.Checked = Convert.ToBoolean(dtOpts.Rows[3]["IsCorrect"]);
                        }
                        else
                        {
                            txtOpt1.Text = txtOpt2.Text = txtOpt3.Text = txtOpt4.Text = "";
                            rbOpt1.Checked = true; rbOpt2.Checked = rbOpt3.Checked = rbOpt4.Checked = false;
                        }
                    }
                }
            }

            lblMessage.Text = "Question loaded successfully into configuration mode.";
            lblMessage.ForeColor = System.Drawing.Color.Blue;
            btnAdd.Enabled = false;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;

           
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!ValidateFormInput()) return;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    string qQuery = "INSERT INTO QuizQuestions (CountryId, QuestionText, Difficulty, CreatedAt) VALUES (@CID, @Text, @Diff, GETDATE()); SELECT SCOPE_IDENTITY();";
                    int newQuestionId = 0;

                    using (SqlCommand cmd = new SqlCommand(qQuery, conn, trans))
                    {
                        cmd.Parameters.AddWithValue("@CID", ddlCountry.SelectedValue);
                        cmd.Parameters.AddWithValue("@Text", txtQuestionText.Text.Trim());
                        cmd.Parameters.AddWithValue("@Diff", ddlDifficulty.SelectedValue);
                        newQuestionId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    string optQuery = "INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES (@QID, @OptText, @IsCorrect)";

                    InsertOptionHelper(conn, trans, optQuery, newQuestionId, txtOpt1.Text.Trim(), rbOpt1.Checked);
                    InsertOptionHelper(conn, trans, optQuery, newQuestionId, txtOpt2.Text.Trim(), rbOpt2.Checked);
                    InsertOptionHelper(conn, trans, optQuery, newQuestionId, txtOpt3.Text.Trim(), rbOpt3.Checked);
                    InsertOptionHelper(conn, trans, optQuery, newQuestionId, txtOpt4.Text.Trim(), rbOpt4.Checked);

                    trans.Commit();
                    lblMessage.Text = "New question deck segment successfully published!";
                    lblMessage.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00e676");
                    ClearFormFields();
                    BindQuestionsGrid();
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    lblMessage.Text = "Database failure rollback triggered: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedQuestionId"] == null)
            {
                lblMessage.Text = "Please choose a question from the active registry list first!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            if (!ValidateFormInput()) return;

            int questionId = (int)ViewState["SelectedQuestionId"];

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    string updateQ = "UPDATE QuizQuestions SET CountryId = @CID, QuestionText = @Text, Difficulty = @Diff WHERE QuestionId = @QID";
                    using (SqlCommand cmd = new SqlCommand(updateQ, conn, trans))
                    {
                        cmd.Parameters.AddWithValue("@CID", ddlCountry.SelectedValue);
                        cmd.Parameters.AddWithValue("@Text", txtQuestionText.Text.Trim());
                        cmd.Parameters.AddWithValue("@Diff", ddlDifficulty.SelectedValue);
                        cmd.Parameters.AddWithValue("@QID", questionId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteOpts = "DELETE FROM QuizOptions WHERE QuestionId = @QID";
                    using (SqlCommand cmdDel = new SqlCommand(deleteOpts, conn, trans))
                    {
                        cmdDel.Parameters.AddWithValue("@QID", questionId);
                        cmdDel.ExecuteNonQuery();
                    }

                    string insertOpt = "INSERT INTO QuizOptions (QuestionId, OptionText, IsCorrect) VALUES (@QID, @OptText, @IsCorrect)";
                    InsertOptionHelper(conn, trans, insertOpt, questionId, txtOpt1.Text.Trim(), rbOpt1.Checked);
                    InsertOptionHelper(conn, trans, insertOpt, questionId, txtOpt2.Text.Trim(), rbOpt2.Checked);
                    InsertOptionHelper(conn, trans, insertOpt, questionId, txtOpt3.Text.Trim(), rbOpt3.Checked);
                    InsertOptionHelper(conn, trans, insertOpt, questionId, txtOpt4.Text.Trim(), rbOpt4.Checked);

                    trans.Commit();
                    lblMessage.Text = "Question updated!";
                    lblMessage.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00e676");

                    BindQuestionsGrid();
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    lblMessage.Text = "Modification trace error: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedQuestionId"] == null)
            {
                lblMessage.Text = "Please choose a question from the active registry list first!";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            int questionId = (int)ViewState["SelectedQuestionId"];

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    string deleteOpts = "DELETE FROM QuizOptions WHERE QuestionId = @QID";
                    using (SqlCommand cmd = new SqlCommand(deleteOpts, conn, trans))
                    {
                        cmd.Parameters.AddWithValue("@QID", questionId);
                        cmd.ExecuteNonQuery();
                    }

                    string deleteQ = "DELETE FROM QuizQuestions WHERE QuestionId = @QID";
                    using (SqlCommand cmd = new SqlCommand(deleteQ, conn, trans))
                    {
                        cmd.Parameters.AddWithValue("@QID", questionId);
                        cmd.ExecuteNonQuery();
                    }

                    trans.Commit();
                    lblMessage.Text = "Target question dropped cleanly from structural indexes.";
                    lblMessage.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00e676");
                    ClearFormFields();
                    BindQuestionsGrid();
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    lblMessage.Text = "Deletions mapping block anomaly: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        private void InsertOptionHelper(SqlConnection conn, SqlTransaction trans, string query, int qId, string text, bool isCorrect)
        {
            using (SqlCommand cmd = new SqlCommand(query, conn, trans))
            {
                cmd.Parameters.AddWithValue("@QID", qId);
                cmd.Parameters.AddWithValue("@OptText", text);
                cmd.Parameters.AddWithValue("@IsCorrect", isCorrect ? 1 : 0);
                cmd.ExecuteNonQuery();
            }
        }

        private bool ValidateFormInput()
        {
            if (string.IsNullOrEmpty(txtQuestionText.Text.Trim()) ||
                string.IsNullOrEmpty(txtOpt1.Text.Trim()) ||
                string.IsNullOrEmpty(txtOpt2.Text.Trim()) ||
                string.IsNullOrEmpty(txtOpt3.Text.Trim()) ||
                string.IsNullOrEmpty(txtOpt4.Text.Trim()))
            {
                lblMessage.Text = "Please provide a question prompt and fill all 4 choice slots ";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return false;
            }

            if (!rbOpt1.Checked && !rbOpt2.Checked && !rbOpt3.Checked && !rbOpt4.Checked)
            {
                lblMessage.Text = "Please select one option only ";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return false;
            }

            return true;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearFormFields();
            lblMessage.Text = "";
        }

        private void ClearFormFields()
        {
            txtQuestionText.Text = "";
            txtOpt1.Text = ""; txtOpt2.Text = ""; txtOpt3.Text = ""; txtOpt4.Text = "";
            rbOpt1.Checked = true; rbOpt2.Checked = false; rbOpt3.Checked = false; rbOpt4.Checked = false;
            ddlCountry.SelectedIndex = 0;
            ddlDifficulty.SelectedIndex = 0;
            gvQuestions.SelectedIndex = -1;
            ViewState["SelectedQuestionId"] = null;

            btnAdd.Enabled = true;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;

        }
    }
}