using System;
using System.Data;
using System.Data.SqlClient;

public partial class ExamRequests : System.Web.UI.Page
{
    // ✅ Updated connection string for AITPortalDB
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // ✅ Session check
            if (Session["StudentUsername"] != null)
            {
                string username = Session["StudentUsername"].ToString();
                LoadProfile(username);
                LoadExamRequests(username);
            }
            else
            {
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
            object result = cmd.ExecuteScalar();
            string fullName = result != null ? result.ToString() : "";
            con.Close();

            lblStudent.Text = fullName;
        }
    }

    void LoadExamRequests(string username)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            try
            {
                string getNameQuery = "SELECT FullName FROM Users WHERE Username = @Username";
                SqlCommand getNameCmd = new SqlCommand(getNameQuery, con);
                getNameCmd.Parameters.AddWithValue("@Username", username);

                con.Open();
                object result = getNameCmd.ExecuteScalar();
                string fullName = result != null ? result.ToString() : "";
                con.Close();

                if (!string.IsNullOrEmpty(fullName))
                {
                    string query = @"SELECT ExamDate, MainCourse, SubCourse, Status 
                                     FROM ExamRequests 
                                     WHERE StudentName = @Name 
                                     ORDER BY ExamDate";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Name", fullName);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvExamRequests.DataSource = dt;
                    gvExamRequests.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Response.Redirect("Login.aspx");
    }
}
