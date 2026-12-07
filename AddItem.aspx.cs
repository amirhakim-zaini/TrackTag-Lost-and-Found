using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using QRCoder;

namespace Fyp_Project
{
    public partial class AddItem : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            pnlSuccess.Visible = false;
            pnlError.Visible = false;
            pnlQR.Visible = false;

            string itemName = txtItemName.Text.Trim();
            if (string.IsNullOrEmpty(itemName))
            {
                lblError.Text = "Please enter an item name.";
                pnlError.Visible = true;
                return;
            }

            string category = ddlCategory.SelectedValue;
            string ownerEmail = txtOwnerEmail.Text.Trim();
            string token = Guid.NewGuid().ToString();

            // Handle image upload
            string imagePath = null;
            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLower();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".gif")
                {
                    lblError.Text = "Only JPG, PNG or GIF images are allowed.";
                    pnlError.Visible = true;
                    return;
                }

                if (fuImage.PostedFile.ContentLength > 2 * 1024 * 1024)
                {
                    lblError.Text = "Image must be smaller than 2MB.";
                    pnlError.Visible = true;
                    return;
                }

                string uploadFolder = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadFolder))
                    Directory.CreateDirectory(uploadFolder);

                string fileName = token + ext;
                fuImage.SaveAs(Path.Combine(uploadFolder, fileName));
                imagePath = "~/Uploads/" + fileName;
            }

            try
            {
                SaveItem(itemName, category, ownerEmail, token, imagePath);
            }
            catch (Exception ex)
            {
                lblError.Text = "Database error — " + ex.Message;
                pnlError.Visible = true;
                return;
            }

            string baseUrl = ConfigurationManager.AppSettings["BaseUrl"];
            string url = baseUrl.TrimEnd('/') + "/Found.aspx?token=" + token
                       + "&ngrok-skip-browser-warning=true";

            try
            {
                string base64 = GenerateQRBase64(url);
                imgQRCode.ImageUrl = "data:image/png;base64," + base64;

                // Pass base64 to download link
                hlDownload.NavigateUrl = "data:image/png;base64," + base64;
            }
            catch (Exception ex)
            {
                lblError.Text = "QR error — " + ex.Message;
                pnlError.Visible = true;
                return;
            }

            lblSuccess.Text = "<strong>" + Server.HtmlEncode(itemName) + "</strong> registered.";
            pnlSuccess.Visible = true;
            lblQRUrl.Text = url;
            pnlQR.Visible = true;

            txtItemName.Text = string.Empty;
            txtOwnerEmail.Text = string.Empty;
        }

        private void SaveItem(string name, string category,
                              string ownerEmail, string token, string imagePath)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = @"INSERT INTO Items
                                    (ItemName, Category, OwnerEmail, Status, QRToken, ImagePath, UserID)
                                 VALUES
                                    (@name, @category, @ownerEmail, 'Lost', @token, @imagePath, @userID)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@category", (object)category ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@ownerEmail", string.IsNullOrEmpty(ownerEmail)
                                                           ? (object)DBNull.Value : ownerEmail);
                cmd.Parameters.AddWithValue("@token", token);
                cmd.Parameters.AddWithValue("@imagePath", (object)imagePath ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@userID", Session["UserID"] != null
                                                           ? (object)Session["UserID"] : DBNull.Value);
                cmd.ExecuteNonQuery();
            }
        }

        private string GenerateQRBase64(string text)
        {
            using (QRCodeGenerator qrGenerator = new QRCodeGenerator())
            {
                QRCodeData data = qrGenerator.CreateQrCode(text, QRCodeGenerator.ECCLevel.Q);
                Base64QRCode qr = new Base64QRCode(data);
                return qr.GetGraphic(10);
            }
        }
    }
}