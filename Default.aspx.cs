using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Fyp_Project
{
    public partial class Default : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["DBConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        private void LoadStats()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Total items
                    SqlCommand cmdTotal = new SqlCommand("SELECT COUNT(*) FROM Items", con);
                    lblTotalCount.Text = cmdTotal.ExecuteScalar().ToString();

                    // Found items
                    SqlCommand cmdFound = new SqlCommand("SELECT COUNT(*) FROM Items WHERE Status = 'Found'", con);
                    lblFoundCount.Text = cmdFound.ExecuteScalar().ToString();

                    // Lost items
                    SqlCommand cmdLost = new SqlCommand("SELECT COUNT(*) FROM Items WHERE Status = 'Lost'", con);
                    lblLostCount.Text = cmdLost.ExecuteScalar().ToString();
                }
            }
            catch
            {
                // If DB is unavailable, leave counts at 0
                lblTotalCount.Text = "0";
                lblFoundCount.Text = "0";
                lblLostCount.Text = "0";
            }
        }
    }
}