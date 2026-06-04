<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GlobeLearn.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .auth-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }
        .auth-card {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
            border-top: 5px solid #558D57; 
        }
        .auth-title {
            text-align: center;
            font-family: 'Cascadia Mono SemiBold', Arial, sans-serif;
            font-size: 32px;
            color: #2c3e50;
            margin-bottom: 30px;
            font-weight: bold;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-label {
            font-family: 'Lucida Fax', Arial, sans-serif;
            font-weight: bold;
            color: #333;
            display: block;
            margin-bottom: 8px;
        }
        .form-control {
            width: 100%;
            padding: 12px 15px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box; 
        }
        .auth-btn {
            width: 100%;
            padding: 15px;
            background-color: #558D57;
            color: white;
            font-size: 18px;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
            transition: 0.3s;
        }
        .auth-btn:hover {
            background-color: #3e6b3f;
        }
        .error-text {
            font-size: 14px;
            margin-top: 5px;
            display: block;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-wrapper">
        <div class="auth-card">
            <div class="auth-title">Welcome Back</div>

            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvLoginEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="* Please enter your email!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvLoginPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Please enter your password!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnLogin" runat="server" OnClick="btnLogin_Click" Text="Login" CssClass="auth-btn" />
            
            <div style="text-align: center; margin-top: 15px;">
                <asp:Label ID="lblLoginError" runat="server" ForeColor="Red" Font-Bold="True" CssClass="error-text"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>