<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="GlobeLearn.Register" %>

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
            max-width: 550px; 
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
            <div class="auth-title">Create an Account</div>
            
            <div class="form-group">
                <label class="form-label">Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="* Name is required!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="* Email is required!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Password is required!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Must be 8+ chars, 1 uppercase, 1 number, 1 special char." ForeColor="Red" Display="Dynamic" CssClass="error-text" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Confirm Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="* Please confirm your password!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="* Passwords do not match!" ForeColor="Red" Display="Dynamic" CssClass="error-text"></asp:CompareValidator>
            </div>
                
            <div class="form-group">
                <label class="form-label">Profile Picture (Optional)</label>
                <asp:FileUpload ID="fuAvatar" runat="server" CssClass="form-control" style="padding: 9px 15px;" />
            </div>

            <asp:Button ID="btnRegister" runat="server" OnClick="btnRegister_Click" Text="Register Now" CssClass="auth-btn" />
            
            <div style="text-align: center; margin-top: 15px;">
                <asp:Label ID="lblError" runat="server" ForeColor="Red" Font-Bold="True" CssClass="error-text"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>