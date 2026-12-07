<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Fyp_Project.Profile" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Profile — TrackTag</title>
    <link href="site.css" rel="stylesheet" />
</head>
<body>
    
    <!-- NAV -->
    <nav class="tt-nav">
        <a href="Default.aspx" class="tt-nav-logo">
            <span class="tt-logo-dot"></span> TrackTag
        </a>
        <ul class="tt-nav-links">
            <li><a href="Default.aspx">Home</a></li>

            <% if (Session["UserID"] != null) { %>
                <li><a href="AddItem.aspx">Add Item</a></li>
                <li><a href="Dashboard.aspx">Dashboard</a></li>
                <li><a href="Profile.aspx">
                    <span class="tt-nav-user">
                        <span class="tt-nav-user-dot">
                            <%: Session["UserName"].ToString().Substring(0,1).ToUpper() %>
                        </span>
                        <%: Session["UserName"] %>
                    </span>
                </a></li>
            <% } else { %>
            <% } %>
        </ul>
    </nav>

    <form id="form1" runat="server">
        <div class="tt-profile-card">

            <!-- Avatar initials -->
            <div class="tt-profile-avatar">
                <asp:Label ID="lblInitial" runat="server" />
            </div>

            <div class="tt-profile-name">
                <asp:Label ID="lblName" runat="server" />
            </div>
            <div class="tt-profile-email">
                <asp:Label ID="lblEmail" runat="server" />
            </div>

            <!-- Stats -->
            <div class="tt-profile-section">
                <div class="tt-profile-section-title">Your items</div>
                <div class="tt-profile-stat-row">
                    <div class="tt-profile-stat">
                        <div class="num tt-stat-blue">
                            <asp:Label ID="lblTotal" runat="server" Text="0" />
                        </div>
                        <div class="lbl">Total</div>
                    </div>
                    <div class="tt-profile-stat">
                        <div class="num tt-stat-amber">
                            <asp:Label ID="lblLost" runat="server" Text="0" />
                        </div>
                        <div class="lbl">Lost</div>
                    </div>
                    <div class="tt-profile-stat">
                        <div class="num tt-stat-green">
                            <asp:Label ID="lblFound" runat="server" Text="0" />
                        </div>
                        <div class="lbl">Found</div>
                    </div>
                </div>
            </div>

            <!-- Change password section -->
            <div class="tt-profile-section">
                <div class="tt-profile-section-title">Change password</div>

                <asp:Panel ID="pnlMsg" runat="server" Visible="false"
                    style="padding:10px 14px;border-radius:8px;font-size:13px;margin-bottom:14px;">
                    <asp:Label ID="lblMsg" runat="server" />
                </asp:Panel>

                <div class="tt-form-group">
                    <label>Current password</label>
                    <asp:TextBox ID="txtCurrent" runat="server" CssClass="tt-input"
                        TextMode="Password" placeholder="Current password" />
                </div>
                <div class="tt-form-group">
                    <label>New password</label>
                    <asp:TextBox ID="txtNew" runat="server" CssClass="tt-input"
                        TextMode="Password" placeholder="New password" />
                </div>
                <asp:Button ID="btnChange" runat="server" Text="Update password"
                    CssClass="tt-btn-primary tt-btn-full"
                    OnClick="btnChange_Click" />
            </div>

            <!-- Logout -->
            <asp:Button ID="btnLogout" runat="server" Text="Log out"
                CssClass="tt-logout-btn"
                OnClick="btnLogout_Click" />

        </div>
    </form>
</body>
</html>