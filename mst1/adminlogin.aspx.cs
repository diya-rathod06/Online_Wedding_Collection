using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Text;



public partial class mst1_adminlogin : System.Web.UI.Page
{

    protected void Button1_Click(object sender, EventArgs e)
    {
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Visible = false;

    }

    protected void Button1_Click2(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\21BCA069\OnlineWeddingCollection\App_Data\Database.mdf;Integrated Security=True;User Instance=True");
        SqlCommand cmd = new SqlCommand("select*from Login where username=@username and password=@password", con);
        cmd.Parameters.AddWithValue("@username", "TextBox1.Text");
        cmd.Parameters.AddWithValue("@password", "Textbox2.texr");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        con.Open();
        if (dt.Rows.Count > 0)
        {
            Response.Redirect("~/mst2/adminhome.aspx");
        }
        else
        {
            Label1.Visible = true;
            Label1.Text = "you're username and password is incorrect";
            Label1.ForeColor = System.Drawing.Color.Red;
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox1.Focus();
        }


    }

}