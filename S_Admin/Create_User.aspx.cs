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
        try{

            DDDataContext obj = new DDDataContext();

        if (txtpass.Text.Trim() == "")
        {
            
            Label2.Text = "Please Enter Valid Password!";
            return;
        }

       Program ob = new Program();
        DataTable dt = new DataTable();
        dt = ob.Filldata("Select * from UserMaster where username='" + txtlogin_id.Text + "'");
        if (dt.Rows.Count > 0)
        {
            Label3.Visible = true;
           Label3.Text = "This Login id already exists !";
            return;
        }
        obj.CreateUser(txtlogin_id.Text, txtpass.Text, txtemail.Text, txtcontact.Text, txtaddress.Text, txtname.Text, cmbsex.SelectedValue);
            obj.SubmitChanges();
        Response.Write("<Script> alert('New User Successfully Created')</script>");
        GridView1.DataBind();
        Label3.Visible = false;
        }
        catch(Exception ex)
        {
            Label2.Text=ex.Message.ToString();
        }
        textclear();
    }
    public void textclear()
    {
        txtname.Text = "";
        txtlogin_id.Text = "";
        txtemail.Text = "";
        txtcontact.Text = "";
        txtconfirmpass.Text = "";
        txtaddress.Text = "";
        txtpass.Text = "";
        
    
    }
}
