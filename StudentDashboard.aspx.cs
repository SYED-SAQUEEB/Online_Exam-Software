using System;
using System.Data.SqlClient;

public partial class StudentDashboard : System.Web.UI.Page
{
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // ✅ Check student session
            if (Session["Username"] != null && Session["Role"] != null && Session["Role"].ToString() == "Student")
            {
                string username = Session["Username"].ToString();
                LoadProfile(username);
            }
            else
            {
                // ❌ Not logged in or not a student – redirect
                Response.Redirect("Login.aspx");
            }
        }
    }

    void LoadProfile(string username)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT FullName FROM Users WHERE Username = @Username";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Username", username);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblUser.Text = dr["FullName"].ToString();
            }
            dr.Close();
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Home.aspx");
    }
}
