using System;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace website
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Cyber-Tech\source\repos\website\website\App_Data\Database1.mdf;Integrated Security=True");

        protected void Button1_Click(object sender, EventArgs e)
        {
            string email = TextBox1.Text.Trim();
            string username = TextBox2.Text.Trim();
            string password = TextBox3.Text.Trim();


            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                Response.Write("<script>alert('Invalid email format');</script>");
                return;
            }


            if (!Regex.IsMatch(password, @"^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$"))
            {
                Response.Write("<script>alert('Password must be at least 8 characters long and include one uppercase letter, one number, and one special character');</script>");
                return;
            }


            try
            {
                con.Open();
                SqlCommand cmd = con.CreateCommand();
                cmd.CommandType = System.Data.CommandType.Text;
                cmd.CommandText = "INSERT INTO Iregister VALUES (@value1, @value2, @value3, @value4, @value5, @value6)";
                cmd.Parameters.AddWithValue("@value1", email);
                cmd.Parameters.AddWithValue("@value2", username);
                cmd.Parameters.AddWithValue("@value3", password);
                cmd.Parameters.AddWithValue("@value4", TextBox4.Text);
                cmd.Parameters.AddWithValue("@value5", TextBox5.Text);
                cmd.Parameters.AddWithValue("@value6", TextBox6.Text);

                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Registration successful ✔');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }
    }
}