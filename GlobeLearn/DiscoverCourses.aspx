<%@ Page Title="Explore Countries" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DiscoverCourses.aspx.cs" Inherits="GlobeLearn.DiscoverCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-intro {
            color: #555;
            margin-top: 8px;
            margin-bottom: 20px;
            font-size: 15px;
        }

        /* Search bar */
        .search-bar {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
        }

        /* Country card grid */
        .country-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }

        .country-card {
            background: #ffffff;
            border: 1px solid #dde3e7;
            border-radius: 10px;
            width: 200px;
            text-align: center;
            padding: 18px 14px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.07);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .country-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.13);
        }

        .country-card img {
            width: 120px;
            height: 80px;
            object-fit: cover;
            border-radius: 6px;
            border: 1px solid #eee;
            margin-bottom: 12px;
        }

        .country-card h3 {
            font-size: 15px;
            font-weight: bold;
            color: #2c3e50;
            margin: 0 0 4px 0;
        }

        .country-card .region-tag {
            font-size: 12px;
            color: #888;
            margin-bottom: 12px;
        }

        .btn-view {
            display: inline-block;
            padding: 7px 18px;
            background-color: #558D57;
            color: #ffffff;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: bold;
        }

        .btn-view:hover {
            background-color: #3d6b3f;
            color: #ffffff;
            text-decoration: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div>
        <span style="font-size: xx-large; font-weight: 700">Explore Countries</span>
        <p class="page-intro">Discover cultures from around the world. Click on any country to learn more!</p>
    </div>

    <%-- Search bar --%>
    <div class="search-bar">
        <asp:TextBox ID="txtSearch" runat="server" Width="260px"
            placeholder="Search by country name or region..."></asp:TextBox>

        <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click"
            CausesValidation="false"
            BackColor="#558D57" ForeColor="White" Font-Bold="True"
            BorderColor="White" Height="34px" Width="84px" />

        <asp:Button ID="btnShowAll" runat="server" Text="Show All" OnClick="btnShowAll_Click"
            CausesValidation="false"
            BackColor="#2c3e50" ForeColor="White" Font-Bold="True"
            BorderColor="White" Height="34px" Width="84px" />
    </div>

    <%-- Country cards via Repeater --%>
    <div class="country-grid">
        <asp:Repeater ID="rptCountries" runat="server">
            <ItemTemplate>
                <div class="country-card">
                    <img src='<%# string.IsNullOrEmpty(Eval("FlagImageURL").ToString())
                                    ? ResolveUrl("~/Images/UI/globe_placeholder.png")
                                    : ResolveUrl(Eval("FlagImageURL").ToString()) %>'
                         alt='<%# Eval("Name") %> flag'
                         onerror="this.src='Images/UI/globe_placeholder.png'" />
                    <h3><%# Eval("Name") %></h3>
                    <p class="region-tag"><%# string.IsNullOrEmpty(Eval("Region").ToString()) ? "—" : Eval("Region").ToString() %></p>
                    <a href='CountryDetails.aspx?id=<%# Eval("CountryId") %>' class="btn-view">View Details</a>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <%-- Shown when no results --%>
    <asp:Label ID="lblNoResults" runat="server" Visible="false"
        ForeColor="Gray" Font-Italic="true"
        Text="No countries found. Try a different search term."></asp:Label>

</asp:Content>
