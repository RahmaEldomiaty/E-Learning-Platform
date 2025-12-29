using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace website
{
    public partial class pment : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\Cyber-Tech\source\repos\website\website\App_Data\Database1.mdf;Integrated Security=True");


        protected void Button1_Click(object sender, EventArgs e)
        {
            con.Open();
            SqlCommand cmd = con.CreateCommand();
            cmd.CommandType = System.Data.CommandType.Text;
            cmd.CommandText = "INSERT INTO pment VALUES (@value1, @value2, @value3, @value4)";
            cmd.Parameters.AddWithValue("@value1", txtName.Text);
            cmd.Parameters.AddWithValue("@value2", txtCardNumber.Text);
            cmd.Parameters.AddWithValue("@value3", txtExpDate.Text);
            cmd.Parameters.AddWithValue("@value4", txtCVC.Text);
            cmd.ExecuteNonQuery();
           


        }
    }
}