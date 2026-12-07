<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Fyp_Project.Register" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Register — TrackTag</title>
    <link href="site.css" rel="stylesheet" />
</head>
<body>
    <nav class="tt-nav">
        <a href="Default.aspx" class="tt-nav-logo">
            <span class="tt-logo-dot"></span> TrackTag
        </a>
        <ul class="tt-nav-links">
            <li><a href="Login.aspx">Login</a></li>
            <li><a href="Register.aspx" class="active">Register</a></li>
        </ul>
    </nav>

    <form id="form1" runat="server">
        <div class="tt-page">
            <div class="tt-page-title">Create an account</div>
            <div class="tt-page-sub">Register to start tagging your belongings.</div>

            <asp:Panel ID="pnlError" runat="server" Visible="false"
                style="padding:11px 15px;border-radius:8px;font-size:13px;margin-bottom:18px;
                       background:#FCEBEB;border:1px solid #F7C1C1;color:#791F1F;">
                <asp:Label ID="lblError" runat="server" />
            </asp:Panel>

            <div class="tt-form-group">
                <label>Full name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="tt-input"
                    placeholder="e.g. Ahmad Hakim" />
            </div>

            <div class="tt-form-group">
                <label>Email address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="tt-input"
                    TextMode="Email" placeholder="you@example.com" />
            </div>

            <div class="tt-form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="tt-input"
                    TextMode="Password" placeholder="Minimum 6 characters" />
            </div>

            <div class="tt-form-group">
                <label>Confirm password</label>
                <asp:TextBox ID="txtConfirm" runat="server" CssClass="tt-input"
                    TextMode="Password" placeholder="Repeat your password" />
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Create account"
                CssClass="tt-btn-primary tt-btn-full"
                OnClick="btnRegister_Click" />

            <div style="text-align:center;margin-top:16px;font-size:13px;color:#6b6b6b;">
                Already have an account? <a href="Login.aspx">Login here</a>
            </div>
        </div>
    </form>
</body>
</html>