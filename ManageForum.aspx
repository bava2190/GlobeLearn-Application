<%@ Page Title="GlobeLearn - Admin Control Panel" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageForum.aspx.cs" Inherits="GlobeLearn.ManageForum" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .admin-container { padding: 25px; background: #fff; border-radius: 8px; margin-top: 20px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        .dashboard-header { font-family: 'Cascadia Mono SemiBold'; color: #2c3e50; border-bottom: 3px solid #558D57; padding-bottom: 10px; margin-bottom: 20px; }
        .management-grid { width: 100%; border-collapse: collapse; margin-top: 15px; font-size: 0.9em; }
        .management-grid th { background-color: #2c3e50; color: white; padding: 12px; text-align: left; font-family: 'Cascadia Mono SemiBold'; }
        .management-grid td { padding: 12px; border-bottom: 1px solid #e2e8f0; vertical-align: top; }
        .management-grid tr:hover { background-color: #f8fafc; }
        .btn-delete-admin { background-color: #d9534f; color: white; border: none; padding: 5px 10px; border-radius: 4px; font-weight: bold; cursor: pointer; text-decoration: none; font-size: 0.8em; }
        .tab-section { margin-bottom: 35px; }
        .section-title { font-weight: bold; color: #558D57; font-size: 1.2em; display: block; margin-bottom: 10px; }
    </style>

    <div class="admin-container">
        <h2 class="dashboard-header">FORUM & MODERATION CONTROL SYSTEM</h2>

        <div class="tab-section">
            <span class="section-title">📢 Active Discussion Threads</span>
            <asp:GridView ID="gvMainPosts" runat="server" AutoGenerateColumns="False" CssClass="management-grid" OnRowCommand="gvMainPosts_RowCommand" DataKeyNames="PostId">
                <Columns>
                    <asp:BoundField DataField="PostId" HeaderText="ID" ItemStyle-Width="5%" />
                    <asp:BoundField DataField="UserName" HeaderText="Author" ItemStyle-Width="15%" />
                    <asp:BoundField DataField="Message" HeaderText="Discussion Content" ItemStyle-Width="55%" />
                    <asp:BoundField DataField="Timestamp" HeaderText="Posted On" DataFormatString="{0:g}" ItemStyle-Width="15%" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="10%">
                        <ItemTemplate>
                            <asp:Button ID="btnDeleteP" runat="server" Text="Delete Thread" CommandName="RemovePost" CommandArgument='<%# Eval("PostId") %>' CssClass="btn-delete-admin" OnClientClick="return confirm('Permanently wipe this entire post thread and all connected student replies?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <div class="tab-section">
            <span class="section-title">💬 Student Comment Feed</span>
            <asp:GridView ID="gvComments" runat="server" AutoGenerateColumns="False" CssClass="management-grid" OnRowCommand="gvComments_RowCommand" DataKeyNames="CommentId">
                <Columns>
                    <asp:BoundField DataField="CommentId" HeaderText="ID" ItemStyle-Width="5%" />
                    <asp:BoundField DataField="UserName" HeaderText="Replied By" ItemStyle-Width="15%" />
                    <asp:BoundField DataField="CommentText" HeaderText="Comment Response" ItemStyle-Width="50%" />
                    <asp:BoundField DataField="Rating" HeaderText="Rating Score" ItemStyle-Width="10%" />
                    <asp:BoundField DataField="Timestamp" HeaderText="Posted On" DataFormatString="{0:t}" ItemStyle-Width="10%" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="10%">
                        <ItemTemplate>
                            <asp:Button ID="btnDeleteC" runat="server" Text="Delete Reply" CommandName="RemoveComment" CommandArgument='<%# Eval("CommentId") %>' CssClass="btn-delete-admin" OnClientClick="return confirm('Wipe this response message from the platform?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>