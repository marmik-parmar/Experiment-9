using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Experiment_9Namespace
{
    public partial class Companys : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPlacements();
            }
        }

        private void LoadPlacements()
        {
            string cs = ConfigurationManager
                .ConnectionStrings["StudentDB"]
                .ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                // Display all placement records

                string query = @"
                    SELECT
                        P.PlacementId,
                        P.CompanyName,
                        P.JobRole,
                        P.PackageLPA,
                        S.StudentId,
                        S.EnrollmentNo,
                        S.StudentName,
                        S.Department
                    FROM Placements P
                    INNER JOIN Students S
                    ON P.StudentId = S.StudentId
                    ORDER BY P.PlacementId";

                using (SqlDataAdapter da =
                    new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }

                // Company-wise placement summary

                string summaryQuery = @"
                    SELECT
                        CompanyName,
                        COUNT(StudentId) AS TotalStudents,
                        AVG(PackageLPA) AS AveragePackage,
                        MAX(PackageLPA) AS HighestPackage
                    FROM Placements
                    GROUP BY CompanyName
                    ORDER BY CompanyName";

                using (SqlDataAdapter da2 =
                    new SqlDataAdapter(summaryQuery, con))
                {
                    DataTable dt2 = new DataTable();

                    da2.Fill(dt2);

                    GridView2.DataSource = dt2;
                    GridView2.DataBind();
                }
            }
        }
    }
}