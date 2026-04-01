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

public partial class NagarNigam_Admin_News2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    //protected bool checkimg()
    //{

    //    string pa = Path.GetExtension(FileUpload1.FileName);

    //    if (pa.ToLower() != ".jpeg" && pa.ToLower() != ".png" && pa.ToLower() != ".jpg" && pa.ToLower() != ".gif" && pa.ToLower() != ".pdf")
    //    {
    //        lblmes.Text = "Please select site image jpeg,jpg or png format  " + pa;
    //        return false;
    //    }
    //    lblmes.Text = "";
    //    return true;


    //}

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            DDDataContext obj = new DDDataContext();
            //bool cheimd = false;
            //cheimd = checkimg();
            //if (cheimd == false)
            //{
            //    return;
            //}
            int img;
            Stream im;
            string imgname;
            string imgtype;
            byte[] imgby;
            if (FileUpload1.HasFile)
            {
                img = FileUpload1.PostedFile.ContentLength + 1;
                im = FileUpload1.PostedFile.InputStream;
               imgby = new byte[img];
                im.Read(imgby, 0, img);
                imgname = Path.GetFileName(FileUpload1.PostedFile.FileName);
                imgtype = FileUpload1.PostedFile.ContentType;
            }
            else
            {
                imgby = File.ReadAllBytes(Server.MapPath("images/no_image.jpg"));
                imgname = "";
                imgtype = "image/jpeg";
            }

            obj.News(Txtheading.Text, Txtnewsdetail.Text,imgname,imgby, imgtype);
            obj.SubmitChanges();
            GridView1.DataBind();
            Txtheading.Text = "";
            Txtnewsdetail.Text = "";
            Label6.Text = "News Added";
            //Response.Write("<script>alert('News Added Successfully')</script>");

        }
        catch (Exception ex) {
            lblmes0.Text = ex.Message.ToString();
        }
  

    }
}
