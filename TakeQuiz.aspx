<%@ Page Title="GlobeLearn - Progressive Quiz Challenge" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="GlobeLearn.TakeQuiz" MaintainScrollPositionOnPostback="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .quiz-wrapper { max-width: 700px; margin: 30px auto; padding: 30px; background: #ffffff; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); border-top: 5px solid #558D57; font-family: Arial, sans-serif; }
        .quiz-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid #b0dbb2; padding-bottom: 15px; margin-bottom: 25px; }
        .question-text { font-size: 20px; font-weight: bold; color: #2c3e50; margin-bottom: 20px; }
        
        
        .badge-mode { font-size: 14px; padding: 4px 10px; border-radius: 20px; font-weight: bold; margin-left: 10px; vertical-align: middle; }
        .badge-easy { background-color: #2ecc71; color: white; }
        .badge-medium { background-color: #f1c40f; color: #333; }
        .badge-hard { background-color: #e74c3c; color: white; }

        
        .progress-container { width: 100%; background-color: #e2e8f0; border-radius: 12px; height: 16px; margin-bottom: 25px; overflow: hidden; }
        .progress-bar-fill { background-color: #558D57; height: 100%; width: 0%; transition: width 0.4s ease-in-out; }
        
       
        .options-list td {
            display: table-cell !important;
            vertical-align: middle !important;
            background-color: #f8f9fa;
            border: 1px solid #e2e8f0;
            padding: 14px 20px !important;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.2s;
            box-sizing: border-box;
        }

       
        .options-list tr {
            display: table-row !important;
            height: 55px !important;
        }
        
        
        .options-list table {
            border-collapse: separate !important;
            border-spacing: 0 12px !important;
            width: 100%;
        }


        .options-list label { 
            cursor: pointer; 
            font-size: 16px; 
            display: inline !important;
            margin: 0 !important;
            padding: 0 !important;
            vertical-align: middle !important;
        }
        

        .options-list input[type="radio"] { 
            margin-right: 14px !important; 
            transform: scale(1.2); 
            margin-top: 0px !important;
            margin-bottom: 0px !important;
            vertical-align: middle !important;
        }
        
        
        .options-list tr:hover td { 
            background-color: #eaf5ec; 
            border-color: #558D57; 
        }
        
        
        .feedback-box { padding: 15px; border-radius: 6px; margin-top: 15px; font-weight: bold; font-size: 15px; }
        .feedback-correct { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .feedback-wrong { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        
        .btn-next { background-color: #558D57; color: white; font-size: 16px; font-weight: bold; padding: 12px 30px; border: none; border-radius: 4px; cursor: pointer; float: right; }
        .btn-next:hover { background-color: #3e6b3f; }
        .error-message { color: #d9534f; font-weight: bold; display: inline-block; margin-top: 12px; }

      
        .congrats-card { text-align: center; padding: 20px 10px; }
        .congrats-trophy { font-size: 64px; margin-bottom: 15px; display: inline-block; animation: bounce 1s infinite alternate; }
        @keyframes bounce { from { transform: translateY(0); } to { transform: translateY(-10px); } }
        .congrats-actions { display: flex; gap: 15px; justify-content: center; margin-top: 25px; }
        .btn-action { padding: 12px 24px; font-size: 16px; font-weight: bold; border-radius: 6px; cursor: pointer; text-decoration: none; border: none; transition: 0.2s; }
        .btn-progress { background-color: #3498db; color: white; } .btn-progress:hover { background-color: #2980b9; }
        .btn-hub { background-color: #558D57; color: white; } .btn-hub:hover { background-color: #3e6b3f; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="quiz-wrapper">
        
        <asp:Panel ID="pnlQuizEngine" runat="server">
            <div class="quiz-header">
                <h2 style="color: #2c3e50; margin: 0;">
                    Quiz Mode
                    <asp:Label ID="lblDifficultyMode" runat="server" CssClass="badge-mode badge-easy" Text="Easy"></asp:Label>
                </h2>
                <span style="font-weight: bold; color: #558D57; font-size: 16px;">
                    <asp:Label ID="lblReviewIndicator" runat="server" Text="" ForeColor="#e67e22" Font-Bold="true"></asp:Label>
                    Question <asp:Label ID="lblQuestionTrackerText" runat="server" Text="1 of 6"></asp:Label>
                </span>
            </div>

            <div class="progress-container">
                <div id="divProgressBarFill" runat="server" class="progress-bar-fill"></div>
            </div>

            <div class="question-text">
                <asp:Label ID="lblQuestionText" runat="server"></asp:Label>
            </div>

            <asp:RadioButtonList ID="rblOptions" runat="server" CssClass="options-list" Width="100%"></asp:RadioButtonList>

            <asp:Panel ID="pnlFeedbackBox" runat="server" Visible="false" style="margin-bottom: 15px;">
                <asp:Label ID="lblFeedbackMessage" runat="server" CssClass="feedback-box" style="display:block;"></asp:Label>
            </asp:Panel>

            <div style="overflow: hidden; margin-top: 20px; border-top: 1px solid #eee; padding-top: 15px;">
                <asp:Label ID="lblValidationMsg" runat="server" CssClass="error-message"></asp:Label>
                <asp:Button ID="btnNext" runat="server" Text="Check Answer" OnClick="btnNext_Click" CssClass="btn-next" />
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlCongratulations" runat="server" Visible="false" CssClass="congrats-card">
            <span class="congrats-trophy">🎉🏆🎉</span>
            <h2 style="color: #2c3e50; margin-bottom: 10px; font-size: 28px;">Magnificent Achievement!</h2>
            <p style="color: #558D57; font-size: 18px; font-weight: bold; margin-bottom: 15px;">You have officially completed this country module at 100% precision!</p>
            <p style="color: #666; font-size: 15px; max-width: 500px; margin: 0 auto 20px auto;">Your cultural data achievements and module tracking rows have been successfully updated inside the view progress logs.</p>
            
            <div class="congrats-actions">
                <asp:Button ID="btnViewProgress" runat="server" Text="View Progress" OnClick="btnViewProgress_Click" CssClass="btn-action btn-progress" />
                <asp:Button ID="btnBackToHub" runat="server" Text="Return to Map Hub" OnClick="btnBackToHub_Click" CssClass="btn-action btn-hub" />
            </div>
        </asp:Panel>

    </div>
</asp:Content>