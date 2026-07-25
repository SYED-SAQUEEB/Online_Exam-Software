using System;
using System.Data;
using System.Data.SqlClient;

public partial class ProctoringViolations : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadExamDropdown();
            LoadViolations(); // All by default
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

    void LoadViolations()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT V.StudentName, E.ExamTitle, V.ViolationType, V.ViolationTime, V.ScreenshotPath
                FROM ProctoringViolations V
                INNER JOIN Exams E ON V.ExamID = E.ExamID";

            if (ddlExams.SelectedIndex > 0)
            {
                query += " WHERE V.ExamID = @ExamID";
            }

            SqlCommand cmd = new SqlCommand(query, con);
            if (ddlExams.SelectedIndex > 0)
            {
                cmd.Parameters.AddWithValue("@ExamID", ddlExams.SelectedValue);
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewViolations.DataSource = dt;
            GridViewViolations.DataBind();
        }
    }

    protected void ddlExams_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadViolations();
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
