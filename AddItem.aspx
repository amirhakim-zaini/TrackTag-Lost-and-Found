<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddItem.aspx.cs" Inherits="Fyp_Project.AddItem" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Add Item — TrackTag</title>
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
        <div class="tt-page">

            <div class="tt-page-title">Add a new item</div>
            <div class="tt-page-sub">Fill in the details below to register your item and generate its QR code.</div>

            <%-- Success banner --%>
            <asp:Panel ID="pnlSuccess" runat="server" Visible="false"
                style="padding:11px 15px;border-radius:8px;font-size:13px;margin-bottom:18px;
                       background:#EAF3DE;border:1px solid #C0DD97;color:#27500A;">
                <asp:Label ID="lblSuccess" runat="server" />
            </asp:Panel>

            <%-- Error banner --%>
            <asp:Panel ID="pnlError" runat="server" Visible="false"
                style="padding:11px 15px;border-radius:8px;font-size:13px;margin-bottom:18px;
                       background:#FCEBEB;border:1px solid #F7C1C1;color:#791F1F;">
                <asp:Label ID="lblError" runat="server" />
            </asp:Panel>

            <!-- Item name -->
            <div class="tt-form-group">
                <label for="txtItemName">Item name</label>
                <asp:TextBox
                    ID="txtItemName"
                    runat="server"
                    CssClass="tt-input"
                    placeholder="e.g. Black backpack, Car keys..." />
            </div>

            <!-- Category -->
            <div class="tt-form-group">
                <label for="ddlCategory">Category</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="tt-input">
                    <asp:ListItem Value="Bag / Luggage">Bag / Luggage</asp:ListItem>
                    <asp:ListItem Value="Keys">Keys</asp:ListItem>
                    <asp:ListItem Value="Electronics">Electronics</asp:ListItem>
                    <asp:ListItem Value="Wallet / Purse">Wallet / Purse</asp:ListItem>
                    <asp:ListItem Value="Other">Other</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Owner Email -->
            <div class="tt-form-group">
                <label for="txtOwnerEmail">Your email address</label>
                <asp:TextBox ID="txtOwnerEmail" runat="server" CssClass="tt-input"
                    TextMode="Email" placeholder="you@gmail.com" />
                <div style="font-size:12px;color:#6b6b6b;margin-top:4px;">
                    This is shown to finders so they can contact you.
                </div>
            </div>

            <!-- Item Image -->
            <div class="tt-form-group">
                <label for="fuImage">Item photo
                    <span style="font-weight:400;color:#6b6b6b;">(optional)</span>
                </label>
                <asp:FileUpload
                    ID="fuImage"
                    runat="server"
                    CssClass="tt-input"
                    accept="image/*" />
                <div style="font-size:12px;color:#6b6b6b;margin-top:4px;">
                    Accepted: JPG, PNG, GIF. Max size: 2MB.
                </div>
            </div>

            <!-- Generate button -->
            <asp:Button
                ID="btnAdd"
                runat="server"
                Text="Generate QR code"
                CssClass="tt-btn-primary tt-btn-full"
                OnClick="btnAdd_Click" />

            <!-- QR Preview panel — only visible after successful generation -->
           <asp:Panel ID="pnlQR" runat="server" Visible="false" CssClass="tt-qr-preview">
                <asp:Image
                    ID="imgQRCode"
                    runat="server"
                    Width="180px"
                    Height="180px"
                    CssClass="tt-qr-image" />
                <div class="tt-qr-caption">
                    <asp:Label ID="lblQRUrl" runat="server" />
                </div>
                <div class="tt-qr-actions">
                    <%-- Download button --%>
                    <asp:HyperLink
                        ID="hlDownload"
                        runat="server"
                        CssClass="tt-btn-primary"
                        Target="_blank">
                        Download QR Code
                    </asp:HyperLink>
                </div>
            </asp:Panel>

        </div>
    </form>

</body>
</html>
