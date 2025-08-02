using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Drawing;
using System.IO;

public partial class mst2_addproduct : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\OnlineWeddingCollection\App_Data\Database.mdf;Integrated Security=True;User Instance=True");
                                            
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button15_Click(object sender, EventArgs e)
    {
        FileUpload1.SaveAs(Server.MapPath(FileUpload1.FileName));


        string query = "Insert into product_mst(pid,pimage,pname,price,quantity)values(@pid,@pimage,@pname,@price,@quantity)";
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@pid", TextBox6.Text);
        cmd.Parameters.AddWithValue("@pimage", (FileUpload1.FileName));
        cmd.Parameters.AddWithValue("@pname", TextBox1.Text);
        cmd.Parameters.AddWithValue("@price", TextBox2.Text);
        cmd.Parameters.AddWithValue("@quantity", TextBox5.Text);
        con.Open();
        cmd.ExecuteNonQuery();
        Label1.Text = "Data have been saved successfully";
        con.Close();
        TextBox1.Text = "";
        TextBox2.Text = "";
        TextBox5.Text = "";
        TextBox6.Text = "";
    }
    protected void Button16_Click(object sender, EventArgs e)
    {
        con.Open();
        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "delete from product_mst where pid = '" + TextBox6.Text + "'";
        cmd.ExecuteNonQuery();
        con.Close();
        Label1.Text = "Data deleted";
    }
}