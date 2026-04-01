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

public partial class MLCT_Admin_Change_Password : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            DDDataContext obj = new DDDataContext();
            Program ob = new Program();
            DataTable dt = new DataTable();
            dt = ob.Filldata("Select password from UserMaster where username='" + Session["uid"].ToString()+"'");
           
                if (txtOld_Pass.Text ==  dt.Rows[0]["password"].ToString())
                {
                    obj.ChangePassword(txtnewpass.Text,Session["uid"].ToString());
                    obj.SubmitChanges();
                    Response.Write("<script>alert('Password Changed Successfully')</script>");
                    Label2.Visible = false;
                }
                else
                {
                    Label2.Visible = true;
                    Label2.Text = "Old Password and new password do not match";

                }
            }
        
        catch (Exception ex)
        {
            Label2.Text = ex.Message.ToString();
        }
    }
}
