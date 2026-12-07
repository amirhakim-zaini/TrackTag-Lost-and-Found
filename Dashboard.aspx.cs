using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;

namespace Fyp_Project
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetExpires(DateTime.UtcNow.AddSeconds(-1));
            Response.Cache.SetNoStore();

            if (!IsPostBack)
            {
                SetActiveFilter("All");
                LoadItems("All");
                LoadStats();
            }
        }

        protected void FilterItems(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.Button)sender;
            string filter = btn.CommandArgument;

            SetActiveFilter(filter);
            LoadItems(filter);
            LoadStats();
        }

        private void SetActiveFilter(string filter)
        {
            // Reset all to default first
            btnAll.CssClass = "tt-btn-secondary";
            btnLost.CssClass = "tt-btn-secondary";
            btnFound.CssClass = "tt-btn-secondary";

            // Set active one to orange
            switch (filter)
            {
                case "Lost":
                    btnLost.CssClass = "tt-btn-filter-active";
                    break;
                case "Found":
                    btnFound.CssClass = "tt-btn-filter-active";
                    break;
                default:
                    btnAll.CssClass = "tt-btn-filter-active";
                    break;
            }
        }

        private void LoadItems(string filter)
        {
            string query = @"SELECT 
                                ItemID,
                                ItemName,
                                ISNULL(Category,   '-') AS Category,
                                Status,
                                ISNULL(OwnerEmail, '') AS OwnerEmail,
                                ISNULL(ImagePath,  '') AS ImagePath
                             FROM Items";

            if (filter == "Lost") query += " WHERE Status = 'Lost'";
            if (filter == "Found") query += " WHERE Status = 'Found'";
            query += " ORDER BY ItemID DESC";

            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (!dt.Columns.Contains("OwnerEmail"))
                    dt.Columns.Add("OwnerEmail", typeof(string), "''");
                if (!dt.Columns.Contains("ImagePath"))
                    dt.Columns.Add("ImagePath", typeof(string), "''");

                rptItems.DataSource = dt;
                rptItems.DataBind();

                pnlEmpty.Visible = (dt.Rows.Count == 0);
            }
        }

        private void LoadStats()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                lblTotal.Text = GetCount(con, "SELECT COUNT(*) FROM Items").ToString();
                lblFound.Text = GetCount(con, "SELECT COUNT(*) FROM Items WHERE Status='Found'").ToString();
                lblLost.Text = GetCount(con, "SELECT COUNT(*) FROM Items WHERE Status='Lost'").ToString();
            }
        }

        private int GetCount(SqlConnection con, string query)
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
                return (int)cmd.ExecuteScalar();
        }
    }
}