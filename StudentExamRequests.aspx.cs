using System;
using System.Data;
using System.Data.SqlClient;

public partial class StudentExamRequests : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
       // if (Session["StudentUsername"] == null)
        {
          //  Response.Redirect("Login.aspx");
            //return;
        }

        //if (!IsPostBack)
        {
           // LoadRequests();
        }
    }

    private void LoadRequests()
    {
        string username = Session["StudentUsername"].ToString();

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT StudentName, RollNo, MainCourse, ExamDate, ExamTime, Status FROM ExamRequests WHERE StudentName = @Username";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Username", username);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvRequests.DataSource = dt;
            gvRequests.DataBind();
        }
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("StudentDashboard.aspx");
    }

}
