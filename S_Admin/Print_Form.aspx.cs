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

public partial class Print_Form2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] != null)
        {
            //Response.Write("<Script>alert('Your Registration Form Successfully Submitted');</script>");
            //Label1.Text = "Your Registration Form Successfully Submitted";
        }
        Image1.ImageUrl = "Showimage3.ashx?id=" + Request.QueryString["id"];
        Image2.ImageUrl = "Showimage2.ashx?id=" + Request.QueryString["id"];
        Program obj = new Program();
        DataTable dt = new DataTable();
        dt = obj.Filldata("Select *From MimbershipRegistration where Reg_ID='" + Request.QueryString["id"] + "'");
        if (dt.Rows.Count > 0)
        {
            lblApplicationNo.Text = dt.Rows[0]["Reg_ID"].ToString();
            lblApplicantName.Text = dt.Rows[0]["Applicant_Name"].ToString();
            lblFatherName.Text = dt.Rows[0]["Fathers_Name"].ToString();
            lblage.Text = dt.Rows[0]["Age"].ToString();
            lblEducation.Text = dt.Rows[0]["Education"].ToString();
            lblBloodGroup.Text = dt.Rows[0]["Blood_Group"].ToString();
            lblAddress.Text = dt.Rows[0]["Address"].ToString();
            lblTehsil.Text = dt.Rows[0]["Tehsil"].ToString();
            lblDistrict.Text = dt.Rows[0]["District"].ToString();
            lblDonation.Text = dt.Rows[0]["Donation_Amt"].ToString();
            lblBusiness.Text = dt.Rows[0]["Business"].ToString();
            lblMonthlyIncome.Text = dt.Rows[0]["Monthly_Income"].ToString();
            lblDate.Text = dt.Rows[0]["RegDate"].ToString();
            lblMobile.Text = dt.Rows[0]["Mobile_No"].ToString();
            lblEmail.Text = dt.Rows[0]["Email"].ToString();
            


        }
    }
}
