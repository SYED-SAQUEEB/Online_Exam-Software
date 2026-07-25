// AddEditQuestions.aspx.cs
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class AddEditQuestions : System.Web.UI.Page
{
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
            SqlCommand cmd = new SqlCommand("SELECT ExamID, ExamTitle FROM Exams", con);
            con.Open();
            SqlDataReader rdr = cmd.ExecuteReader();
            ddlExams.DataSource = rdr;
            ddlExams.DataTextField = "ExamTitle";
            ddlExams.DataValueField = "ExamID";
            ddlExams.DataBind();
        }
        ddlExams.Items.Insert(0, new ListItem("-- Select Exam --", "0"));
    }

    protected void ddlExams_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadQuestions();
    }

    void LoadQuestions()
    {
        if (ddlExams.SelectedValue == "0") return;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE ExamID = @ExamID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ExamID", ddlExams.SelectedValue);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewQuestions.DataSource = dt;
            GridViewQuestions.DataBind();
        }
    }

    protected void btnAddQuestion_Click(object sender, EventArgs e)
    {
        if (ddlExams.SelectedValue == "0") return;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "INSERT INTO Questions (ExamID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer) " +
                           "VALUES (@ExamID, @QuestionText, @OptionA, @OptionB, @OptionC, @OptionD, @CorrectAnswer)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ExamID", ddlExams.SelectedValue);
            cmd.Parameters.AddWithValue("@QuestionText", txtQuestionText.Text.Trim());
            cmd.Parameters.AddWithValue("@OptionA", txtOptionA.Text.Trim());
            cmd.Parameters.AddWithValue("@OptionB", txtOptionB.Text.Trim());
            cmd.Parameters.AddWithValue("@OptionC", txtOptionC.Text.Trim());
            cmd.Parameters.AddWithValue("@OptionD", txtOptionD.Text.Trim());
            cmd.Parameters.AddWithValue("@CorrectAnswer", txtCorrectAnswer.Text.Trim().ToUpper());
            con.Open();
            cmd.ExecuteNonQuery();
        }

        ClearFields();
        LoadQuestions();
    }

    protected void GridViewQuestions_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        string questionText = ((Label)GridViewQuestions.Rows[e.RowIndex].Cells[0].Controls[0]).Text;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "DELETE FROM Questions WHERE QuestionText = @QuestionText AND ExamID = @ExamID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@QuestionText", questionText);
            cmd.Parameters.AddWithValue("@ExamID", ddlExams.SelectedValue);
            con.Open();
            cmd.ExecuteNonQuery();
        }

        LoadQuestions();
    }

    void ClearFields()
    {
        txtQuestionText.Text = "";
        txtOptionA.Text = "";
        txtOptionB.Text = "";
        txtOptionC.Text = "";
        txtOptionD.Text = "";
        txtCorrectAnswer.Text = "";
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
