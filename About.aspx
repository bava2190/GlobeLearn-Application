<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="GlobeLearn.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hero-banner {
            background-color: #e2e8f0;
            padding: 40px;
            text-align: center;
            border-radius: 8px;
            margin-bottom: 30px;
        }
        .section-heading {
            color: #2c3e50;
            border-bottom: 2px solid #a3cfbb;
            padding-bottom: 10px;
            margin-top: 30px;
            margin-bottom: 15px;
        }
        .info-list {
            line-height: 1.8;
            margin-left: 40px;
        }
        .cta-box {
            background-color: #2c3e50; 
            padding: 40px; 
            border-radius: 8px; 
            color: white;
            text-align: center;
            margin-top: 50px;
            margin-bottom: 30px;
        }
        
        /* NEW STYLES FOR THE TEAM GALLERY */
        .team-gallery {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            margin-top: 20px;
            margin-bottom: 40px;
            justify-content: center; /* Centers the cards nicely */
        }
        .team-card {
            background: white;
            border-radius: 8px;
            padding: 25px 20px;
            width: 250px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            border: 1px solid #e2e8f0;
        }
        .team-photo {
            width: 140px;
            height: 140px;
            object-fit: cover; /* Keeps images from looking squished */
            border-radius: 50%; /* Makes the images perfect circles */
            border: 4px solid #a3cfbb; /* Matches theme color */
            margin-bottom: 15px;
        }
        .team-name {
            font-family: 'Cascadia Mono SemiBold', sans-serif;
            color: #2c3e50;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .team-role {
            font-size: 14px;
            color: #666;
            margin-top: 5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- Hero Banner  -->
    <div class="hero-banner" style="font-family: 'Gloucester MT Extra Condensed'; font-size: 52px">
        <span style="font-size: 36px; font-weight: bold; color: #2c3e50;">About GlobeLearn</span> <br />
        <span style="font-size: 18px; font-family: Arial, sans-serif;">Bridging the Cultural Gap Through Education</span>
    </div> 

    <!-- Mission Statement -->
    <h2 class="section-heading" style="font-family: 'Cascadia Mono SemiBold'; font-size: 32px">Our Mission</h2>
    <p style="font-size: small">
        GlobeLearn is an interactive cultural education platform built to connect the world. 
        Our mission is to make learning about different cultures, languages, and traditions engaging, 
        accessible, and fun for everyone. Whether you are a traveler or a lifelong learner, 
        our platform gives you the tools to become a true global citizen.
    </p>

    <!-- Features Section  -->
    <h2 class="section-heading" style="font-size: 32px; font-family: 'Cascadia Mono SemiBold'">What We Offer</h2>
    <p style="font-size: small">Our platform provides the following features to enhance your global discovery:</p>
    <ul class="info-list">
        <li style="font-size: small">
            <b>Explore 5 Destinations:</b> We currently feature comprehensive cultural modules for five incredible nations: 
            Brazil, Egypt, France, Greece, and Japan. Dive deep into their rich histories, famous attractions, and essential etiquette.
        </li>
        <li style="font-size: small">
            <b>Interactive Quizzes:</b> Test your cultural knowledge! For every country, we offer custom quizzes separated into three difficulty tiers: 
            <span style="color: #28a745; font-weight: bold;">Easy</span>, 
            <span style="color: #ffc107; font-weight: bold;">Medium</span>, and 
            <span style="color: #dc3545; font-weight: bold;">Hard</span>.
        </li>
        <li style="font-size: small">
            <b>Community Forum:</b> Learning is better together. Join our vibrant Discussion Forum where members can ask questions, 
            share their travel experiences, and favorite the posts they find most helpful.
        </li>
    </ul>

    <!-- Meet Our Team Section -->
    <h2 class="section-heading" style="font-family: 'Cascadia Mono SemiBold'; font-size: 32px">Meet Our Team</h2>
    <p style="font-size: small; text-align: center; margin-bottom: 30px;">The dedicated developers behind GlobeLearn:</p>
    
    <div class="team-gallery">
        <!-- Team Member 1 -->
        <div class="team-card">
            <img class="team-photo" src="Images/Team/scarlet1.jpg" alt="Yong Zi Wen" />
            <div class="team-name">Yong Zi Wen</div>
            <div class="team-role">Lead Developer</div>
        </div>

        <!-- Team Member 2 -->
        <div class="team-card">
            <img class="team-photo" src="Images/Team/kevin.png" alt="Marchenko Nikita" />
            <div class="team-name">Marchenko Nikita</div>
            <div class="team-role">Developer</div>
        </div>

        <!-- Team Member 3 -->
        <div class="team-card">
            <img class="team-photo" src="Images/Team/agnes.jpg" alt="Bavatarani A/P Kalai Selvan" />
            <div class="team-name">Bavatarani A/P Kalai Selvan</div>
            <div class="team-role">Developer</div>
        </div>

        <!-- Team Member 4 -->
        <div class="team-card">
            <img class="team-photo" src="Images/Team/bob2.png" alt="Safa Eliash" />
            <div class="team-name">Safa Eliash</div>
            <div class="team-role">Developer</div>
        </div>
    </div>

    <!-- Call to Action Box -->
    <div class="cta-box">
        <h3 style="font-family: 'Cascadia Mono SemiBold', monospace; margin-top: 0;">Ready to start your journey?</h3>
        <p style="margin-bottom: 30px; font-family: Arial, sans-serif;">Join our community of global learners today.</p>
        
        <% if (Session["UserRole"] == null) { %>
            <a href="Register.aspx" style="padding: 12px 25px; background-color: #a3cfbb; color: #2c3e50; text-decoration: none; border-radius: 5px; font-weight: bold; font-size: 16px;">Create a Free Account</a> 
        <% } else { %>
            <a href="DiscoverCourses.aspx" style="padding: 12px 25px; background-color: #a3cfbb; color: #2c3e50; text-decoration: none; border-radius: 5px; font-weight: bold; font-size: 16px;">Explore Courses Now</a>
        <% } %>
    </div>

</asp:Content>