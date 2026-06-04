<%@ Page Title="Member Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MemberDashboard.aspx.cs" Inherits="GlobeLearn.MemberDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dashboard-card {
            background-color: #ffffff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            border: 1px solid #e2e8f0;
            margin-bottom: 30px;
            margin-top: 20px;
        }
        .form-row {
            margin-bottom: 16px;
            display: flex;
            align-items: center;
        }
        .form-row label {
            width: 200px;
            font-weight: bold;
            font-family: 'Lucida Fax', serif;
            color: #333;
        }
        .form-row input[type="text"],
        .form-row input[type="password"] {
            width: 300px;
            padding: 8px;
            font-family: Arial, sans-serif;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .btn-bar {
            margin-top: 25px;
        }
        .quick-links a {
            display: inline-block;
            text-decoration: none;
            padding: 12px 24px;
            background-color: #2c3e50;
            color: #fff;
            font-weight: bold;
            border-radius: 4px;
            margin-right: 15px;
            transition: 0.3s;
        }
        .quick-links a.primary {
            background-color: #a3cfbb;
            color: #2c3e50;
        }
        .quick-links a:hover {
            opacity: 0.9;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <div style="display: flex; align-items: center; gap: 20px;">
        <asp:Image ID="imgAvatarHeader" runat="server" Width="100px" Height="100px" style="border-radius: 50%; border: 3px solid #B0DBB2; object-fit: cover;" />
        <div>
            <span style="font-size: xx-large; font-weight: 700">MEMBER DASHBOARD</span>
            <p style="font-size: 18px; color: #2c3e50; margin-top: 5px;">
                Welcome back, <asp:Label ID="lblUserName" runat="server" Font-Bold="true"></asp:Label>! Ready to learn something new today?
            </p>
        </div>
    </div>

    <div class="dashboard-card" style="border-left: 5px solid #a3cfbb;">
        <span style="font-size: large; font-weight: bold; font-family: 'Cascadia Mono SemiBold', sans-serif;">Navigation</span>
        
        <%-- RECENT ACTIVITY REMOVED FROM BELOW THIS LINK BAR LAYER --%>
        <div class="quick-links" style="margin-top: 15px;">
           <a href="DiscoverCourses.aspx" class="primary">Discover Courses</a>
           <a href="DiscussionForum.aspx">Join Discussion Forum</a>
           <asp:LinkButton ID="lnkTakeQuizDashboard" runat="server" OnClick="lnkTakeQuizDashboard_Click" style="display: none; text-decoration: none; padding: 12px 24px; background-color: #e67e22; color: #fff; font-weight: bold; border-radius: 4px; margin-right: 15px; transition: 0.3s;">Take Quiz</asp:LinkButton>
           <a href="ViewProgress.aspx" style="display: inline-block; text-decoration: none; padding: 12px 24px; background-color: #2980b9; color: #fff; font-weight: bold; border-radius: 4px; margin-right: 15px; transition: 0.3s;">View Progress</a>
        </div>
    </div>

    <div class="dashboard-card">
        <span style="font-size: large; font-weight: bold; font-family: 'Cascadia Mono SemiBold', sans-serif; border-bottom: 2px solid #a3cfbb; padding-bottom: 5px; display: inline-block; margin-bottom: 20px;">Profile Settings</span>
        
        <div class="form-row">
            <label>Display Name:</label>
            <asp:TextBox ID="txtUpdateName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtUpdateName" ErrorMessage=" * Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-row">
            <label>Profile Picture:</label>
            <asp:FileUpload ID="fuMemberAvatar" runat="server" />
        </div>

        <hr style="margin: 20px 0; border: 0; border-top: 1px solid #eee;" />
        <p style="font-style: italic; font-size: small; color: #888; margin-bottom: 15px;">Leave passwords blank to keep your current password.</p>

        <div class="form-row">
            <label>New Password:</label>
            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Confirm Password:</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
            <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" ErrorMessage=" * Passwords must match!" ForeColor="Red" Display="Dynamic"></asp:CompareValidator>
        </div>

        <div class="btn-bar">
            <asp:Button ID="btnSaveSettings" runat="server" Text="Save Changes" OnClick="btnSaveSettings_Click" BackColor="#009900" BorderColor="White" Font-Bold="True" Font-Size="Medium" ForeColor="White" Height="45px" Width="180px" />
            <asp:Label ID="lblStatus" runat="server" Font-Bold="true" style="margin-left: 15px;"></asp:Label>
        </div>
    </div>

</asp:Content>