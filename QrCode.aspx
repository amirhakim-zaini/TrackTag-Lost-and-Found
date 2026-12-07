<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QrCode.aspx.cs" Inherits="Fyp_Project.QrCode" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>QR Code Generator</title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="text-align:center; margin-top:50px;">
            
            <h2>QR Code Generator</h2>

            <asp:Button 
                ID="btnGenerate" 
                runat="server" 
                Text="Generate QR" 
                OnClick="btnGenerate_Click" />

            <br /><br />

            <asp:Image 
                ID="imgQRCode" 
                runat="server" 
                Width="200px" 
                Height="200px" />

            <br /><br />

            <asp:Label 
                ID="lblLink" 
                runat="server" 
                ForeColor="Blue" />

        </div>
    </form>
</body>
</html>