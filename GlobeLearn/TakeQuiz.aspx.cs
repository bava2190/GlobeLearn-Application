using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GlobeLearn
{
    public partial class TakeQuiz : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["GlobeLearnDB"].ConnectionString;

        [Serializable]
        public class QuizItem
        {
            public int QuestionId { get; set; }
            public string QuestionText { get; set; }
            public string Difficulty { get; set; }
            public List<OptionItem> Options { get; set; } = new List<OptionItem>();
        }

        [Serializable]
        public class OptionItem
        {
            public int OptionId { get; set; }
            public string OptionText { get; set; }
            public bool IsCorrect { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                InitializeProgressiveQuiz();
            }
        }

        private void InitializeProgressiveQuiz()
        {
            int countryId = Convert.ToInt32(Request.QueryString["CountryID"] ?? "1");

            
            if (Session["ActiveQuizCountryID"] != null &&
                Convert.ToInt32(Session["ActiveQuizCountryID"]) == countryId &&
                Session["MainQuizDeck"] != null &&
                Session["CurrentQuestionIndex"] != null)
            {
                pnlQuizEngine.Visible = true;
                pnlCongratulations.Visible = false;
                DisplayActiveQuestion();
                return; 
            }

            
            Session["ActiveQuizCountryID"] = countryId;

            List<QuizItem> fullProgressiveDeck = FetchAllQuestionsProgressively(countryId);

            if (fullProgressiveDeck.Count == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('No questions configured for this country yet!'); window.location='QuizHub.aspx';", true);
                return;
            }

            Session["MainQuizDeck"] = fullProgressiveDeck;
            Session["CurrentQuestionIndex"] = 0;
            Session["ReviewDeck"] = new List<QuizItem>();
            Session["IsReviewPhase"] = false;
            Session["SuccessfulAnswersCount"] = 0;
            Session["TotalInitialQuestionsCount"] = fullProgressiveDeck.Count;

            pnlQuizEngine.Visible = true;
            pnlCongratulations.Visible = false;

            DisplayActiveQuestion();
        }

        private List<QuizItem> FetchAllQuestionsProgressively(int countryId)
        {
            List<QuizItem> deck = new List<QuizItem>();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT QuestionId, QuestionText, Difficulty FROM QuizQuestions WHERE CountryId = @CID 
                                 ORDER BY CASE Difficulty WHEN 'Easy' THEN 1 WHEN 'Medium' THEN 2 WHEN 'Hard' THEN 3 ELSE 4 END";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CID", countryId);
                DataTable dt = new DataTable();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                conn.Open();
                da.Fill(dt);

                foreach (DataRow row in dt.Rows)
                {
                    QuizItem item = new QuizItem
                    {
                        QuestionId = Convert.ToInt32(row["QuestionId"]),
                        QuestionText = row["QuestionText"].ToString(),
                        Difficulty = row["Difficulty"].ToString()
                    };

                    string oQuery = "SELECT OptionId, OptionText, IsCorrect FROM QuizOptions WHERE QuestionId = @QID";
                    using (SqlCommand oCmd = new SqlCommand(oQuery, conn))
                    {
                        oCmd.Parameters.AddWithValue("@QID", item.QuestionId);
                        using (SqlDataReader reader = oCmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                item.Options.Add(new OptionItem
                                {
                                    OptionId = Convert.ToInt32(reader["OptionId"]),
                                    OptionText = reader["OptionText"].ToString(),
                                    IsCorrect = Convert.ToBoolean(reader["IsCorrect"])
                                });
                            }
                        }
                    }
                    deck.Add(item);
                }
            }
            return deck;
        }

        private void DisplayActiveQuestion()
        {
            lblValidationMsg.Text = "";
            pnlFeedbackBox.Visible = false;
            btnNext.Text = "Check Answer";

            bool isReview = (bool)Session["IsReviewPhase"];
            var activeDeck = isReview ? (List<QuizItem>)Session["ReviewDeck"] : (List<QuizItem>)Session["MainQuizDeck"];
            int idx = (int)Session["CurrentQuestionIndex"];

            if (idx < activeDeck.Count)
            {
                var question = activeDeck[idx];
                lblQuestionText.Text = question.QuestionText;

                lblDifficultyMode.Text = question.Difficulty;
                if (question.Difficulty == "Easy") lblDifficultyMode.CssClass = "badge-mode badge-easy";
                else if (question.Difficulty == "Medium") lblDifficultyMode.CssClass = "badge-mode badge-medium";
                else lblDifficultyMode.CssClass = "badge-mode badge-hard";

                int totalInitial = (int)Session["TotalInitialQuestionsCount"];
                int correctCount = (int)Session["SuccessfulAnswersCount"];

                if (isReview)
                {
                    lblReviewIndicator.Text = " Reviewing Mistake: ";
                    lblQuestionTrackerText.Text = (idx + 1) + " of " + activeDeck.Count;
                }
                else
                {
                    lblReviewIndicator.Text = "";
                    lblQuestionTrackerText.Text = (idx + 1) + " of " + activeDeck.Count;
                }

                double progressPct = totalInitial > 0 ? ((double)correctCount / totalInitial) * 100.0 : 0;
                divProgressBarFill.Style["width"] = progressPct.ToString("0") + "%";

                rblOptions.Items.Clear();
                rblOptions.Enabled = true;
                foreach (var opt in question.Options)
                {
                    ListItem li = new ListItem(opt.OptionText, opt.OptionId.ToString());
                    rblOptions.Items.Add(li);
                }
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            if (btnNext.Text == "Continue")
            {
                AdvanceGameLoop();
                return;
            }

            if (rblOptions.SelectedIndex == -1)
            {
                lblValidationMsg.Text = " Please choose an option to continue!";
                return;
            }

            bool isReview = (bool)Session["IsReviewPhase"];
            var activeDeck = isReview ? (List<QuizItem>)Session["ReviewDeck"] : (List<QuizItem>)Session["MainQuizDeck"];
            int idx = (int)Session["CurrentQuestionIndex"];

            var question = activeDeck[idx];
            int selectedOptId = Convert.ToInt32(rblOptions.SelectedValue);
            var correctOpt = question.Options.Find(o => o.IsCorrect);

            rblOptions.Enabled = false;
            pnlFeedbackBox.Visible = true;

            if (correctOpt != null && correctOpt.OptionId == selectedOptId)
            {
                string[] successMessages = new string[]
                {
                    "Correct! Brilliant job.",
                    "Bingo! Keep up the good work!",
                    "Awesome! You're crushing it!",
                    "Spectacular! That is correct!",
                    "Spot on! Excellent thinking!"
                };

                Random rand = new Random();
                int index = rand.Next(successMessages.Length);

                lblFeedbackMessage.Text = successMessages[index];
                lblFeedbackMessage.CssClass = "feedback-box feedback-correct";

                int currentSuccess = (int)Session["SuccessfulAnswersCount"];
                Session["SuccessfulAnswersCount"] = currentSuccess + 1;

                if (isReview)
                {
                    activeDeck.RemoveAt(idx);
                    Session["CurrentQuestionIndex"] = idx - 1;
                }
            }
            else
            {
                string answerText = correctOpt != null ? correctOpt.OptionText : "Unknown";
                lblFeedbackMessage.Text = "❌ Incorrect! The correct answer is: " + answerText;
                lblFeedbackMessage.CssClass = "feedback-box feedback-wrong";

                if (!isReview)
                {
                    var reviewDeck = (List<QuizItem>)Session["ReviewDeck"];
                    if (!reviewDeck.Exists(q => q.QuestionId == question.QuestionId))
                    {
                        reviewDeck.Add(question);
                    }
                }
            }

            btnNext.Text = "Continue";
        }

        private void AdvanceGameLoop()
        {
            int idx = (int)Session["CurrentQuestionIndex"];
            idx++;
            Session["CurrentQuestionIndex"] = idx;

            bool isReview = (bool)Session["IsReviewPhase"];
            var activeDeck = isReview ? (List<QuizItem>)Session["ReviewDeck"] : (List<QuizItem>)Session["MainQuizDeck"];

            if (idx < activeDeck.Count)
            {
                DisplayActiveQuestion();
            }
            else
            {
                var reviewDeck = (List<QuizItem>)Session["ReviewDeck"];
                if (reviewDeck.Count > 0)
                {
                    Session["IsReviewPhase"] = true;
                    Session["CurrentQuestionIndex"] = 0;
                    DisplayActiveQuestion();
                }
                else
                {
                    TriggerCelebrationCard();
                }
            }
        }

        private void TriggerCelebrationCard()
        {
            divProgressBarFill.Style["width"] = "100%";

            pnlQuizEngine.Visible = false;
            pnlCongratulations.Visible = true;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string upsertQuery = @"
                    IF EXISTS (SELECT 1 FROM Progress WHERE UserID = (SELECT UserId FROM Users WHERE Email = @Email) AND CountryID = @CountryID)
                        UPDATE Progress 
                        SET Status = 'Completed', 
                            LastUpdated = GETDATE(),
                            QuizAttempts = QuizAttempts + 1
                        WHERE UserID = (SELECT UserId FROM Users WHERE Email = @Email) AND CountryID = @CountryID;
                    ELSE
                        INSERT INTO Progress (UserID, CountryID, QuizScore, TotalQuestions, Status, LastUpdated, QuizAttempts)
                        VALUES ((SELECT UserId FROM Users WHERE Email = @Email), @CountryID, 100, 100, 'Completed', GETDATE(), 1);";

                SqlCommand cmd = new SqlCommand(upsertQuery, conn);
                cmd.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());
                cmd.Parameters.AddWithValue("@CountryID", Convert.ToInt32(Session["ActiveQuizCountryID"]));

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            
            Session["ActiveQuizCountryID"] = null;
            Session["MainQuizDeck"] = null;
        }

        protected void btnViewProgress_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewProgress.aspx");
        }

        protected void btnBackToHub_Click(object sender, EventArgs e)
        {
            Response.Redirect("QuizHub.aspx");
        }
    }
}