using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.OleDb;

public partial class SainikSchoolRewa_SchoolMaster_Addvideo : System.Web.UI.Page
{

    DDDataContext obj = new DDDataContext();
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            string url, str = "";
            if (txturl.Text == "")
            {
                lblerrormsg.Text = "Please Enter URL";
                lblerrormsg.Visible = true;
                return;
            }
            url = txturl.Text.Trim();
            url = "http://www.youtube.com/v/" + url + "?version=3&amp;hl=en_US&amp;rel=0";

            if (CheckBox1.Checked == true)
            {
                obj.savevedio("0", txthead.Text, url, txtdec.Text, Convert.ToDateTime(txtdate.Text));
            }
            else
            {
                obj.savevedio(cmbevnt.SelectedValue.ToString(), txthead.Text, url, txtdec.Text, Convert.ToDateTime(txtdate.Text));
            }
            ClientScript.RegisterStartupScript(this.GetType(), "Message",
              "alert('Video has Been added successfully');", true);
            Emptycontrol();

            //str = "Insert into VideoGallery(Video_URL) values(" + Convert.ToInt32(TextBox1.Text.Trim()) + ",'" + url.ToString() + "'," + Convert.ToInt32(TextBox3.Text.Trim()) + ",'" + dt.ToShortDateString() + "')";

            GridView1.DataBind();
        }
        catch (Exception ex)
        {
            return;
        }
    }
    void Emptycontrol()
    {
        txtdate.Text = "";
        txtdec.Text = "";
        txturl.Text = "";
        txthead.Text = "";
    }
    protected void cmbevnt_SelectedIndexChanged(object sender, EventArgs e)
    {
        
    }
    protected void Gridview_updationg(object sender, GridViewUpdatedEventArgs e)
    { 
    
    }
    public void binddata()
    {
       GridView1.DataBind();
    }
}
