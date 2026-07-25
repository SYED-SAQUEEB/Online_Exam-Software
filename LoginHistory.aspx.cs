using System;
using System.Data;
using System.Data.SqlClient;

public partial class LoginHistory : System.Web.UI.Page
{
    // ✅ Update your connection string
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadLoginHistory(); // Load all login history on page load
        }
    }

    // ✅ Load login history data into GridView
    void LoadLoginHistory(string usernameFilter = "")
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT Username, Role, IPAddress, LoginTime, Status FROM LoginActivity";
            if (!string.IsNullOrEmpty(usernameFilter))
            {
                query += " WHERE Username LIKE @Username";
            }
            query += " ORDER BY LoginTime DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            if (!string.IsNullOrEmpty(usernameFilter))
            {
                cmd.Parameters.AddWithValue("@Username", "%" + usernameFilter + "%");
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewLoginHistory.DataSource = dt;
            GridViewLoginHistory.DataBind();
        }
    }

    // ✅ When Search button is clicked
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string filter = txtSearch.Text.Trim();
        LoadLoginHistory(filter);
    }

    // ✅ Back to Admin Dashboard
    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
