using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class mst3_placeorder : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        /*  if (!IsPostBack)
          {
              DataTable dt = new DataTable();
              DataRow dr;
              dt.Columns.Add("sno");
              dt.Columns.Add("pid");
              dt.Columns.Add("pimage");
              dt.Columns.Add("pname");
              dt.Columns.Add("price");
              dt.Columns.Add("quantity");
              dt.Columns.Add("totalprice");

              if (Request.QueryString["id"] != null)
              {
                  if (Session["Buyitems"] == null)
                  {
                      dr = dt.NewRow();
                      SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=C:\\21BCA069\\OnlineWeddingCollection\\App_Data\\Database.mdf;Integrated Security=True;User Instance=True");
                      String query = "select * from Product_mst where pid =" + Request.QueryString["id"];
                      SqlCommand cmd = new SqlCommand();
                      cmd.CommandText = query;
                      cmd.Connection = con;
                      SqlDataAdapter da = new SqlDataAdapter();
                      da.SelectCommand = cmd;
                      DataSet ds = new DataSet();
                      da.Fill(ds);
                      dr["sno"] = 1;
                      dr["pid"] = ds.Tables[0].Rows[0]["pid"].ToString();
                      dr["pname"] = ds.Tables[0].Rows[0]["pname"].ToString();
                      dr["pimage"] = ds.Tables[0].Rows[0]["pimage"].ToString();
                      dr["price"] = ds.Tables[0].Rows[0]["price"].ToString();
                      dr["quantity"] = ds.Tables[0].Rows[0]["quantity"].ToString();
                      int price = Convert.ToInt32(ds.Tables[0].Rows[0]["price"].ToString());
                      int quantity = Convert.ToInt32(Request.QueryString["quantity"].ToString());
                      int totalprice = price * quantity;
                      dr["totalprice"] = totalprice;

                      dt.Rows.Add(dr);
                      GridView1.DataSource = dt;
                      GridView1.DataBind();

                      Session["buyitems"] = dt;
                      GridView1.FooterRow.Cells[5].Text = "Total Amount";
                      GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                      Response.Redirect("cart.aspx");
                  }
                  else
                  {
                      dt = (DataTable)Session["buyitems"];
                      int sr;
                      sr = dt.Rows.Count;
                      dr = dt.NewRow();

                      SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=C:\\21BCA069\\OnlineWeddingCollection\\App_Data\\Database.mdf;Integrated Security=True;User Instance=True");
                      String query = "select * from Product_mst where pid=" + Request.QueryString["pid"];
                      SqlCommand cmd = new SqlCommand();
                      cmd.CommandText = query;
                      cmd.Connection = con;
                      SqlDataAdapter da = new SqlDataAdapter();
                      da.SelectCommand = cmd;
                      DataSet ds = new DataSet();
                      da.Fill(ds);

                      dr["sno"] = 1;
                      dr["pid"] = ds.Tables[0].Rows[0]["pid"].ToString();
                      dr["pname"] = ds.Tables[0].Rows[0]["pname"].ToString();
                      dr["pimage"] = ds.Tables[0].Rows[0]["pimage"].ToString();
                      dr["price"] = ds.Tables[0].Rows[0]["price"].ToString();
                      dr["quantity"] = ds.Tables[0].Rows[0]["quantity"].ToString();
                      int price = Convert.ToInt16(ds.Tables[0].Rows[0]["price"].ToString());
                      int quantity = Convert.ToInt16(Request.QueryString["quantity"].ToString());
                      int totalprice = price * quantity;
                      dr["totalprice"] = totalprice;
                      dt.Rows.Add(dr);
                      GridView1.DataSource = dt;
                      GridView1.DataBind();

                      Session["buyitems"] = dt;
                      GridView1.FooterRow.Cells[5].Text = "Total Ammount";
                      GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                      Response.Redirect("cart.aspx");
                  }
              }
              else
              {
                  dt = (DataTable)Session["buyitems"];
                  GridView1.DataSource = dt;
                  GridView1.DataBind();
                  if (GridView1.Rows.Count > 0)
                  {
                      GridView1.FooterRow.Cells[5].Text = "Total Ammount";
                      GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                  }
                  Label1.Text = GridView1.Rows.Count.ToString();
                  findorderid();
              }
          }
      }
           public int grandtotal()
          {
          DataTable dt = new DataTable();
          dt = (DataTable)Session["buyitems"];

          int nrow = dt.Rows.Count;
          int i = 0;
          int gtotal = 0;
          while (i < nrow)
          {
              gtotal = gtotal + Convert.ToInt32(dt.Rows[i]["totalprice"].ToString());
              i = i + 1;
          }
          return gtotal;
      }
      public void findorderid()
      {
          String pass = "abcdefghijklmnopqrstuvwxyz123456789";
          Random r = new Random();
          char[] mypass = new char[5];
          for(int i = 0; i < 5; i++)
          {
              mypass[i] = pass[(int)(35 * r.NextDouble())];
          }
          string orderid;
          orderid = "Order" + DateTime.Now.Hour.ToString() + DateTime.Now.Minute.ToString() + DateTime.Now.Second.ToString() + DateTime.Now.Day.ToString() + DateTime.Now.Month.ToString() + DateTime.Now.Year.ToString() + new string(mypass);
          Label1.Text = orderid;
      }
      public void saveaddress()
      {
          String updatepass = "insert into orderaddress(orderid,address,mobilenumber) values('" + Label1.Text + "','" + TextBox2.Text+"','" + TextBox3.Text +"')";
          SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=C:\\clgproject\\OnlineWeddingCollection\\App_Data\Database.mdf;Integrated Security=True;User Instance=True");
          con.Open();
          SqlCommand cmd = new SqlCommand();
          cmd.CommandText = updatepass;
          cmd.Connection = con;
          cmd.ExecuteNonQuery();
          con.Close();
      }
      protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
      {
          DataTable dt = new DataTable();
          dt = (DataTable)Session["buyitems"];

          for (int i = 0; i <= dt.Rows.Count - 1; i++)
          {
              int sr;
              int sr1;
              string qdata;
              string dtdata;
              sr = Convert.ToInt32(dt.Rows[i]["sno"].ToString());
              TableCell cell = GridView1.Rows[e.RowIndex].Cells[0];
              qdata = cell.Text;
              dtdata = sr.ToString();
              sr1 = Convert.ToInt32(qdata);

              if (sr == sr1)
              {
                  dt.Rows[i].Delete();
                  dt.AcceptChanges();
                  break;
              }
          }
          for (int i = 1; i <= dt.Rows.Count; i++)
          {
              dt.Rows[i - 1]["sno"] = i;
              dt.AcceptChanges();
          }
          Session["buyitems"] = dt;
          Response.Redirect("cart.aspx");
      }
  protected void  Button6_Click(object sender, EventArgs e)
  {
      DataTable dt;
      dt = (DataTable)Session["buyitems"];

      for(int i = 0; i <= dt.Rows.Count - 1; i++)
      {
          string updatepass = "insert into orderdetails(orderid,sno,pid,pname,price,quantity,dateoforder) values('" + Label1.Text + "','" + dt.Rows[i]["sno"] + "','" + dt.Rows[i]["pid"] + "','" + dt.Rows[i]["pname"] + "','" + dt.Rows[i]["price"] + "','" + dt.Rows[i]["quantity"] + "','" + dt.Rows[i]["dateoforder"] + "')";
              SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;AttachDbFilename=C:\\clgproject\\OnlineWeddingCollection\\App_Data\\Database.mdf;Integrated Security=True;User Instance=True"); 
          con.Open();
          SqlCommand cmd = new SqlCommand();
          cmd.CommandText = updatepass;
          cmd.Connection = con;
          cmd.ExecuteNonQuery();
          con.Close();


      }
      saveaddress();
      Response.Redirect("placesuccessfully.aspx");
   }*/
    }
}
