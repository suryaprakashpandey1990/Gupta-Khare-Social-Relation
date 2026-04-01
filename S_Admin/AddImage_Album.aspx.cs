using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class Rewa_Admin_AddImage_Album : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    
    protected void Button6_Click(object sender, EventArgs e)
    {
        try
        {
            DDDataContext ob = new DDDataContext();
           

            if (txtimageCaption.Text == "" || txtimageorder.Text == "")
            {
                return;
            }
            string st1;
            st1 = System.IO.Path.GetExtension(FileUpload1.FileName);
            if (st1.ToLower() == ".jpg" || st1.ToLower() == ".gif")
            {
                int imagesize;
                Stream imagestream;
                imagesize = FileUpload1.PostedFile.ContentLength + 1;
                imagestream = FileUpload1.PostedFile.InputStream;
                byte[] albumimage = new byte[imagesize];
                imagestream.Read(albumimage, 0, imagesize);
                lblid.Text = "0";
                ob.AddAlbumImage(Convert.ToInt32(cmbalbum.SelectedValue), Convert.ToInt32(txtimageorder.Text), albumimage, txtimageCaption.Text, CheckBox1.Checked, Convert.ToInt32(lblid.Text));
                ob.SubmitChanges();
                ClientScript.RegisterStartupScript(this.GetType(), "Message",
                     "alert('Album Image has Been added successfully');", true);
                GridView1.DataBind();
                txtimageCaption.Text = "";
                txtimageorder.Text = "";

                lblid.Text = "0";
                CheckBox1.Checked = false;
            }
            else
            { return; }
        }
        catch (Exception ex)
        {
            Label2.Text = ex.Message.ToString();
        
        }

    }


    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}
