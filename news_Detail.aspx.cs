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

public partial class NagarNigam_Admin_Detail : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            Int32 aid = Convert.ToInt32(Request.QueryString["id"]);
            
            Program ob = new Program();
            DataTable dt = new DataTable();
            dt = ob.Filldata("select *From NewsMaster Where ID=" + Request.QueryString["id"]);
            if (dt.Rows.Count > 0)
            {
                Label1.Text = dt.Rows[0]["Heading"].ToString();
                Label2.Text = dt.Rows[0]["News_Detail"].ToString();
                if (dt.Rows[0]["Type"].ToString() == "application/pdf")
                {
                    dpfdo.InnerHtml = "<a href='Pdf_download.aspx?id=" + aid + "' target='_blank'> Click Here To Download</a>";
                    Image1.Visible = false;
                }
                else
                {
                    Image1.ImageUrl = "Showimagenews.ashx?id=" + aid;
                }
            }
        }
        catch (Exception ex)
        {
            lblmes.Text = ex.Message.ToString();
        
        }
    }
}
