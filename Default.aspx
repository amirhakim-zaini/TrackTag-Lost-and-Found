<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Fyp_Project.Default" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>TrackTag — Lost &amp; Found QR System</title>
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

    <!-- HERO -->
    <section class="tt-hero">
        <div class="tt-hero-badge">QR-powered item tracking</div>
        <h1>Never lose your belongings<br /><span>ever again</span></h1>
        <p>Tag your items with a unique QR code. When someone finds it, they scan — and the status updates instantly.</p>
        <div class="tt-hero-actions">
            <a href="AddItem.aspx" class="tt-btn-primary">Add an item</a>
            <a href="Dashboard.aspx" class="tt-btn-secondary">View all items</a>
        </div>
    </section>

    <!-- STATS -->
    <form id="form1" runat="server">
        <div class="tt-home-stats">
            <div class="tt-home-stat">
                <div class="num tt-stat-blue">
                    <asp:Label ID="lblTotalCount" runat="server" Text="0" />
                </div>
                <div class="lbl">Items registered</div>
            </div>
            <div class="tt-home-stat">
                <div class="num tt-stat-green">
                    <asp:Label ID="lblFoundCount" runat="server" Text="0" />
                </div>
                <div class="lbl">Items found</div>
            </div>
            <div class="tt-home-stat">
                <div class="num tt-stat-amber">
                    <asp:Label ID="lblLostCount" runat="server" Text="0" />
                </div>
                <div class="lbl">Still missing</div>
            </div>
        </div>
    </form>

    <!-- HOW IT WORKS -->
    <section class="tt-how">
        <div class="tt-section-title">How it works</div>
        <div class="tt-steps">
            <div class="tt-step-card">
                <div class="tt-step-num">1</div>
                <h3>Register your item</h3>
                <p>Enter the item name and generate a unique QR code linked to it in our database.</p>
            </div>
            <div class="tt-step-card">
                <div class="tt-step-num">2</div>
                <h3>Attach the QR code</h3>
                <p>Print and stick the QR tag onto your bag, keys, laptop, or any valuables.</p>
            </div>
            <div class="tt-step-card">
                <div class="tt-step-num">3</div>
                <h3>Get reunited</h3>
                <p>Anyone who finds it can scan the code — the item status updates to Found instantly.</p>
            </div>
        </div>
    </section>

</body>
</html>
