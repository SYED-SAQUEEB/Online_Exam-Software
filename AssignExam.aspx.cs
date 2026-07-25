using System;
using System.Data.SqlClient;
using System.Web.UI;

public partial class AssignExam : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Optional session check
            // if (Session["Admin"] == null)
            //     Response.Redirect("AdminLogin.aspx");
        }
    }

    protected void txtStudentID_TextChanged(object sender, EventArgs e)
    {
        string input = txtStudentID.Text.Trim();

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT TOP 1 * FROM Students WHERE StudentID = @input OR Email = @input";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@input", input);

            try
            {
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtStudentName.Text = reader["StudentName"].ToString();
                    txtEmail.Text = reader["Email"].ToString();
                    txtContact.Text = reader["Contact"].ToString();

                    ScriptManager.RegisterStartupScript(this, GetType(), "Found",
                        "Swal.fire({ icon: 'success', title: 'Student Found', text: 'Details auto-filled successfully.' });", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "NotFound",
                        "Swal.fire({ icon: 'error', title: 'Not Found', text: 'No student found.' });", true);
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "DBError",
                    "Swal.fire({ icon: 'error', title: 'Error', text: '" + ex.Message.Replace("'", "\\'") + "' });", true);
            }
        }
    }

    protected void btnAssign_Click(object sender, EventArgs e)
    {
        string studentID = txtStudentID.Text.Trim();
        string studentName = txtStudentName.Text.Trim();
        string email = txtEmail.Text.Trim();
        string contact = txtContact.Text.Trim();
        string examName = txtExamName.Text.Trim();
        string examDate = txtExamDate.Text;
        string examTime = txtExamTime.Text;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "INSERT INTO AssignedExams (StudentID, StudentName, Email, Contact, ExamName, ExamDate, ExamTime) " +
                           "VALUES (@StudentID, @StudentName, @Email, @Contact, @ExamName, @ExamDate, @ExamTime)";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@StudentID", studentID);
            cmd.Parameters.AddWithValue("@StudentName", studentName);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Contact", contact);
            cmd.Parameters.AddWithValue("@ExamName", examName);
            cmd.Parameters.AddWithValue("@ExamDate", examDate);
            cmd.Parameters.AddWithValue("@ExamTime", examTime);

            try
            {
                conn.Open();
                cmd.ExecuteNonQuery();

                ScriptManager.RegisterStartupScript(this, GetType(), "Success",
                    "Swal.fire({ icon: 'success', title: 'Exam Assigned', text: 'Exam assigned successfully!' });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "Error",
                    "Swal.fire({ icon: 'error', title: 'Error', text: '" + ex.Message.Replace("'", "\\'") + "' });", true);
            }
        }
    }
}
