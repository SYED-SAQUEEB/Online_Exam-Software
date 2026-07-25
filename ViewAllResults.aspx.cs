using System;
using System.Data;
using System.Data.SqlClient;

public partial class ViewAllResults : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadExamDropdown();
            LoadResults(); // Load all by default
        }
    }

    void LoadExamDropdown()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT ExamID, ExamTitle FROM Exams";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            ddlExams.DataSource = dt;
            ddlExams.DataTextField = "ExamTitle";
            ddlExams.DataValueField = "ExamID";
            ddlExams.DataBind();
            ddlExams.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- All Exams --", "0"));
        }
    }

    void LoadResults()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT R.StudentName, E.ExamTitle, R.Score, R.TotalMarks, R.ExamDate,
                       CASE 
                           WHEN R.Score >= (R.TotalMarks * 0.4) THEN 'Passed'
                           ELSE 'Failed'
                       END AS Status
                FROM Results R
                INNER JOIN Exams E ON R.ExamID = E.ExamID";

            if (ddlExams.SelectedIndex > 0)
            {
                query += " WHERE R.ExamID = @ExamID";
            }

            SqlCommand cmd = new SqlCommand(query, con);
            if (ddlExams.SelectedIndex > 0)
            {
                cmd.Parameters.AddWithValue("@ExamID", ddlExams.SelectedValue);
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewResults.DataSource = dt;
            GridViewResults.DataBind();
        }
    }

    protected void ddlExams_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadResults();
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
