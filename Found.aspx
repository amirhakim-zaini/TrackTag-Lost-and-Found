<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Found.aspx.cs" Inherits="Fyp_Project.Found" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Item Found — TrackTag</title>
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
        <div class="tt-found-card">

            <asp:Panel ID="pnlIcon" runat="server" CssClass="tt-found-icon tt-found-icon-success">
                <asp:Label ID="lblIcon" runat="server" Text="&#10003;"
                    style="font-size:28px;font-weight:700;color:#27500A;" />
            </asp:Panel>

            <asp:Label ID="lblTitle" runat="server" CssClass="tt-found-title" Text="Item Found!" />

            <asp:Label ID="lblItemName" runat="server" CssClass="tt-found-item" />

            <!-- Item Image -->
            <asp:Panel ID="pnlImage" runat="server" Visible="false"
                style="margin-bottom:20px;text-align:center;">
                <asp:Image ID="imgItem" runat="server"
                    style="max-width:100%;max-height:300px;border-radius:12px;
                           border:1px solid #e0e0e0;box-shadow:0 2px 8px rgba(0,0,0,0.1);" />
            </asp:Panel>

            <asp:Label ID="lblStatus" runat="server" CssClass="tt-status-pill tt-pill-found" />

            <div class="tt-found-msg">
                <asp:Label ID="lblMessage" runat="server" />
            </div>

            <asp:Panel ID="pnlContact" runat="server" Visible="false"
                style="margin-bottom:20px;padding:12px 16px;background:#f4f5f7;
                       border-radius:8px;font-size:13px;color:#555;">
                <strong>Owner contact:&nbsp;</strong>
                <asp:Label ID="lblContact" runat="server" />
            </asp:Panel>

            <!-- Contact Owner button -->
            <asp:Panel ID="pnlContactBtn" runat="server" Visible="false"
                style="margin-top:16px;width:100%;text-align:center;">

                <%-- Opens Gmail with pre-filled message --%>
                <asp:HyperLink ID="hlGmail" runat="server"
                    CssClass="tt-btn-primary tt-btn-full"
                    Target="_blank"
                    style="display:block;margin-bottom:10px;">
                    📧 Contact Owner via Gmail
                </asp:HyperLink>

                <%-- Backup: show email manually --%>
                <div style="font-size:12px;color:#6b6b6b;margin-top:6px;">
                    Or email directly:
                    <asp:Label ID="lblOwnerEmailBackup" runat="server"
                        style="color:#1a73e8;font-weight:600;" />
                </div>
            </asp:Panel>

            <a href="Default.aspx" class="tt-btn-secondary">Back to home</a>

        </div>
    </form>
</body>
</html>