using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GlobeLearn
{
    public partial class QuizHub : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }
        }

        protected void FlagCard_Click(object sender, EventArgs e)
        {
            LinkButton clickedCard = (LinkButton)sender;
            string countryId = clickedCard.CommandArgument;

            if (!string.IsNullOrEmpty(countryId))
            {
                // Instantly redirects straight into your difficulty selection file
                Response.Redirect("TakeQuiz.aspx?CountryID=" + countryId);
            }
        }
    }
}