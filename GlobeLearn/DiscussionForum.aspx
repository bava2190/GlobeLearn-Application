<%@ Page Title="GlobeLearn Community" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DiscussionForum.aspx.cs" Inherits="GlobeLearn.DiscussionForum" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .forum-layout { display: flex; gap: 25px; margin-top: 20px; }
        .main-feed { flex: 3; }
        .sidebar { flex: 1; background: #f8fafc; padding: 20px; border-radius: 8px; border: 1px solid #e2e8f0; height: fit-content; position: sticky; top: 20px; }
        .community-card { background: white; padding: 25px; border-radius: 8px; border: 1px solid #e2e8f0; margin-bottom: 20px; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }
        .post-container { border-left: 5px solid #558D57; padding: 15px; background: #fff; margin-bottom: 20px; border: 1px solid #eee; scroll-margin-top: 20px; position: relative; }
        .comment-box { margin-top: 10px; padding: 10px; background: #f1f5f9; border-radius: 4px; font-size: 0.9em; border: 1px solid #e2e8f0; }
        .btn-green { background: #558D57; color: white; border: none; padding: 8px 15px; border-radius: 4px; font-weight: bold; cursor: pointer; }
        .sidebar-header { font-weight: bold; color: #2c3e50; border-bottom: 2px solid #558D57; margin-bottom: 12px; display: block; font-family: 'Cascadia Mono SemiBold'; }
        .form-control { width: 100%; border: 1px solid #ccc; border-radius: 4px; padding: 8px; box-sizing: border-box; margin-bottom: 5px; }
        .action-link { font-size: 0.75em; text-decoration: none; margin-right: 12px; color: #558D57; font-weight: bold; }
        .delete-link { color: #d9534f; }
        .edit-panel { display: none; margin-top: 10px; background: #fffdf5; padding: 10px; border: 1px solid #ffeeba; }
        .rating-badge { background: #558D57; color: white; padding: 2px 6px; border-radius: 10px; font-size: 0.8em; margin-right: 5px; }
    </style>

    <script type="text/javascript">
        function toggleEdit(id) {
            var pnl = document.getElementById(id);
            if (pnl) pnl.style.display = (pnl.style.display === 'block') ? 'none' : 'block';
            return false;
        }
    </script>

    <h2 style="font-family: 'Cascadia Mono SemiBold'; color: #2c3e50;">COMMUNITY HUB</h2>

    <div class="forum-layout">
        <div class="main-feed">
            <div class="community-card">
                <span style="font-weight:bold; color:#558D57;">Start a Discussion</span>
                <asp:TextBox ID="txtForumMsg" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="What's on your mind?"></asp:TextBox>
                <asp:Button ID="btnSubmitPost" runat="server" Text="Post to Forum" CssClass="btn-green" OnClick="btnSubmitPost_Click" />
            </div>

            <asp:Repeater ID="rptForum" runat="server" OnItemCommand="rptForum_ItemCommand" OnItemDataBound="rptForum_ItemDataBound">
                <ItemTemplate>
                    <div class="post-container" id='post-<%# Eval("PostId") %>'>
                        <strong><%# Eval("UserName") %></strong>
                        <small style="color: #888; float: right;">
                            <%# Eval("Timestamp", "{0:g}") %> 
                            <span style="color:#558D57; font-weight:bold;"><%# Eval("EditedAt") != DBNull.Value ? " (Edited)" : "" %></span>
                        </small>
                        
                        <p style="margin: 15px 0;"><%# Eval("Message") %></p>
                        
                        <div style="margin-bottom:10px;">
                            <asp:LinkButton ID="btnFav" runat="server" CommandName="Favorite" CommandArgument='<%# Eval("PostId") %>' Text="🔖 Favorite" CssClass="action-link" />
                            <asp:LinkButton ID="btnShowEdit" runat="server" OnClientClick='<%# "return toggleEdit(\"editPost_" + Eval("PostId") + "\");" %>' Text="Edit" CssClass="action-link" Visible="false" />
                            <asp:LinkButton ID="btnDeletePost" runat="server" CommandName="DeletePost" CommandArgument='<%# Eval("PostId") %>' Text="Delete" CssClass="action-link delete-link" Visible="false" OnClientClick="return confirm('Delete this post?');" />
                        </div>

                        <div id='editPost_<%# Eval("PostId") %>' class="edit-panel">
                            <asp:TextBox ID="txtEditMsg" runat="server" Text='<%# Eval("Message") %>' CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                            <asp:Button ID="btnSaveEdit" runat="server" Text="Save" CommandName="UpdatePost" CommandArgument='<%# Eval("PostId") %>' CssClass="btn-green" Font-Size="XX-Small" />
                        </div>

                        <div style="margin-top:15px; border-top: 1px solid #eee; padding-top:10px;">
                            <asp:Repeater ID="rptComments" runat="server" OnItemCommand="rptComments_ItemCommand">
                                <ItemTemplate>
                                    <div class="comment-box">
                                        <div style="display:flex; justify-content:space-between; align-items: center;">
                                            <strong><%# Eval("UserName") %>:</strong>
                                            <span>
                                                <span class="rating-badge"><%# Eval("Rating") %></span>
                                                <asp:LinkButton ID="btnRateCUp" runat="server" OnCommand="lnkRate_Command" CommandName="RateCUp" CommandArgument='<%# Eval("CommentId") %>' Text="▲" style="text-decoration:none; color:#558D57; font-weight:bold;" />
                                                <asp:LinkButton ID="btnRateCDown" runat="server" OnCommand="lnkRate_Command" CommandName="RateCDown" CommandArgument='<%# Eval("CommentId") %>' Text="▼" style="text-decoration:none; color:#d9534f; font-weight:bold;" />
                                            </span>
                                        </div>
                                        <p style="margin:5px 0;"><%# Eval("CommentText") %></p>
                                        <div style="font-size:0.7em; color:#888;">
                                            <%# Eval("Timestamp", "{0:t}") %> <span style="color:#558D57; font-weight:bold;"><%# Eval("EditedAt") != DBNull.Value ? " (Edited)" : "" %></span>
                                            
                                            <asp:LinkButton ID="btnShowCommentEdit" runat="server" OnClientClick='<%# "return toggleEdit(\"editComment_" + Eval("CommentId") + "\");" %>' Text="[Edit]" CssClass="action-link" style="margin-left:10px;" Visible='<%# Eval("UserName").ToString() == GetCurrentUserName() %>' />
                                            <asp:LinkButton ID="btnDeleteComment" runat="server" CommandName="DeleteComment" CommandArgument='<%# Eval("CommentId") %>' Text="[Delete]" CssClass="delete-link" 
                                                Visible='<%# IsAdmin() || Eval("UserName").ToString() == GetCurrentUserName() %>' style="margin-left:5px;" OnClientClick="return confirm('Delete comment?');" />
                                        </div>

                                        <div id='editComment_<%# Eval("CommentId") %>' class="edit-panel">
                                            <asp:TextBox ID="txtEditCommentMsg" runat="server" Text='<%# Eval("CommentText") %>' CssClass="form-control" TextMode="MultiLine" Rows="1"></asp:TextBox>
                                            <asp:Button ID="btnSaveCommentEdit" runat="server" Text="Save Change" CommandName="UpdateComment" CommandArgument='<%# Eval("CommentId") %>' CssClass="btn-green" Font-Size="XX-Small" />
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                            <div style="margin-top:10px; display:flex; gap:5px;">
                                <asp:TextBox ID="txtNewComment" runat="server" placeholder="Reply..." CssClass="form-control" Font-Size="X-Small" Width="80%"></asp:TextBox>
                                <asp:Button ID="btnPostComment" runat="server" Text="Reply" CommandName="AddComment" CommandArgument='<%# Eval("PostId") %>' CssClass="btn-green" Font-Size="X-Small" />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="sidebar">
            <span class="sidebar-header">QUICK ACCESS</span>
            <asp:Repeater ID="rptFavoritesSidebar" runat="server" OnItemCommand="rptFavoritesSidebar_ItemCommand">
                <ItemTemplate>
                    <div style="font-size: 0.85em; margin-bottom: 12px; padding: 10px; background: white; border-radius: 4px; border: 1px solid #e2e8f0; display: flex; justify-content: space-between; align-items:center;">
                        <a href='#post-<%# Eval("PostId") %>' style="text-decoration:none; color:#2c3e50;">
                             📌 <%# Eval("Message").ToString().Length > 20 ? Eval("Message").ToString().Substring(0, 20) + "..." : Eval("Message") %>
                        </a>
                        <asp:LinkButton ID="btnUnfav" runat="server" CommandName="Unfavorite" CommandArgument='<%# Eval("PostId") %>' Text="✕" ForeColor="#d9534f" style="text-decoration:none;" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>