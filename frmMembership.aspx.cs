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

public partial class frmMembership2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //txtDate.Text = DateTime.Now.ToShortDateString();
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            Int64 Reg_ID = 0;
            int img;
            Stream im;
            string imgname;
            string imgtype;
            img = FileUpload1.PostedFile.ContentLength + 1;
            im = FileUpload1.PostedFile.InputStream;
            byte[] imgby = new byte[img];
            im.Read(imgby, 0, img);
            imgname = Path.GetFileName(FileUpload1.PostedFile.FileName);
            imgtype = FileUpload1.PostedFile.ContentType;

            int img2;
            Stream im2;
            string imgname2;
            string imgtype2;
            img2 = FileUpload2.PostedFile.ContentLength + 1;
            im2 = FileUpload2.PostedFile.InputStream;
            byte[] imgby2 = new byte[img2];
            im2.Read(imgby2, 0, img2);
            imgname2 = Path.GetFileName(FileUpload2.PostedFile.FileName);
            imgtype2 = FileUpload2.PostedFile.ContentType;
            DDDataContext ob = new DDDataContext();
            if (CheckBox1.Checked == true)
            {
                Reg_ID = ob.AddMembershiform(txtApplicants.Text, txtFathersName.Text, txtAge.Text, txtEducation.Text, txtBloodGroup.Text, txtAddress.Text, txtTehsil.Text,
                  txtDistrict.Text, Convert.ToDouble(txtdonationAmount.Text), txtBusiness.Text, Convert.ToDouble(txtMonthlyIncome.Text), txtDate.Text, txtMobile.Text, txtEmail.Text,
                  imgby, imgtype, imgby2, imgtype2, CheckBox1.Checked);
                ob.SubmitChanges();
                Response.Redirect("Print_Form.aspx?id=" + Reg_ID);
                Txtclr();
            }
            else
            {
                CheckBox1.BackColor = System.Drawing.Color.Red;
                Label1.Text = "कृपया शपथ स्वीकार करें ...!";
                return;
            }
            
                
        }
        catch (Exception ex)
        {
            Label1.Text = ex.Message.ToString();
        }
      

    }
    public void Txtclr()
    {
        txtApplicants.Text = "";
        txtFathersName.Text = "";
        txtAge.Text = "";
        txtEducation.Text = "";
        txtBloodGroup.Text = "";
        txtAddress.Text = "";
        txtDistrict.Text = "";
        txtTehsil.Text = "";
        txtDistrict.Text = "";
        txtdonationAmount.Text = "";
        txtBusiness.Text = "";
        txtMonthlyIncome.Text = "";
        txtDate.Text = "";
        txtMobile.Text = "";
        txtEmail.Text = "";
        CheckBox1.Checked = false;

    }
}
