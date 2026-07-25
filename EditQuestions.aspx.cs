using System;
using System.Data;
using System.Data.SqlClient;

public partial class EditQuestions : System.Web.UI.Page
{    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadExamDropdown();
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
            ddlExams.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Exam --", "0"));
        }
    }

    void LoadQuestions()
    {
        if (ddlExams.SelectedIndex == 0) return;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT * FROM Questions WHERE ExamID = @ExamID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ExamID", ddlExams.SelectedValue);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewQuestions.DataSource = dt;
            GridViewQuestions.DataBind();
        }
    }

    protected void ddlExams_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadQuestions();
    }

    protected void GridViewQuestions_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
    {
        GridViewQuestions.EditIndex = e.NewEditIndex;
        LoadQuestions();
    }

    protected void GridViewQuestions_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
    {
        GridViewQuestions.EditIndex = -1;
        LoadQuestions();
    }

    protected void GridViewQuestions_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
    {
        int qID = Convert.ToInt32(GridViewQuestions.DataKeys[e.RowIndex].Value);
        string optionA = ((System.Web.UI.WebControls.TextBox)GridViewQuestions.Rows[e.RowIndex].Cells[1].Controls[0]).Text.Trim();
        string optionB = ((System.Web.UI.WebControls.TextBox)GridViewQuestions.Rows[e.RowIndex].Cells[2].Controls[0]).Text.Trim();
        string optionC = ((System.Web.UI.WebControls.TextBox)GridViewQuestions.Rows[e.RowIndex].Cells[3].Controls[0]).Text.Trim();
        string optionD = ((System.Web.UI.WebControls.TextBox)GridViewQuestions.Rows[e.RowIndex].Cells[4].Controls[0]).Text.Trim();
        string correct = ((System.Web.UI.WebControls.TextBox)GridViewQuestions.Rows[e.RowIndex].Cells[5].Controls[0]).Text.Trim();

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE Questions SET OptionA=@A, OptionB=@B, OptionC=@C, OptionD=@D, CorrectOption=@Correct WHERE QuestionID=@QID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@A", optionA);
            cmd.Parameters.AddWithValue("@B", optionB);
            cmd.Parameters.AddWithValue("@C", optionC);
            cmd.Parameters.AddWithValue("@D", optionD);
            cmd.Parameters.AddWithValue("@Correct", correct);
            cmd.Parameters.AddWithValue("@QID", qID);
            con.Open();
            cmd.ExecuteNonQuery();
        }

        GridViewQuestions.EditIndex = -1;
        LoadQuestions();
    }

    protected void GridViewQuestions_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        int qID = Convert.ToInt32(GridViewQuestions.DataKeys[e.RowIndex].Value);
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "DELETE FROM Questions WHERE QuestionID=@QID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@QID", qID);
            con.Open();
            cmd.ExecuteNonQuery();
        }

        LoadQuestions();
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
