<%@ Page Title="GlobeLearn - Your Learning Journey" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewProgress.aspx.cs" Inherits="GlobeLearn.ViewProgress" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .progress-container {
            padding: 30px;
            background: #ffffff;
            border-radius: 8px;
            margin-top: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
            border-top: 5px solid #558D57;
            font-family: Arial, sans-serif;
        }
        .progress-header-block {
            border-bottom: 3px solid #558D57;
            padding-bottom: 12px;
            margin-bottom: 25px;
        }
        .progress-header-block h2 {
            color: #2c3e50;
            margin: 0 0 6px 0;
            font-size: 26px;
            font-weight: bold;
        }
        .progress-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        .progress-table th {
            background-color: #2c3e50;
            color: white;
            padding: 14px;
            text-align: left;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .progress-table td {
            padding: 14px;
            border-bottom: 1px solid #e2e8f0;
            color: #333;
            font-size: 15px;
        }
        .progress-table tr:hover {
            background-color: #f8fafc;
        }
        .badge-completed {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            color: white;
            background-color: #558D57;
            display: inline-block;
            text-align: center;
            box-shadow: 0 2px 4px rgba(85,141,87,0.2);
        }
        .back-btn-dashboard {
            display: inline-block;
            margin-top: 25px;
            padding: 10px 20px;
            background-color: #2c3e50;
            color: #ffffff;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
            font-weight: bold;
            transition: background 0.2s;
        }
        .back-btn-dashboard:hover {
            background-color: #1a252f;
            color: #ffffff;
            text-decoration: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="progress-container">
        <div class="progress-header-block">
            <h2>🏆 Your Course Completion Overview</h2>
            <p style="color: #666; margin: 0; font-size: 15px;">Track your completed country modules and certified quiz history.</p>
        </div>

        <asp:GridView ID="gvUserProgress" runat="server" AutoGenerateColumns="False" CssClass="progress-table" GridLines="None" EmptyDataText="You haven't finalized any country quizzes yet! Explore courses from your dashboard to begin your Duolingo challenge.">
            <Columns>
                <asp:BoundField DataField="CountryName" HeaderText="Country Destination" HeaderStyle-ForeColor="White" ItemStyle-Font-Bold="true" />
                
                <asp:TemplateField HeaderText="Module Milestone Status" HeaderStyle-ForeColor="White">
                    <ItemTemplate>
                       
                        <span class="badge-completed"><%# Eval("Status") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                
               
                <asp:BoundField DataField="LastUpdated" HeaderText="Last Attempted" DataFormatString="{0:dd MMM yyyy, hh:mm tt}" HeaderStyle-ForeColor="White" />
                
                
                <asp:TemplateField HeaderText="Total Attempts" HeaderStyle-ForeColor="White">
                    <ItemTemplate>
                        <strong><%# Eval("QuizAttempts") == DBNull.Value || Eval("QuizAttempts") == null ? "1" : Eval("QuizAttempts") %></strong> times
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <a href="MemberDashboard.aspx" class="back-btn-dashboard">← Return to Dashboard</a>
    </div>
</asp:Content>