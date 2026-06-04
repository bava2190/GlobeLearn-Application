<%@ Page Title="GlobeLearn - Take A Quiz" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizHub.aspx.cs" Inherits="GlobeLearn.QuizHub" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hub-wrapper {
            max-width: 1050px;
            margin: 50px auto;
            padding: 20px;
            text-align: center;
            font-family: Arial, sans-serif;
        }
        /* Centered Header Title */
        .hub-title {
            font-size: 36px;
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 50px;
            letter-spacing: 0.5px;
        }
        /* Flag Gallery Grid Layout */
        .flag-gallery {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }
        /* Clickable Flag Card Container */
        .flag-btn-card {
            display: block;
            background: #ffffff;
            width: 180px;
            padding: 15px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            border: 1px solid #e2e8f0;
            text-decoration: none !important;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s, border-color 0.2s;
        }
        .flag-btn-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 20px rgba(85,141,87,0.2);
            border-color: #558D57;
        }
        .flag-img {
            width: 100%;
            height: 100px;
            object-fit: cover;
            border-radius: 6px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        .flag-name {
            margin-top: 15px;
            font-size: 16px;
            font-weight: bold;
            color: #2c3e50;
            transition: color 0.2s;
        }
        .flag-region {
            margin-top: 4px;
            font-size: 12px;
            color: #7f8c8d;
        }
        .flag-btn-card:hover .flag-name {
            color: #558D57;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="hub-wrapper">
        
        <h1 class="hub-title">Take A Quiz!</h1>

        <div class="flag-gallery">
            
            <asp:LinkButton ID="lnkBrazil" runat="server" OnClick="FlagCard_Click" CommandArgument="3" CssClass="flag-btn-card">
                <img class="flag-img" src="Images/Countries/Brazil_flag.png" alt="Brazil" onerror="this.src='Images/UI/globe_placeholder.png'" />
                <div class="flag-name">Brazil</div>
                <div class="flag-region">South America</div>
            </asp:LinkButton>

            <asp:LinkButton ID="lnkEgypt" runat="server" OnClick="FlagCard_Click" CommandArgument="5" CssClass="flag-btn-card">
                <img class="flag-img" src="Images/Countries/Egypt_flag.jpg" alt="Egypt" onerror="this.src='Images/UI/globe_placeholder.png'" />
                <div class="flag-name">Egypt</div>
                <div class="flag-region">North Africa</div>
            </asp:LinkButton>

            <asp:LinkButton ID="lnkFrance" runat="server" OnClick="FlagCard_Click" CommandArgument="2" CssClass="flag-btn-card">
                <img class="flag-img" src="Images/Countries/France_flag.png" alt="France" onerror="this.src='Images/UI/globe_placeholder.png'" />
                <div class="flag-name">France</div>
                <div class="flag-region">Western Europe</div>
            </asp:LinkButton>

            <asp:LinkButton ID="lnkGreece" runat="server" OnClick="FlagCard_Click" CommandArgument="4" CssClass="flag-btn-card">
                <img class="flag-img" src="Images/Countries/Greece_flag.jpg" alt="Greece" onerror="this.src='Images/UI/globe_placeholder.png'" />
                <div class="flag-name">Greece</div>
                <div class="flag-region">Southern Europe</div>
            </asp:LinkButton>

            <asp:LinkButton ID="lnkJapan" runat="server" OnClick="FlagCard_Click" CommandArgument="1" CssClass="flag-btn-card">
                <img class="flag-img" src="Images/Countries/Japan_flag.png" alt="Japan" onerror="this.src='Images/UI/globe_placeholder.png'" />
                <div class="flag-name">Japan</div>
                <div class="flag-region">East Asia</div>
            </asp:LinkButton>

        </div>
    </div>
</asp:Content>
