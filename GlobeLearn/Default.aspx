<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GlobeLearn.Default" %>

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
        
        .courses-gallery {
            display: flex;
            flex-wrap: wrap; 
            gap: 30px; /* Space between each country */
            margin-top: 20px;
            margin-bottom: 40px;
        }
        .course-card {
            text-align: center;
            width: 180px; 
        }
        .course-flag {
            width: 160px;
            height: 106px;
            object-fit: cover; 
            border-radius: 8px;
            border: 1px solid #ccc;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1); 
            margin-bottom: 10px;
        }
        .course-name {
            font-family: 'Cascadia Mono SemiBold', sans-serif;
            font-size: 18px;
            color: #2c3e50;
            font-weight: bold;
            margin: 0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="hero-banner" style="font-family: 'Gloucester MT Extra Condensed'; font-size: 52px">
        <span style="font-size: 36px; font-weight: bold; color: #2c3e50;">Welcome to GlobeLearn!</span> <br />
        <span style="font-size: 18px; font-family: Arial, sans-serif;">Your ultimate platform for Cultural Intelligence and Global Discovery.</span>
    </div> 

    <h2 class="section-heading" style="font-family: 'Cascadia Mono SemiBold'; font-size: 32px">What Are We About?</h2>
    <p style="font-size: small">
        GlobeLearn is an interactive educational platform designed to bridge cultural gaps. We believe that understanding different cultures, languages, and traditions makes the world a better, more connected place. Whether you are a student, a traveler, or just curious about the world, we have something for you.
    </p>

    <h2 class="section-heading" style="font-size: 32px; font-family: 'Cascadia Mono SemiBold'">What We Provide</h2>
    <p style="font-size: small">We provide a comprehensive and fun learning experience where users can:</p>
    <ul class="info-list">
        <li style="font-size: small">Explore detailed profiles and history of countries around the world.</li>
        <li style="font-size: small">Learn essential phrases, greetings, and etiquette in various languages.</li>
        <li style="font-size: small">Test their knowledge through interactive cultural quizzes.</li>
        <li style="font-size: small">Track their learning progress through a dedicated member dashboard.</li>
    </ul>

    <h2 class="section-heading" style="font-family: 'Cascadia Mono SemiBold'; font-size: 32px">Courses We Have</h2>
    <p style="font-size: small">Currently, our platform offers the following exciting cultural modules:</p>
    
    <div class="courses-gallery">
        <div class="course-card">
            <img class="course-flag" src="Images/Countries/Brazil_flag.png" alt="Brazil Flag" />
            <p class="course-name">Brazil</p>
        </div>
        
        <div class="course-card">
            <img class="course-flag" src="Images/Countries/Egypt_flag.jpg" alt="Egypt Flag" />
            <p class="course-name">Egypt</p>
        </div>
        
        <div class="course-card">
            <img class="course-flag" src="Images/Countries/France_flag.png" alt="France Flag" />
            <p class="course-name">France</p>
        </div>
        
        <div class="course-card">
            <img class="course-flag" src="Images/Countries/Greece_flag.jpg" alt="Greece Flag" />
            <p class="course-name">Greece</p>
        </div>
        
        <div class="course-card">
            <img class="course-flag" src="Images/Countries/Japan_flag.png" alt="Japan Flag" />
            <p class="course-name">Japan</p>
        </div>
    </div>
    <br />

    <% if (Session["UserRole"] == null) { %>
        <a href="Login.aspx" style="padding: 10px 20px; background-color: #2c3e50; color: white; text-decoration: none; border-radius: 5px;">Login to Discover Courses!</a> 
    <% } else { %>
        <a href="DiscoverCourses.aspx" style="padding: 10px 20px; background-color: #a3cfbb; color: #333; text-decoration: none; border-radius: 5px; font-weight: bold;">Go to Courses</a>
    <% } %>

</asp:Content>