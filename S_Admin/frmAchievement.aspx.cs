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
using System.IO;

public partial class Y_Admin_frmAchievement : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        //try
        //{
        //    YDBDataContext ob = new YDBDataContext();
        //    int img;
        //    Stream im;
        //    string imgname;
        //    string imgtype;
        //    byte[] imgby;
        //    if (FileUpload1.HasFile)
        //    {
        //        img = FileUpload1.PostedFile.ContentLength + 1;
        //        im = FileUpload1.PostedFile.InputStream;
        //        imgby = new byte[img];
        //        im.Read(imgby, 0, img);
        //        imgname = Path.GetFileName(FileUpload1.PostedFile.FileName);
        //        imgtype = FileUpload1.PostedFile.ContentType;
        //    }
        //    else
        //    {
        //        imgby = File.ReadAllBytes(Server.MapPath("images/no_image.jpg"));
        //        imgname = "";
        //        imgtype = "image/jpeg";
        //    }
        //    ob.AddAchievement(txtYear.Text, txtachieveCaption.Text,imgname,imgby, imgtype);
        //    ob.SubmitChanges();
        //    Label6.Text = "Achievement Added";
        //    txtYear.Text = "";
        //    txtachieveCaption.Text = "";
        //    GridView1.DataBind();
        //}
        //catch (Exception ex)
        //{
        //    lblmes.Text = ex.Message.ToString();
        //}
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}
