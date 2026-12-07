<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Fyp_Project.Dashboard" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Dashboard — TrackTag</title>
    <link href="site.css" rel="stylesheet" />
</head>
<body>

    <nav class="tt-nav">
        <a href="Default.aspx" class="tt-nav-logo">
            <span class="tt-logo-dot"></span> TrackTag
        </a>
        <ul class="tt-nav-links">
            <li><a href="Default.aspx">Home</a></li>
            <% if (Session["UserID"] != null) { %>
                <li><a href="AddItem.aspx">Add Missing Item</a></li>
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
                <li><a href="Login.aspx">Login</a></li>
                <li><a href="Register.aspx">Register</a></li>
            <% } %>
        </ul>
    </nav>

    <form id="form1" runat="server">
        <div class="tt-page-wide">

            <div class="tt-dash-header">
                <h2>All items</h2>
                <a href="AddItem.aspx" class="tt-btn-primary">+ Add Missing item</a>
            </div>

            <div class="tt-stats">
                <div class="tt-stat-card">
                    <div class="tt-stat-num tt-stat-blue">
                        <asp:Label ID="lblTotal" runat="server" Text="0" />
                    </div>
                    <div class="tt-stat-lbl">Total items</div>
                </div>
                <div class="tt-stat-card">
                    <div class="tt-stat-num tt-stat-green">
                        <asp:Label ID="lblFound" runat="server" Text="0" />
                    </div>
                    <div class="tt-stat-lbl">Found</div>
                </div>
                <div class="tt-stat-card">
                    <div class="tt-stat-num tt-stat-amber">
                        <asp:Label ID="lblLost" runat="server" Text="0" />
                    </div>
                    <div class="tt-stat-lbl">Still lost</div>
                </div>
            </div>

            <!-- Filter row -->
            <div style="display:flex;gap:8px;margin-bottom:16px;flex-wrap:wrap;align-items:center;">
                <asp:Button ID="btnAll"   runat="server" Text="All"
                    CssClass="tt-btn-secondary"
                    OnClick="FilterItems" CommandArgument="All" />
                <asp:Button ID="btnLost"  runat="server" Text="Lost"
                    CssClass="tt-btn-secondary"
                    OnClick="FilterItems" CommandArgument="Lost" />
                <asp:Button ID="btnFound" runat="server" Text="Found"
                    CssClass="tt-btn-secondary"
                    OnClick="FilterItems" CommandArgument="Found" />
            </div>

            <div class="tt-table-wrap">

                <div class="tt-table-head">
                    <span>Photo</span>
                    <span>Item name</span>
                    <span>Category</span>
                    <span>Status</span>
                    <span>Action</span>
                </div>

                <asp:Repeater ID="rptItems" runat="server">
                    <ItemTemplate>
                        <div class="tt-table-row">

                            <%-- Photo --%>
                            <span>
                                <%# !string.IsNullOrEmpty(Eval("ImagePath").ToString())
                                    ? "<div style='width:64px;height:64px;overflow:hidden;border-radius:8px;border:1px solid #e4e4e0;'>"
                                      + "<img src='" + ResolveUrl(Eval("ImagePath").ToString())
                                      + "' style='width:64px;height:64px;object-fit:cover;display:block;' alt='photo' /></div>"
                                    : "<div style='width:64px;height:64px;background:#f4f5f7;border-radius:8px;"
                                      + "border:1px solid #e4e4e0;display:flex;align-items:center;"
                                      + "justify-content:center;font-size:10px;color:#bbb;text-align:center;'>No photo</div>" %>
                            </span>

                            <%-- Item name --%>
                            <span><%# Server.HtmlEncode(Eval("ItemName").ToString()) %></span>

                            <%-- Category --%>
                            <span><%# Server.HtmlEncode(Eval("Category").ToString()) %></span>

                            <%-- Status --%>
                            <span>
                                <span class='tt-badge <%# Eval("Status").ToString() == "Lost" ? "tt-badge-lost" : "tt-badge-found" %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </span>

                            <%-- Contact Owner --%>
                            <span>
                                <%# !string.IsNullOrEmpty(Eval("OwnerEmail") != null ? Eval("OwnerEmail").ToString() : "")
                                    ? "<a href='https://mail.google.com/mail/?view=cm"
                                        + "&to="   + Uri.EscapeDataString(Eval("OwnerEmail").ToString())
                                        + "&su="   + Uri.EscapeDataString("I found your lost item: " + Eval("ItemName").ToString())
                                        + "&body=" + Uri.EscapeDataString("Hello,\n\nI found your item \""
                                                   + Eval("ItemName").ToString()
                                                   + "\" registered on TrackTag.\n\nPlease contact me to arrange its return.\n\nThank you.")
                                        + "' class='tt-contact-btn' target='_blank'>&#9993; Contact Owner</a>"
                                    : "<span style='color:#bbb;font-size:12px;'>No email</span>" %>
                            </span>

                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <asp:Panel ID="pnlEmpty" runat="server" Visible="false"
                    style="padding:32px;text-align:center;color:#6b6b6b;font-size:14px;">
                    No items found. <a href="AddItem.aspx">Add one now.</a>
                </asp:Panel>

            </div>

        </div>
    </form>

</body>
</html>