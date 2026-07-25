using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class ApproveResultRelease : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadPendingResults();
        }
    }

    void LoadPendingResults()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT ResultID, StudentName, ExamID, Score, Status FROM Results WHERE Status = 'Pending'";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewResults.DataSource = dt;
            GridViewResults.DataBind();
        }
    }

    protected void GridViewResults_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Approve" || e.CommandName == "Reject")
        {
            int rowIndex = Convert.ToInt32(e.CommandArgument);
            GridViewRow row = GridViewResults.Rows[rowIndex];
            string resultId = row.Cells[0].Text;

            string status = e.CommandName == "Approve" ? "Approved" : "Rejected";
            UpdateResultStatus(resultId, status);
            LoadPendingResults(); // Refresh after update
        }
    }

    void UpdateResultStatus(string resultId, string status)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE ExamResults SET ResultStatus = @Status WHERE ResultID = @ResultID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Status", status);
            cmd.Parameters.AddWithValue("@ResultID", resultId);
            con.Open();
            cmd.ExecuteNonQuery();
        }
    }
    protected void btnBack_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminDashboard.aspx");
    }
}
