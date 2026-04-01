using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Rewa_Admin_AddAlbum : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
   
    protected void Button6_Click(object sender, EventArgs e)
    {
        try
        {
            DDDataContext ob = new DDDataContext();
           
            if (txtcaption.Text == "" || txtorder.Text == "")
            {
                return;
            }
            lblid.Text = "0";
            ob.AddAlbum(txtcaption.Text, Convert.ToInt32(txtorder.Text), Convert.ToInt32(lblid.Text));
            
            ob.SubmitChanges();
            ClientScript.RegisterStartupScript(this.GetType(), "Message",
                 "alert('Album has Been added successfully');", true);
            GridView1.DataBind();
            txtcaption.Text = "";
            txtorder.Text = "";
            lblid.Text = "0";
        }
        catch (Exception ex)
        {
            Label2.Text = ex.Message.ToString();
        }
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        lblid.Text = GridView1.SelectedRow.Cells[0].Text.ToString();
        txtcaption.Text = GridView1.SelectedRow.Cells[1].Text.ToString();
        txtorder.Text = GridView1.SelectedRow.Cells[2].Text.ToString();
    }
}
