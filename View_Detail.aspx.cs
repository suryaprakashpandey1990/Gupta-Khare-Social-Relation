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

public partial class View_Detail : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {


        if (Request.QueryString["id"] != null)
        {
            //Response.Write("<script>alert('आपका रजिस्ट्रेशन सफलता पूर्वक हो गया है | धन्यवाद !');</script>");
            //Label1.Text = "Your Registration Form Successfully Submitted";
        }
        Image1.ImageUrl = "ShowimageUU.ashx?id=" + Request.QueryString["id"];
        Image2.ImageUrl = "ShowimageUUSig.ashx?id=" + Request.QueryString["id"];
        Program obj = new Program();
        DataTable dt = new DataTable();
        dt = obj.Filldata("Select *From UUMaster where U_ID='" + Request.QueryString["id"] + "'");
        if (dt.Rows.Count > 0)
        {
            lbluApplication.Text = dt.Rows[0]["U_ID"].ToString();
            lbluName.Text = dt.Rows[0]["U_Name"].ToString();
            lbluDob.Text = dt.Rows[0]["Dob"].ToString();
            lbluDobPlace.Text = dt.Rows[0]["DobPlace"].ToString();
            lbluColor.Text = dt.Rows[0]["color"].ToString();
            lbluBan.Text = dt.Rows[0]["Ban"].ToString();
            lbluHeight.Text = dt.Rows[0]["Height"].ToString();
            lbluKoti.Text = dt.Rows[0]["Koti"].ToString();
            lbluGender.Text = dt.Rows[0]["Gender"].ToString();
            lbluBussiAddress.Text = dt.Rows[0]["BusinessAddress"].ToString();
            lbluEducation.Text = dt.Rows[0]["Education"].ToString();
            lbluPost.Text = dt.Rows[0]["Post"].ToString();
            lbluServiceCompany.Text = dt.Rows[0]["ServiceCompany"].ToString();
            lbluBrother.Text = dt.Rows[0]["Brother"].ToString();
            lbluMstatus.Text = dt.Rows[0]["Mstatus2"].ToString();
            lbluSister.Text = dt.Rows[0]["Syster"].ToString();
            lbluMarriStatus.Text = dt.Rows[0]["MarriStatus"].ToString();
            lbluFatherName.Text = dt.Rows[0]["F_Name"].ToString();
            lbluFatherBussiness.Text = dt.Rows[0]["F_Business"].ToString();
            lbluMother.Text = dt.Rows[0]["M_Name"].ToString();
            lbluResidenceAddress.Text = dt.Rows[0]["ResiAddress"].ToString();
            lbluTehsil.Text = dt.Rows[0]["Tehsil"].ToString();
            lbluDistrict.Text = dt.Rows[0]["District"].ToString();
            lbluAadhar.Text = dt.Rows[0]["Aadhar"].ToString();
            lbluMobile.Text = dt.Rows[0]["Mobile"].ToString();
            lbluName2.Text = dt.Rows[0]["U_Name"].ToString();
        }
    }
}