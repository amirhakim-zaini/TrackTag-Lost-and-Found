using System;
using QRCoder;

namespace Fyp_Project
{
    public partial class QrCode : System.Web.UI.Page
    {
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            // Generate unique token
            string token = Guid.NewGuid().ToString();

            // 🔴 CHANGE IP + PORT IF DIFFERENT
            string url = "http://10.62.113.49:44300/Found.aspx?token=" + token;

            GenerateQRCode(url);

            // Show link (for testing)
            lblLink.Text = url;
        }

        private void GenerateQRCode(string text)
        {
            using (QRCodeGenerator qrGenerator = new QRCodeGenerator())
            {
                QRCodeData qrCodeData = qrGenerator.CreateQrCode(
                    text,
                    QRCodeGenerator.ECCLevel.Q
                );

                Base64QRCode qrCode = new Base64QRCode(qrCodeData);

                string qrCodeImageAsBase64 = qrCode.GetGraphic(7);

                imgQRCode.ImageUrl = "data:image/png;base64," + qrCodeImageAsBase64;
            }
        }
    }
}