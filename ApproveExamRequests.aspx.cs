using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ApproveExamRequests : System.Web.UI.Page
{
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadRequests();
        }
    }

    void LoadRequests()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT RequestID, StudentName, SubCourse, ExamDate FROM ExamRequests WHERE Status = 'Pending'";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewRequests.DataSource = dt;
            GridViewRequests.DataBind();
        }
    }

    protected void GridViewRequests_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Approve" || e.CommandName == "Reject")
        {
            int rowIndex = Convert.ToInt32(e.CommandArgument);
            GridViewRow row = GridViewRequests.Rows[rowIndex];
            string requestId = row.Cells[0].Text;

            string status = e.CommandName == "Approve" ? "Approved" : "Rejected";
            UpdateRequestStatus(requestId, status);
            LoadRequests(); // Refresh
        }
    }

    void UpdateRequestStatus(string requestId, string status)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE ExamRequests SET Status = @Status WHERE RequestID = @RequestID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Status", status);
            cmd.Parameters.AddWithValue("@RequestID", requestId);
            con.Open();
            cmd.ExecuteNonQuery();
        }
    }

    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
