using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace Fyp_Project
{
    public partial class Profile : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Redirect to login if not logged in
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
                LoadProfile();
        }

        private void LoadProfile()
        {
            string name = Session["UserName"].ToString();
            string email = Session["Email"].ToString();

            lblName.Text = name;
            lblEmail.Text = email;
            lblInitial.Text = name.Substring(0, 1).ToUpper();

            // Load item stats for this user
            string userID = Session["UserID"].ToString();
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                lblTotal.Text = GetCount(con,
                    "SELECT COUNT(*) FROM Items WHERE UserID=@id", userID);
                lblLost.Text = GetCount(con,
                    "SELECT COUNT(*) FROM Items WHERE UserID=@id AND Status='Lost'", userID);
                lblFound.Text = GetCount(con,
                    "SELECT COUNT(*) FROM Items WHERE UserID=@id AND Status='Found'", userID);
            }
        }

        private string GetCount(SqlConnection con, string query, string userID)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@id", userID);
                return cmd.ExecuteScalar().ToString();
            }
        }

        protected void btnChange_Click(object sender, EventArgs e)
        {
            string current = txtCurrent.Text;
            string newPass = txtNew.Text;

            if (string.IsNullOrEmpty(current) || string.IsNullOrEmpty(newPass))
            {
                ShowMsg("Please fill in both fields.", false);
                return;
            }

            if (newPass.Length < 6)
            {
                ShowMsg("New password must be at least 6 characters.", false);
                return;
            }

            string currentHash = HashPassword(current);
            string userID = Session["UserID"].ToString();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Verify current password
                SqlCommand check = new SqlCommand(
                    "SELECT COUNT(*) FROM Users WHERE UserID=@id AND PasswordHash=@hash", con);
                check.Parameters.AddWithValue("@id", userID);
                check.Parameters.AddWithValue("@hash", currentHash);

                if ((int)check.ExecuteScalar() == 0)
                {
                    ShowMsg("Current password is incorrect.", false);
                    return;
                }

                // Update password
                string newHash = HashPassword(newPass);
                SqlCommand update = new SqlCommand(
                    "UPDATE Users SET PasswordHash=@hash WHERE UserID=@id", con);
                update.Parameters.AddWithValue("@hash", newHash);
                update.Parameters.AddWithValue("@id", userID);
                update.ExecuteNonQuery();
            }

            ShowMsg("Password updated successfully.", true);
            txtCurrent.Text = string.Empty;
            txtNew.Text = string.Empty;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        private void ShowMsg(string msg, bool success)
        {
            lblMsg.Text = msg;
            pnlMsg.Visible = true;
            pnlMsg.Style["background"] = success ? "#EAF3DE" : "#FCEBEB";
            pnlMsg.Style["border"] = success
                ? "1px solid #C0DD97" : "1px solid #F7C1C1";
            pnlMsg.Style["color"] = success ? "#27500A" : "#791F1F";
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes) sb.Append(b.ToString("x2"));
                return sb.ToString();
            }
        }
    }
}