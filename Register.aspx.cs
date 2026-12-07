using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace Fyp_Project
{
    public partial class Register : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
                Response.Redirect("Dashboard.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim().ToLower();
            string password = txtPassword.Text;
            string confirm = txtConfirm.Text;

            // Validate
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(password))
            {
                ShowError("All fields are required.");
                return;
            }

            if (password != confirm)
            {
                ShowError("Passwords do not match.");
                return;
            }

            if (password.Length < 6)
            {
                ShowError("Password must be at least 6 characters.");
                return;
            }

            // Check if email already exists
            if (EmailExists(email))
            {
                ShowError("An account with this email already exists.");
                return;
            }

            // Hash password and save
            string hash = HashPassword(password);
            SaveUser(name, email, hash);

            // Auto login after register
            Session["UserID"] = GetUserID(email);
            Session["UserName"] = name;
            Session["Email"] = email;

            Response.Redirect("Default.aspx");
        }

        private bool EmailExists(string email)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT COUNT(*) FROM Users WHERE Email = @email", con))
            {
                cmd.Parameters.AddWithValue("@email", email);
                con.Open();
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        private void SaveUser(string name, string email, string hash)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO Users (FullName, Email, PasswordHash) VALUES (@name, @email, @hash)", con))
            {
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@hash", hash);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private int GetUserID(string email)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT UserID FROM Users WHERE Email = @email", con))
            {
                cmd.Parameters.AddWithValue("@email", email);
                con.Open();
                return (int)cmd.ExecuteScalar();
            }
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

        private void ShowError(string msg)
        {
            lblError.Text = msg;
            pnlError.Visible = true;
        }
    }
}