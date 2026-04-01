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

public partial class Girls_and_boys_marriage_ragistration : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
      
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {


        DDDataContext ob = new DDDataContext();
        Program obj = new Program();
        try
        {          
           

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
                imgby = File.ReadAllBytes(Server.MapPath("~/DefaultImages/NotFound.jpg"));
                imgname = "";
                imgtype = "image/jpeg";
            }

            int img2;
            Stream im2;
            string imgname2;
            string imgtype2;
            byte[] imgby2;
            if (FileUpload2.HasFile)
            {
                img2 = FileUpload2.PostedFile.ContentLength + 1;
                im2 = FileUpload2.PostedFile.InputStream;
                imgby2 = new byte[img2];
                im2.Read(imgby2, 0, img2);
                imgname2 = Path.GetFileName(FileUpload2.PostedFile.FileName);
                imgtype2 = FileUpload2.PostedFile.ContentType;
            }
            else
            {
                imgby2 = File.ReadAllBytes(Server.MapPath("~/DefaultImages/sig.jpg"));
                imgname2 = "";
                imgtype2 = "image/jpeg";
            }
            
            
            DataTable dt = new DataTable();
            dt=obj.Filldata("Select U_Name,Dob,F_name,Aadhar from UUMaster where U_Name='"+txtUname.Text+"' AND Dob='"+txtDob.Text+"' AND F_name='"+txtFathersName.Text+"' AND Aadhar='"+txtAadhar.Text+"'");
            if (dt.Rows.Count > 0)
            {
                Response.Write("<script>alert('क्षमा करें यह जानकारी पहले से उपस्थित है..!');</script>");
                return;
            }
            else
            {

                if (CheckBox1.Checked == true)
                {
                    int U_ID = 0;
                  U_ID=ob.AddYuvakUvati(txtUname.Text, txtDob.Text, txtDobPlace.Text, txtBan.Text,txtkoti.SelectedItem.ToString(), txtHeight.Text,DropDownList2.SelectedItem.ToString(),txtColor.Text,
                        txtEducation.Text, txtBusiAddress.Text, txtServiceCompany.Text, txtPost.Text, txtBrother.Text,DropDownList3.SelectedValue, txSister.Text, DropDownList1.SelectedItem.ToString(),
                        txtFathersName.Text,txtFBusiness.Text, txtMname.Text, txtResiAddress.Text, txtTehsil.Text, txtDistrict.Text, txtAadhar.Text, txtMobile.Text,
                        imgby, imgtype, imgby2, imgtype2);
                    ob.SubmitChanges();
                    Response.Redirect("frm_reg_print.aspx?id="+U_ID);
                    TxtClr();

                   
                }
                else
                {
                    CheckBox1.BackColor = System.Drawing.Color.Red;
                    Label1.Text = "कृपया शपथ स्वीकार करें ...!";
                    return;
                }
            }
          
        }
        catch (Exception ex)
        {
            Label1.Text = ex.Message.ToString();
        }
      
    }
     void TxtClr()
    {
txtUname.Text="";
txtDob.Text="";
txtDobPlace.Text="";
txtBan.Text = "";
txtkoti.Text = "";
txtHeight.Text = "";
txtColor.Text="";
txtEducation.Text="";
txtBusiAddress.Text="";
txtServiceCompany.Text="";
txtPost.Text="";
txtBrother.Text="";
txSister.Text="";
txtFathersName.Text="";
txtBusiAddress.Text="";
txtMname.Text="";
txtResiAddress.Text="";
txtTehsil.Text="";
txtDistrict.Text="";
txtAadhar.Text="";
txtMobile.Text="";
CheckBox1.Checked = false;
    }
    
}
