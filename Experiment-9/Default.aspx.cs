using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Experiment_9Namespace
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudents();
            }
        }

        private void LoadStudents()
        {
            string cs = ConfigurationManager
                .ConnectionStrings["StudentDB"]
                .ConnectionString;

            string query = @"
                SELECT
                    StudentId,
                    EnrollmentNo,
                    StudentName,
                    Department,
                    PassingYear,
                    CASE
                        WHEN IsPlaced = 1 THEN 'Yes'
                        ELSE 'No'
                    END AS PlacementStatus
                FROM Students
                ORDER BY StudentId";

            using (SqlConnection con = new SqlConnection(cs))
            {
                using (SqlDataAdapter da =
                    new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }
    }
}