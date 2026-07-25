using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Login : Page
{
    // ✅ Update your SQL Server connection string
    private string connectionString = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Clear session on login page load
            Session.Clear();
            Session.Abandon();

            // Clear error messages
            litStudentError.Text = "";
            litAdminError.Text = "";
        }
    }

    // ✅ Student Login Button Click
    // Student Login Handler
    protected void btnStudentLogin_Click(object sender, EventArgs e)
    {
        string username = txtStudentUsername.Text.Trim();
        string password = txtStudentPassword.Text;
        string role = "Student";

        string fullName = "";
        if (AuthenticateUser(username, password, role, out fullName))
        {
            Session["UserID"] = username;
            Session["Username"] = username;
            Session["Role"] = role;
            Session["StudentName"] = fullName;

            Response.Redirect("StudentDashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        else
        {
            litStudentError.Text = "❌ Invalid student username, password, or account not approved.";
        }
    }

    // Admin Login Handler
    protected void btnAdminLogin_Click(object sender, EventArgs e)
    {
        string username = txtAdminUsername.Text.Trim();
        string password = txtAdminPassword.Text;
        string role = "Admin";

        string fullName = "";
        if (AuthenticateUser(username, password, role, out fullName))
        {
            Session["UserID"] = username;
            Session["Username"] = username;
            Session["Role"] = role;
            Session["AdminName"] = fullName;

            Response.Redirect("AdminDashboard.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
        else
        {
            litAdminError.Text = "❌ Invalid admin username, password, or account not approved.";
        }
    }


    // ✅ Authenticate user (both Student/Admin)
    private bool AuthenticateUser(string username, string password, string role, out string fullName)
    {
        fullName = string.Empty;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"SELECT FullName FROM Users 
                         WHERE Username = @Username 
                         AND Password = @Password 
                         AND Role = @Role 
                         AND Status = 'Approved'";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Username", username);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@Role", role);

                try
                {
                    con.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        fullName = result.ToString();
                        return true;
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Login DB Error: " + ex.Message);

                    if (role == "Student")
                        litStudentError.Text = "⚠️ Database error during login. Please try again.";
                    else
                        litAdminError.Text = "⚠️ Database error during login. Please try again.";
                }
            }
        }

        return false;
    }


    // ✅ Reusable redirect handler (e.g., sidebar buttons)
    protected void btnRedirect_Click(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        string targetPage = btn.CommandArgument;

        if (!string.IsNullOrEmpty(targetPage))
        {
            Response.Redirect(targetPage, false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
