<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Print_Form.aspx.cs" Inherits="Print_Form2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA</title>
</head>
<body>
    <form id="form1" runat="server">
     <style type="text/css" >
.Label
{
	text-transform:uppercase;
	
	}
         .style1
         {
             font-size: large;
         }
         .style2
         {
             font-size: xx-large;
         }
         .style3
         {
             color: #0033CC;
         }
     </style>
<script language="javascript" type="text/javascript">

       function CallPrint(strid) 

       {

           var prtContent = document.getElementById(strid);

           var WinPrint =window.open('', '', 'width=750,hieght=800', 'left=0,top=0,width=1,height=1,toolbar=0,scrollbars=0,status=0');

           WinPrint.document.write(prtContent.innerHTML);

           WinPrint.document.close();

           WinPrint.focus();

           WinPrint.print();

           WinPrint.close();

           prtContent.innerHTML = strOldOne;

       }

   </script>
<div align="center">
    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="12pt" 
            ForeColor="#003300"></asp:Label></div>
    <div align="center" id="testparchi">
        <br />
        <table style="border: 1px solid #999999; width: 720px;">
            
            <tr>
                  <td align="right">
                      
                      &nbsp;</td>
                  <td align="center">
                      &nbsp;</td>
                  <td align="left" colspan="2">
                      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; पंजीयन क्रमांक : 13997 / 1011</td>
              </tr>
              <tr>
                  <td align="center" colspan="4" style="font-size: 22px; font-weight: normal;" valign="bottom">
                    &nbsp; &nbsp; &nbsp;<span class="style1"> </span>
                      <span class="style2"> श्री खरे वैश्य गुप्ता समाज रीवा (म.प्र.) </span>
                    <br />
                    कार्यालय: श्री कष्ठहरण शिव मंदिर, गुढहाई बाजार, रीवा(म. प्र.) ४८६००१</td>
              </tr>
              <tr>
                  <td align="center" colspan="4" 
                      style="border-bottom: 1px solid #808080; font-size: medium; font-weight: normal; " 
                      valign="top">
                
                      </td>
              </tr>
              <tr>
                  <td height="35">
                      आवेदन क्रमांक </td>
                  <td align="left">
                      <asp:Label ID="lblApplicationNo" runat="server" CssClass="Label" 
                                    Font-Bold="True" Font-Size="13px"></asp:Label></td>
                  <td>
                      &nbsp;</td>
                  <td>
                      &nbsp;</td>
              </tr>
              <tr>
                  <td height="35">
                      आवेदक का नाम (श्री) </td>
                  <td align="left">
                      <asp:Label ID="lblApplicantName" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label>
                                    </td>
                  <td>
                      पिता का नाम (श्री)</td>
                  <td align="left">
                      <asp:Label ID="lblFatherName" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td height="35">
                      उम्र </td>
                  <td align="left">
                      <asp:Label ID="lblage" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
                  <td>
                      शिक्षा </td>
                  <td align="left">
                      <asp:Label ID="lblEducation" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td height="35">
                      ब्लड ग्रुप&nbsp; </td>
                  <td align="left">
                      <asp:Label ID="lblBloodGroup" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
                  <td>
                      पत्र व्यवहार का पता </td>
                  <td align="left">
                      <asp:Label ID="lblAddress" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td height="35">
                      तहसील </td>
                  <td align="left">
                      <asp:Label ID="lblTehsil" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
                  <td>
                      जिला </td>
                  <td align="left">
                      <asp:Label ID="lblDistrict" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td>
                      सहयोग राशि </td>
                  <td align="left">
                      <asp:Label ID="lblDonation" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
                  <td>
                      व्यापार </td>
                  <td align="left" >
                      <asp:Label ID="lblBusiness" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td height="35">
                      माशिक आय </td>
                  <td align="left">
                      <asp:Label ID="lblMonthlyIncome" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
                  <td>
                      मोबाइल नंबर </td>
                  <td align="left">
                      <asp:Label ID="lblMobile" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td height="35">
                      जन्म
                    दिनांक
                  </td>
                  <td align="left">
                      <asp:Label ID="lblDate" runat="server" Font-Bold="True" CssClass="Label" 
                                    Font-Size="13px"></asp:Label></td>
                  <td>
                      ई-मेल </td>
                  <td align="left">
                      <asp:Label ID="lblEmail" runat="server" Font-Bold="True"  
                                    Font-Size="13px"></asp:Label></td>
              </tr>
              <tr>
                  <td>
                      &nbsp;</td>
                  <td align="left">
                      &nbsp;</td>
                  <td>
                      &nbsp;</td>
                  <td align="left">
                      &nbsp;</td>
              </tr>
              <tr>
                  <td height="35">
                      फोटो</td>
                  <td rowspan="2" align="left">
                       

                    <center style="width: 155px; ">
                        <asp:Image ID="Image1" runat="server" Height="175px" Width="155px" 
                            ImageUrl="~/DefaultImages/NotFound.jpg" /><br />
                       
                    </center> </td>
                  <td>
                      हस्ताक्षर </td>
                  <td rowspan="2" align="left">
                    
                     

                        <asp:Image ID="Image2" runat="server" Height="80px" Width="130px" 
                            ImageUrl="~/DefaultImages/sig.jpg" /><br />
                       
                    </td>
              </tr>
              <tr>
                  <td height="35">
                      &nbsp;</td>
                  <td>
                      &nbsp;</td>
              </tr>
              <tr>
                  <td>
                      &nbsp;</td>
                  <td>
                      &nbsp;</td>
                  <td>
                      &nbsp;</td>
                  <td align="left">
                      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  
                            </td>
              </tr>
              <tr>
                  <td height="35" align="justify" colspan="4">
                      मैं शपथ पूर्वक बचन देता हूँ कि समाज की कार्यकारिणी सदस्य पदाधिकारी पद पर रह्ते 
                      हुए समाज के कार्यों मे अपनी जिम्मेदारी पूरे लगन एवम निष्ठा पूर्वक नि:स्वार्थ भाव 
                      से निर्वहन करुंगा । सामाजिक एकता बनाये रखने में अपना पूर्ण सहयोग प्रदान करुंगा । 
                      कार्यकारिणी द्वारा लाये गये प्रस्ताव पर अपनी सूझबूझ से कार्यकारिणी में ही विचार 
                      बिमर्श करूँगा । </td>
              </tr>
              <tr>
                  <td height="35" colspan="4" align="center">
                      श्री खरे वैश्य गुप्ता समाज रीवा, पिन कोड - 486 001<br />
                      Website: <span class="style3">Shrikharevaishyasamaj.com </span> </td>
              </tr>
            
              <tr>
                  <td colspan="4">
                      &nbsp;</td>
              </tr>
            
                    </table>
                    <br />
   
    </div>
    
    <table  cellpadding="0" cellspacing="0" style="border-color: #C0C0C0; width: 100%">
        <tr>
            <td align="center" style="height: 50px">
                <br />
               <input id="Button1" 

                style="font-family: Arial; font-size: 14px; font-weight: bold" type="button"      
 
 
 
 
 
 

                value="Print" onclick="CallPrint('testparchi')"  />
            </td>
        </tr>
        <tr>
            <td align="center" 
                style="height: 50px; font-family: arial, Helvetica, sans-serif; font-weight: bold; font-size: 12px;">
                Note: If Images of form are not properly printed then you can select form by 
                mouse and can print by right click of mouse option.lick of mouse option.</td>
        </tr>
    </table>
    
    </form>
</body>
</html>
