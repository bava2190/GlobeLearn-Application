<%@ Page Title="Country Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CountryDetails.aspx.cs" Inherits="GlobeLearn.CountryDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Back link */
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            padding: 7px 16px;
            background-color: #2c3e50;
            color: #ffffff;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: bold;
        }
        .back-link:hover {
            background-color: #1a252f;
            color: #ffffff;
            text-decoration: none;
        }

        /* Country header row: flag + title */
        .country-header {
            display: flex;
            align-items: center;
            gap: 28px;
            margin-bottom: 28px;
        }
        .country-flag {
            width: 180px;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #dde3e7;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            flex-shrink: 0;
        }
        .country-title h2 {
            font-size: 30px;
            color: #2c3e50;
            margin: 0 0 6px 0;
        }
        .country-title .sub {
            color: #666;
            font-size: 15px;
        }

        /* Info cards row */
        .info-row {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
            margin-bottom: 28px;
        }
        .info-card {
            background: #f4f8f4;
            border-left: 4px solid #558D57;
            border-radius: 4px;
            padding: 12px 18px;
            min-width: 150px;
        }
        .info-card .lbl {
            font-size: 11px;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .info-card .val {
            font-size: 16px;
            font-weight: bold;
            color: #2c3e50;
            margin-top: 3px;
        }

        /* Section headings */
        .section-title {
            font-size: 19px;
            font-weight: bold;
            color: #558D57;
            border-bottom: 2px solid #b0dbb2;
            padding-bottom: 5px;
            margin: 0 0 12px 0;
        }

        /* Text content boxes */
        .text-box {
            font-size: 15px;
            line-height: 1.75;
            color: #444;
            background: #fdfdfd;
            padding: 16px;
            border-radius: 6px;
            border: 1px solid #eaeaea;
            margin-bottom: 24px;
            white-space: pre-line;
        }
        
        /* Green hover effect for the quiz button */
        .btn-take-quiz:hover {
            background-color: #3e6b3f !important;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <%-- Back button --%>
    <a href="DiscoverCourses.aspx" class="back-link">&#8592; Back to Explore</a>

    <%-- Country details panel (hidden if country not found) --%>
    <asp:Panel ID="pnlDetails" runat="server">

        <div class="country-header">
            <asp:Image ID="imgFlag" runat="server" CssClass="country-flag" AlternateText="Country Flag" />
            <div class="country-title">
                <h2><asp:Literal ID="litName" runat="server"></asp:Literal></h2>
                <p class="sub">
                    <strong>Region:</strong>&nbsp;<asp:Literal ID="litRegion" runat="server"></asp:Literal>
                </p>
            </div>
        </div>

        <div class="info-row">
            <div class="info-card">
                <div class="lbl">Capital</div>
                <div class="val"><asp:Literal ID="litCapital" runat="server"></asp:Literal></div>
            </div>
            <div class="info-card">
                <div class="lbl">Language</div>
                <div class="val"><asp:Literal ID="litLanguage" runat="server"></asp:Literal></div>
            </div>
            <div class="info-card">
                <div class="lbl">Currency</div>
                <div class="val"><asp:Literal ID="litCurrency" runat="server"></asp:Literal></div>
            </div>
        </div>

        <p class="section-title">About This Country</p>
        <div class="text-box">
            <asp:Literal ID="litDescription" runat="server"></asp:Literal>
        </div>

        <p class="section-title">Cultural Etiquette</p>
        <div class="text-box">
            <asp:Literal ID="litEtiquette" runat="server"></asp:Literal>
        </div>

        <p class="section-title">Greeting Style</p>
        <div class="text-box">
            <asp:Literal ID="litGreetingStyle" runat="server"></asp:Literal>
        </div>

        <p class="section-title">Most Famous Attraction</p>
        <div class="text-box">
            <asp:Literal ID="litFamousAttraction" runat="server"></asp:Literal>
        </div>

        <div style="margin-top: 30px; text-align: right; padding-bottom: 10px;">
            <%-- FIXED: Changed BackColor to #558D57 to match the theme green and added CSS hover class --%>
            <asp:Button ID="btnStartQuiz" runat="server" Text="Take Quiz" OnClick="btnStartQuiz_Click" 
                BackColor="#558D57" ForeColor="White" Font-Bold="True" Height="45px" Width="160px" CssClass="btn-take-quiz"
                style="border: none; border-radius: 4px; cursor: pointer; font-size: 15px; transition: 0.3s; box-shadow: 0 4px 6px rgba(0,0,0,0.1);" />
        </div>

    </asp:Panel>

    <%-- Shown only when ?id is invalid or country doesn't exist --%>
    <asp:Label ID="lblNotFound" runat="server" Visible="false"
        ForeColor="Red" Font-Bold="true"
        Text="Country not found. Please go back and try again."></asp:Label>

</asp:Content>