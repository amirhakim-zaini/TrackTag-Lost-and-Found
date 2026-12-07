using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;

namespace Fyp_Project
{
    public partial class Found : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;
        private string _token;

        protected void Page_Load(object sender, EventArgs e)
        {
            _token = Request.QueryString["token"];

            if (string.IsNullOrEmpty(_token))
            {
                lblTitle.Text = "Invalid QR Code";
                lblMessage.Text = "This QR code is not linked to any registered item.";
                pnlIcon.CssClass = "tt-found-icon tt-found-icon-error";
                lblIcon.Text = "X";
                return;
            }

            if (!IsPostBack)
            {
                MarkAsFound();
                LoadItem();
            }
        }

        private void MarkAsFound()
        {
            string query = @"UPDATE Items SET Status = 'Found'
                             WHERE QRToken = @token AND Status = 'Lost'";

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@token", _token);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void LoadItem()
        {
            string query = @"SELECT ItemName,
                                    ISNULL(Category, '-')   AS Category,
                                    ISNULL(Contact,  '')    AS Contact,
                                    ISNULL(OwnerEmail, '')  AS OwnerEmail,
                                    Status,
                                    ImagePath
                             FROM Items
                             WHERE QRToken = @token";

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@token", _token);
                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (!dr.Read())
                    {
                        lblTitle.Text = "Not Found";
                        lblMessage.Text = "No item matches this QR code.";
                        pnlIcon.CssClass = "tt-found-icon tt-found-icon-error";
                        lblIcon.Text = "X";
                        return;
                    }

                    string itemName = dr["ItemName"].ToString();
                    string category = dr["Category"].ToString();
                    string contact = dr["Contact"].ToString();
                    string ownerEmail = dr["OwnerEmail"].ToString();
                    string status = dr["Status"].ToString();
                    string imagePath = dr["ImagePath"] != DBNull.Value
                                        ? dr["ImagePath"].ToString() : null;

                    lblItemName.Text = Server.HtmlEncode(itemName)
                                     + " (" + Server.HtmlEncode(category) + ")";
                    lblStatus.Text = status;
                    lblMessage.Text = "This item has been scanned and marked as found. "
                                     + "Please contact the owner to return it.";

                    // Show image
                    if (!string.IsNullOrEmpty(imagePath))
                    {
                        pnlImage.Visible = true;
                        imgItem.ImageUrl = ResolveUrl(imagePath);
                    }

                    // Show contact panel
                    if (!string.IsNullOrEmpty(contact))
                    {
                        pnlContact.Visible = true;
                        lblContact.Text = Server.HtmlEncode(contact);
                    }

                    // Show Gmail contact button
                    if (!string.IsNullOrEmpty(ownerEmail))
                    {
                        pnlContactBtn.Visible = true;

                        // Build Gmail compose URL
                        string subject = Uri.EscapeDataString(
                            "I found your lost item: " + itemName);
                        string body = Uri.EscapeDataString(
                            "Hello,\n\nI found your item \"" + itemName +
                            "\" which was registered on TrackTag.\n\n" +
                            "Please contact me so we can arrange its return.\n\n" +
                            "Thank you.");

                        hlGmail.NavigateUrl = "https://mail.google.com/mail/?view=cm"
                                            + "&to=" + Uri.EscapeDataString(ownerEmail)
                                            + "&su=" + subject
                                            + "&body=" + body;

                        // Backup email display
                        lblOwnerEmailBackup.Text = ownerEmail;
                    }
                }
            }
        }
    }
}