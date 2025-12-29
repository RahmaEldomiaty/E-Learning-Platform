using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace website
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection feedback = new SqlConnection(
            @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Cyber-Tech\source\repos\website\website\App_Data\Database1.mdf;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            feedback.Open();

            SqlCommand cmd = new SqlCommand(
                "INSERT INTO feedback ([name], [text]) VALUES (@name, @text)",
                feedback);

            cmd.Parameters.AddWithValue("@name", TextBox1.Text);
            cmd.Parameters.AddWithValue("@text", TextBox2.Text);

            cmd.ExecuteNonQuery();
             
            TextBox1.Text = "";
            TextBox2.Text = "";
        }

        protected void BtnLoadFeedback_Click(object sender, EventArgs e)
        {
            string conStr = @"Data Source=(LocalDB)\MSSQLLocalDB;
                      AttachDbFilename=C:\Users\Cyber-Tech\source\repos\website\website\App_Data\Database1.mdf;
                      Integrated Security=True";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT name, text FROM feedback", con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt);

                RepeaterFeedback.DataSource = dt;
                RepeaterFeedback.DataBind();
            }
            }

        protected void RepeaterFeedback_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
           
            
        }
    }
}
