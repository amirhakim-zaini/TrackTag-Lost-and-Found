<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Fyp_Project.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login — TrackTag</title>
    <link href="site.css" rel="stylesheet" />
</head>
<body>
    <nav class="tt-nav">
        <a href="Default.aspx" class="tt-nav-logo">
            <span class="tt-logo-dot"></span> TrackTag
        </a>
        <ul class="tt-nav-links">
            <li><a href="Login.aspx" class="active">Login</a></li>
            <li><a href="Register.aspx">Register</a></li>
        </ul>
    </nav>

    <form id="form1" runat="server">
        <div class="tt-page">
            <div class="tt-page-title">Welcome back</div>
            <div class="tt-page-sub">Login to manage your tagged items.</div>

            <asp:Panel ID="pnlError" runat="server" Visible="false"
                style="padding:11px 15px;border-radius:8px;font-size:13px;margin-bottom:18px;
                       background:#FCEBEB;border:1px solid #F7C1C1;color:#791F1F;">
                <asp:Label ID="lblError" runat="server" />
            </asp:Panel>

            <div class="tt-form-group">
                <label>Email address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="tt-input"
                    TextMode="Email" placeholder="you@example.com" />
            </div>

            <div class="tt-form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="tt-input"
                    TextMode="Password" placeholder="Your password" />
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login"
                CssClass="tt-btn-primary tt-btn-full"
                OnClick="btnLogin_Click" />

            <div style="text-align:center;margin-top:16px;font-size:13px;color:#6b6b6b;">
                No account yet? <a href="Register.aspx">Register here</a>
            </div>
        </div>
    </form>
</body>
</html>
