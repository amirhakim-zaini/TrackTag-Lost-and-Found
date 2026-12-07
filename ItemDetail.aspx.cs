using System;
using System.Configuration;
using System.Data.SqlClient;
using QRCoder;

namespace Fyp_Project
{
    public partial class ItemDetail : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // your existing code below...
            if (!IsPostBack)
            {
                string idParam = Request.QueryString["id"];
                if (string.IsNullOrEmpty(idParam) || !int.TryParse(idParam, out int itemId))
                {
                    ShowError("Invalid item ID.");
                    return;
                }
                LoadItem(itemId);
            }
        }

        private void LoadItem(int itemId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT ItemName, Category, Status, Contact, QRToken FROM Items WHERE ItemID = @id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", itemId);

                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        string name = reader["ItemName"].ToString();
                        string category = reader["Category"] != DBNull.Value ? reader["Category"].ToString() : "—";
                        string status = reader["Status"].ToString();
                        string contact = reader["Contact"] != DBNull.Value ? reader["Contact"].ToString() : string.Empty;
                        string token = reader["QRToken"].ToString();
                        reader.Close();

                        lblItemName.Text = Server.HtmlEncode(name);
                        lblCategory.Text = Server.HtmlEncode(category);
                        lblStatus.Text = status;

                        // Build QR URL
                        string baseUrl = ConfigurationManager.AppSettings["BaseUrl"];
                        string url = baseUrl + "/Found.aspx?token=" + token;
                        lblQRUrl.Text = url;

                        // Generate QR image
                        string base64 = GenerateQRBase64(url);
                        imgQR.ImageUrl = "data:image/png;base64," + base64;
                        hlDownload.NavigateUrl = imgQR.ImageUrl;
                        hlDownload.Attributes["download"] = "qr-" + name.Replace(" ", "-") + ".png";

                        // Contact panel
                        if (!string.IsNullOrEmpty(contact))
                        {
                            pnlContact.Visible = true;
                            lblContact.Text = Server.HtmlEncode(contact);
                        }

                        pnlDetail.Visible = true;
                    }
                    else
                    {
                        reader.Close();
                        ShowError("Item not found in the database.");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading item: " + ex.Message);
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

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            pnlDetail.Visible = false;
            lblError.Text = message;
        }
    }
}
