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

public partial class GTVResort_Admin_Default : System.Web.UI.Page
{
    Program obj;
    protected void Page_Load(object sender, EventArgs e)
    {
       
        
    }
    protected void Button1_Click(object sender, EventArgs e)
    {


        Label1.Text = "";
        string username = txtuid.Text;
        string password = txtpwd.Text;
        string uname;
        string pwd;
        string pfname;

        DataSet Ds = new DataSet();
        obj = new Program();
        Ds = obj.checklogin1(username, password);
        if (Ds.Tables[0].Rows.Count > 0)
        {
            uname = Ds.Tables[0].Rows[0]["username"].ToString();
            pwd = Ds.Tables[0].Rows[0]["password"].ToString();

            pfname = Ds.Tables[0].Rows[0]["name"].ToString();


        }
        else
        {
            Label1.Text = "UserName or Password did not match";
            return;
        }
        if (username == uname && password == pwd)
        {
            Session["uid"] = uname;
            Session["unf"] = pfname;

            Response.Redirect("Defaulthome.aspx");
        }
        else
        {
            Label1.Text = "UserName or Password did not match";
            return;
        }
    }
   
}
