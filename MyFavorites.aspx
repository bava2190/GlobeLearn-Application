<%@ Page Title="My Favorites" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyFavorites.aspx.cs" Inherits="GlobeLearn.MyFavorites" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="padding: 20px;">
        <h2 style="font-family: 'Cascadia Mono SemiBold'; color: #2c3e50; border-bottom: 3px solid #558D57; padding-bottom: 10px;">MY SAVED POSTS</h2>
        
        <asp:GridView ID="gvFavorites" runat="server" AutoGenerateColumns="False" CssClass="community-card" Width="100%" GridLines="None" EmptyDataText="You haven't saved any posts yet.">
            <HeaderStyle BackColor="#2c3e50" ForeColor="White" Font-Bold="True" Height="40px" />
            <RowStyle Height="40px" BorderBottomColor="#e2e8f0" BorderBottomWidth="1px" />
            <Columns>
                <asp:BoundField DataField="UserName" HeaderText="Author" ItemStyle-Width="150px" />
                <asp:BoundField DataField="Message" HeaderText="Saved Discussion Message" />
                <asp:BoundField DataField="SavedAt" HeaderText="Date Saved" DataFormatString="{0:MMM dd, yyyy}" ItemStyle-Width="150px" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
