using System;
using System.Data;
using System.Data.SqlClient;

public partial class CreateAssignExams : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadExams();
        }
    }

    void LoadExams()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT * FROM Exams ORDER BY ExamID DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewExams.DataSource = dt;
            GridViewExams.DataBind();
        }
    }

    protected void btnCreate_Click(object sender, EventArgs e)
    {
        string title = txtExamTitle.Text.Trim();
        string dateStr = txtExamDate.Text.Trim();
        int duration, marks;
        DateTime examDate;

        // Validate input
        if (!DateTime.TryParse(dateStr, out examDate) ||
            !int.TryParse(txtDuration.Text.Trim(), out duration) ||
            !int.TryParse(txtTotalMarks.Text.Trim(), out marks))
        {
            // Optionally show a validation message here
            return;
        }

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "INSERT INTO Exams (ExamTitle, ExamDate, DurationMinutes, TotalMarks) VALUES (@Title, @Date, @Duration, @Marks)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Title", title);
            cmd.Parameters.AddWithValue("@Date", examDate);
            cmd.Parameters.AddWithValue("@Duration", duration);
            cmd.Parameters.AddWithValue("@Marks", marks);
            con.Open();
            cmd.ExecuteNonQuery();
        }

        // Clear form
        txtExamTitle.Text = "";
        txtExamDate.Text = "";
        txtDuration.Text = "";
        txtTotalMarks.Text = "";

        LoadExams(); // Refresh grid
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
