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

public partial class frmDaanData : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        DDDataContext ob = new DDDataContext();
        if (txtName.Text =="")
        {
            Label2.Text = "Please enter valid name..!";
            
            return;
        }
        else if (txtContact.Text == "")
        {
            Label2.Text = "Please enter valid contact number..!";
            
            return;
        }
        
        ob.AddDaanData(txtName.Text, txtEmail.Text, txtCity.Text, txtContact.Text, txtAddress.Text);
        ob.SubmitChanges();
        Label1.Text = "आपकी सूचना सफलता पूर्वक भेज दी गई है|";
        txtName.Text = "";
        txtEmail.Text="";
        txtCity.Text="";
        txtContact.Text="";
        txtAddress.Text = "";
    }
}
