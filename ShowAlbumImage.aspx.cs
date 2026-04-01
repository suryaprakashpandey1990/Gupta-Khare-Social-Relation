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

public partial class ShowAlbumImage : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            Program ob = new Program();
            DataTable dt = new DataTable();
            dt=ob.Filldata("SELECT * From [ImageMaster] Where Album_ID=" + Request.QueryString["Alid"].ToString() + " and Is_Album_Cover=1 ");
            if (dt.Rows.Count > 0)
            {
                FormView1.DataSource = dt;
                FormView1.DataBind();
            }
        }
    }
    Int32 Sid = 0;
    public void Formview_OnItemCommand(object sender, FormViewCommandEventArgs e)
    {
       
        //if (Convert.ToInt32(FormView1.PageCount.ToString()) == 0)
        //{
        //    Sid = 0;
        //}
        Label lb = (Label)FormView1.FindControl("lbl");
        lblsid.Text = lb.Text;
        if (e.CommandName == "Next")
        {
                               
           lblsid.Text = (Convert.ToUInt32(lblsid.Text) + 1).ToString();
           Program ob = new Program();
           DataTable dt = new DataTable();
           dt = ob.Filldata("SELECT * From [ImageMaster] Where Album_ID=" + Request.QueryString["Alid"].ToString() + " and Image_Order=" + Convert.ToInt32(lblsid.Text));
           if (dt.Rows.Count > 0)
           {
               FormView1.DataSource = dt;
               FormView1.DataBind();
           }
           else if (dt.Rows.Count <= Convert.ToInt32(lblsid.Text))
           {
               dt = ob.Filldata("SELECT * From [ImageMaster] Where Album_ID=" + Request.QueryString["Alid"].ToString() + " and Is_Album_Cover=1 ");
               FormView1.DataSource = dt;
               FormView1.DataBind();
           }
           
            
        }
        else if (e.CommandName == "previous")
        {
            
            Program ob = new Program();
            DataTable dt = new DataTable();
            lblsid.Text = (Convert.ToUInt32(lblsid.Text) -1 ).ToString();
            dt = ob.Filldata("SELECT * From [ImageMaster] Where Album_ID=" + Request.QueryString["Alid"].ToString() + " and Image_Order=" + Convert.ToInt32(lblsid.Text));
            if (dt.Rows.Count > 0)
            {
                FormView1.DataSource = dt;
                FormView1.DataBind();
            }
        }
        lblsid.Text = Sid.ToString();
      

    }
}
