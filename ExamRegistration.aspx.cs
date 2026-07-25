using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Globalization;

public partial class ExamRegistration : System.Web.UI.Page
{
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Pre-fill student info from session if available
            if (Session["StudentUsername"] != null)
            {
                txtName.Text = GetStudentFullName(Session["StudentUsername"].ToString());
                txtRollNo.Text = GetStudentRollNo(Session["StudentUsername"].ToString());
            }
        }
    }

    protected void ddlMainCourse_SelectedIndexChanged(object sender, EventArgs e)
    {
        ddlSubCourse.Items.Clear();
        string mainCourse = ddlMainCourse.SelectedValue;
        List<string> subCourses = new List<string>();

        switch (mainCourse)
        {
            case "DSD-06":
            case "DSD-12":
                subCourses.AddRange(new[] { "C", "C++", "java", "SQL", "C#", "HTML", "CSS", "JavaScript" });
                if (mainCourse == "DSD-12")
                    subCourses.AddRange(new[] { "ASP.NET", "MVC", "Bootstrap", "Angular-Js" });
                break;

            case "DSD-12 v3.0":
                subCourses.AddRange(new[] {
                    "C", "C++", "SQL", "C#", "HTML", "CSS", "JavaScript", "ASP.NET",
                    "MVC", "PHP", "MYSQL", "Bootstrap", "Angular-Js"
                });
                break;

            case "Data Science":
                subCourses.AddRange(new[] { "Advance Excel", "SQL", "Python", "Power bi", "Tableau" });
                break;

            case "MERN STACK":
                subCourses.AddRange(new[] { "PYTHON", "HTML", "CSS", "JavaScript", "BOOTSTRAP", "REACT JS", "MONGODB" });
                break;

            case "Single Course":
                subCourses.AddRange(new[] {
                    "Basic 2Month", "Basic 3Month", "C", "C++", "Java", "SQL", "C#", "HTML", "CSS", "JavaScript",
                    "ASP.NET", "MVC", "PHP", "MYSQL", "Bootstrap", "Angular-js", "Data Structures",
                    "Angular-Ts", "AI with Python", "ReactJS", "React", "Python"
                });
                break;

            case "Diploma in Cloud Computing with AI [DCC+AI]":
                subCourses.AddRange(new[] {
                    "PC Support Skills & Operating Systems", "Network Essentials & Windows Server", "Linux Administration",
                    "CCNA [Routing & Switching]", "AWS Cloud Computing", "Artificial Intelligence"
                });
                break;

            case "Cybersecurity Professional":
                subCourses.AddRange(new[] {
                    "Linux and Network Security Intro", "Cybersecurity Essentials", "Cybersecurity Advanced"
                });
                break;

            case "CCNA Training v1.1":
                subCourses.AddRange(new[] { "CCNA - Intermediate", "CCNA – Routing & Switching" });
                break;

            case "Linux Administration":
                subCourses.AddRange(new[] { "Basic Linux", "Advanced Linux" });
                break;

            case "AWS Cloud Associate":
                subCourses.AddRange(new[] { "Basics of Cloud Computing", "AWS Cloud Administration" });
                break;

            case "Azure Cloud Administrator":
                subCourses.AddRange(new[] { "Basics of Azure Cloud Computing", "Azure Cloud Administration" });
                break;
        }

        ddlSubCourse.Items.Add("-- Select --");
        foreach (var item in subCourses)
        {
            ddlSubCourse.Items.Add(item);
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string studentName = txtName.Text.Trim();
        string rollNo = txtRollNo.Text.Trim();
        string progressCode = txtProgressCode.Text.Trim();
        string mainCourse = ddlMainCourse.SelectedValue;
        string subCourse = ddlSubCourse.SelectedValue;
        bool autoAttempt = chkAutoAttempt.Checked;

        DateTime examDate;
        if (!DateTime.TryParse(txtExamDate.Text, out examDate))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please select a valid Exam Date.');", true);
            return;
        }

        string examDay = examDate.ToString("dddd", new CultureInfo("en-US"));
        DateTime formDate = DateTime.Now;
        string formDay = formDate.ToString("dddd");
        TimeSpan formTime = DateTime.Now.TimeOfDay;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"INSERT INTO ExamRequests 
                            (StudentName, RollNo, ProgressCode, MainCourse, SubCourse, AutoAttempt, 
                             ExamDate, ExamDay, FormFillDate, FormFillDay, FormFillTime, Status)
                             VALUES 
                            (@Name, @Roll, @Code, @Main, @Sub, @Auto, 
                             @EDate, @EDay, @FDate, @FDay, @FTime, @Status)";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", studentName);
            cmd.Parameters.AddWithValue("@Roll", rollNo);
            cmd.Parameters.AddWithValue("@Code", progressCode);
            cmd.Parameters.AddWithValue("@Main", mainCourse);
            cmd.Parameters.AddWithValue("@Sub", subCourse);
            cmd.Parameters.AddWithValue("@Auto", autoAttempt);
            cmd.Parameters.AddWithValue("@EDate", examDate);
            cmd.Parameters.AddWithValue("@EDay", examDay);
            cmd.Parameters.AddWithValue("@FDate", formDate);
            cmd.Parameters.AddWithValue("@FDay", formDay);
            cmd.Parameters.AddWithValue("@FTime", formTime);
            cmd.Parameters.AddWithValue("@Status", "Pending");

            con.Open();
            cmd.ExecuteNonQuery();
        }

        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Exam registration submitted successfully!');", true);
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Response.Redirect("Home.aspx");
    }

    // Optional: Get full name and roll number from DB if needed
    private string GetStudentFullName(string username)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT FullName FROM Users WHERE Username = @U";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@U", username);
            con.Open();
            object result = cmd.ExecuteScalar();
            return result != null ? result.ToString() : "";
        }
    }

    private string GetStudentRollNo(string username)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT RollNo FROM ExamRequests WHERE StudentName = (SELECT FullName FROM Users WHERE Username = @U)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@U", username);
            con.Open();
            object result = cmd.ExecuteScalar();
            return result != null ? result.ToString() : "";
        }
    }
}
