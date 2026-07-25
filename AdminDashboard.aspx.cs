using System;
using System.Data.SqlClient;
using System.Web.UI;

public partial class AdminDashboard : Page
{
    // ✅ Connection string
    private string connectionString = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // ✅ Check if Admin is logged in
            if (Session["AdminName"] != null && Session["Role"] != null && Session["Role"].ToString() == "Admin")
            {
                lblAdminName.Text = Session["AdminName"].ToString();
                LoadDashboardData();
            }
            else
            {
                // ❌ No session -> Redirect to Admin Login
                Response.Redirect("Login.aspx");
            }
        }
    }

    /// <summary>
    /// ✅ Load all dashboard tiles
    /// </summary>
    private void LoadDashboardData()
    {
        try
        {
            lblTotalStudents.Text = GetApprovedStudentCount().ToString();
            lblTotalExams.Text = GetTotalExams().ToString();
            lblPendingRequests.Text = GetPendingApprovals().ToString();
        }
        catch (Exception ex)
        {
            lblTotalStudents.Text = "Error";
            lblTotalExams.Text = "Error";
            lblPendingRequests.Text = "Error";

            // Log error
            System.Diagnostics.Debug.WriteLine("Dashboard Error: " + ex.Message);
        }
    }

    /// <summary>
    /// ✅ Count of approved students from Users table
    /// </summary>
    private int GetApprovedStudentCount()
    {
        int count = 0;
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT COUNT(*) FROM Users WHERE Role = 'Student' AND Status = 'Approved'";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            count = Convert.ToInt32(cmd.ExecuteScalar());
        }
        return count;
    }

    /// <summary>
    /// ✅ Total number of exams from Exams table
    /// </summary>
    private int GetTotalExams()
    {
        int count = 0;
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT COUNT(*) FROM Exams";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            count = Convert.ToInt32(cmd.ExecuteScalar());
        }
        return count;
    }

    /// <summary>
    /// ✅ Total pending requests = Pending students (Users) + Pending exam requests (ExamRequests)
    /// </summary>
    private int GetPendingApprovals()
    {
        int pendingStudents = 0;
        int pendingExams = 0;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            // ❗Pending Students from Users table
            string studentQuery = "SELECT COUNT(*) FROM Users WHERE Role = 'Student' AND Status = 'Pending'";
            SqlCommand cmd1 = new SqlCommand(studentQuery, con);
            pendingStudents = Convert.ToInt32(cmd1.ExecuteScalar());

            // ❗Pending ExamRequests from ExamRequests table
            string examRequestQuery = "SELECT COUNT(*) FROM ExamRequests WHERE Status = 'Pending'";
            SqlCommand cmd2 = new SqlCommand(examRequestQuery, con);
            pendingExams = Convert.ToInt32(cmd2.ExecuteScalar());
        }

        return pendingStudents + pendingExams;
    }

    /// <summary>
    /// ✅ Logout button click
    /// </summary>
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Home.aspx"); // You can change this to Login.aspx or AdminLogin.aspx
    }
    protected void Unnamed1_Click(object sender, EventArgs e)
    {
        Response.Redirect("CreateAssignExams.aspx");
    }
    protected void Unnamed2_Click(object sender, EventArgs e)
    {
        Response.Redirect("AssignExam.aspx");
    }
    protected void Unnamed3_Click(object sender, EventArgs e)
    {
        Response.Redirect("EditQuestions.aspx");
    }
    protected void Unnamed4_Click(object sender, EventArgs e)
    {
        Response.Redirect("ApproveResultRelease.aspx");
    }
    protected void Unnamed5_Click(object sender, EventArgs e)
    {
        Response.Redirect("ApproveExamRequests.aspx");
    }
    protected void Unnamed6_Click(object sender, EventArgs e)
    {
        Response.Redirect("LoginHistory.aspx");
    }
    protected void Unnamed7_Click(object sender, EventArgs e)
    {
        Response.Redirect("ProctoringViolations.aspx");
    }
    protected void Unnamed8_Click(object sender, EventArgs e)
    {
        Response.Redirect("PendingRegistrations.aspx");
    }
    protected void btnLogout_Click1(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}
