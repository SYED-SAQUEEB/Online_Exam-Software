using System;
using System.Data;
using System.Data.SqlClient;

public partial class PendingRegistrations : System.Web.UI.Page
{
    // ✅ Updated DB connection
    string connStr = "Data Source=SYEDSAQUEEB\\SQLEXPRESS;Initial Catalog=AITPortalDB;Integrated Security=True";


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadPending();
        }
    }

    void LoadPending()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT ID, Name, EnrollNo, Email, Course FROM Users WHERE Role = 'Student' AND Status = 'Pending'";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvPending.DataSource = dt;
            gvPending.DataBind();
        }
    }

    protected void gvPending_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Approve" || e.CommandName == "Reject")
        {
            int rowIndex = Convert.ToInt32(e.CommandArgument);

            if (rowIndex >= 0 && rowIndex < gvPending.Rows.Count)
            {
                int id = Convert.ToInt32(gvPending.DataKeys[rowIndex].Value);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string query = "";
                    if (e.CommandName == "Approve")
                    {
                        query = "UPDATE PendingRegistrations SET IsApproved = 1 WHERE ID = @ID";
                    }
                    else if (e.CommandName == "Reject")
                    {
                        query = "DELETE FROM PendingRegistrations WHERE ID = @ID";
                    }

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);
                    cmd.ExecuteNonQuery();

                    con.Close();
                    LoadPending();

                    string action = (e.CommandName == "Approve") ? "approved" : "rejected";
                    Response.Write("<script>alert('Student successfully " + action + ".');</script>");
                }
            }
        }
    }
}
