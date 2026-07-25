using System;
using System.Data;
using System.Data.SqlClient;

public partial class StudentViewResults : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["StudentUsername"] == null)
        {
            Response.Redirect("Login.aspx");
        }

        if (!IsPostBack)
        {
            LoadResults();
        }
    }

    void LoadResults()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT R.Score, R.TotalMarks, R.ExamDate, E.ExamTitle
                FROM Results R
                JOIN Exams E ON R.ExamID = E.ExamID
                WHERE R.StudentName = @StudentName";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@StudentName", Session["StudentUsername"].ToString());

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                gvResults.DataSource = dt;
                gvResults.DataBind();
            }
            else
            {
                // 🛑 No results found - Show SweetAlert
                string script = @"
                    <script>
                        Swal.fire({
                            icon: 'info',
                            title: 'No Results Yet',
                            text: 'Your results are not yet approved by Admin.',
                            confirmButtonColor: '#3085d6'
                        });
                    </script>";
                ClientScript.RegisterStartupScript(this.GetType(), "noResults", script);
            }
        }
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("StudentDashboard.aspx");
    }
}
