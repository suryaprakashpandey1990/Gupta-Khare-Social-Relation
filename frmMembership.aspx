<%@ Page Language="C#" AutoEventWireup="true" CodeFile="frmMembership.aspx.cs" Inherits="frmMembership2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Membership Form</title>
    <style type="text/css">
        .style1
        {
            font-size: 28pt;
        }
        .TextBox1
        {
            width: 80%;
            color: Gray;
            border-radius: 2px;
            text-indent: 5px;
        }
        .style3
        {
            height: 11px;
        }
        .style4
        {
            color: #808080;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div align="center">
        <table style="border: 1px solid #808080; width: 75%; font-family: arial, Helvetica, sans-serif;
            font-size: 12px; font-weight: bold; text-indent: 2px;">
            <tr>
                <td align="left" colspan="2" style="color: #FF0000">
                    The fields Marks with * Mandatory to fill..!&nbsp;
                    &nbsp;
                </td>
                <td align="left" colspan="2">
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
            </tr>
            <%--<tr>
                  <td align="center" colspan="4">
                      
                      <img src="Membership-Image/maa_karma.png" style="width: 120px; height: 120px" />&nbsp;
                      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  <img src="Membership-Image/rajadhar_singh.jpg" 
                          style="width: 120px; height: 120px" />&nbsp;
                     
                      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                   <img src="Membership-Image/SampatSahu.png" style="width: 120px; height: 120px" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  
                  <img src="Membership-Image/danveer_bhamashah.jpg" 
                          style="width: 120px; height: 120px" />
                      &nbsp;<br />
&nbsp;माता कर्मा देवी&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                      तैलप नरेश धार सिंह&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                      अमर सहीद संपत साहू&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                      दानवीर भामाशाह</td>
              </tr>--%>
            <tr>
                <td align="center" colspan="4" style="font-size: 22px; font-weight: normal;" valign="bottom">
                    &nbsp; &nbsp; &nbsp;<span class="style1"> श्री खरे वैश्य गुप्ता समाज रीवा (म.प्र.) </span>
                    <br />
                    कार्यालय: श्री कष्ठहरण शिव मंदिर, गुढहाई बाजार, रीवा(म. प्र.) ४८६००१</td>
            </tr>
            <tr>
                <td align="center" colspan="4" style="font-size: 22px; font-weight: normal; border-bottom-style: solid;
                    border-bottom-width: 1px; border-bottom-color: #808080;" valign="top">
                    &nbsp; &nbsp; &nbsp; <br />
                </td>
            </tr>
            <tr>
                <td height="35">
                    आवेदक का नाम (श्री)<asp:Label ID="Label2" runat="server" ForeColor="Red" 
                        Text="*"></asp:Label>
&nbsp;</td>
                <td>
                    <asp:TextBox ID="txtApplicants" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtApplicants" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
                <td>
                    पिता का नाम (श्री)
                    <asp:Label ID="Label3" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtFathersName" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="txtFathersName" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td height="35">
                    उम्र
                    <asp:Label ID="Label8" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtAge" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ControlToValidate="txtAge" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
                <td>
                    शिक्षा
                </td>
                <td>
                    <asp:TextBox ID="txtEducation" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td height="35">
                    ब्लड ग्रुप&nbsp;
                </td>
                <td>
                    <asp:TextBox ID="txtBloodGroup" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    पत्र व्यवहार का पता
                    <asp:Label ID="Label7" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="TextBox1" TextMode="MultiLine"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ControlToValidate="txtAddress" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td height="35">
                    तहसील
                    <asp:Label ID="Label5" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtTehsil" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                        ControlToValidate="txtTehsil" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
                <td>
                    जिला
                    <asp:Label ID="Label4" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtDistrict" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                        ControlToValidate="txtDistrict" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td>
                    सहयोग राशि
                </td>
                <td>
                    <asp:TextBox ID="txtdonationAmount" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    व्यापार
                </td>
                <td class="style3">
                    <asp:TextBox ID="txtBusiness" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td height="35">
                    माशिक आय
                </td>
                <td>
                    <asp:TextBox ID="txtMonthlyIncome" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    मोबाइल नंबर
                    <asp:Label ID="Label6" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtMobile" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                        ControlToValidate="txtMobile" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td height="35">
                    जन्म
                    दिनांक
                </td>
                <td>
                    <asp:TextBox ID="txtDate" runat="server" CssClass="TextBox1" Width="100px"></asp:TextBox>
                    <span class="style4">(DD-MM-YYYY)</span></td>
                <td>
                    ई-मेल
                </td>
                <td>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td height="35">
                    फोटो
                </td>
                <td rowspan="2" align="left">

                    <script type="text/javascript">
        function previewFile() {
            var preview = document.querySelector('#<%=Avatar.ClientID %>');
            var file = document.querySelector('#<%=FileUpload1.ClientID %>').files[0];
            var reader = new FileReader();

            reader.onloadend = function () {
                preview.src = reader.result;
            }

            if (file) {
                reader.readAsDataURL(file);
            } else {
                preview.src = "";
            }
        }
                    </script>

                    <center style="width: 155px;">
                        <asp:Image ID="Avatar" runat="server" Height="175px" Width="155px" 
                            ImageUrl="~/DefaultImages/NotFound.jpg" /><br />
                    </center>
                </td>
                <td>
                    हस्ताक्षर
                </td>
                <td rowspan="2" align="left">

                    <script type="text/javascript"> 
                
                function previewFile2() {
            var preview2 = document.querySelector('#<%=Avatar2.ClientID %>');
            var file2 = document.querySelector('#<%=FileUpload2.ClientID %>').files[0];
            var reader2 = new FileReader();

            reader2.onloadend = function () {
                preview2.src = reader2.result;
            }

            if (file2) {
                reader2.readAsDataURL(file2);
            } else {
                preview2.src = "";
            }
        }
                    </script>

                    <center style="width: 100px">
                        <asp:Image ID="Avatar2" runat="server" Height="80px" Width="130px" 
                            ImageUrl="~/DefaultImages/sig.jpg" /><br />
                        <input id="FileUpload2" type="file" name="file2" runat="server" onchange="previewFile2()"
                            style="width: 100px; color: #000000;" tabindex="78" title="select Signature" />
                    </center>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td height="35">
                    &nbsp;
                </td>
                <td>
                    <input id="FileUpload1" runat="server" name="file" onchange="previewFile()" style="width: 100px;
                        color: #000000;" tabindex="78" title="Choose Photo" type="file" />
                </td>
                <td>
                    &nbsp;
                </td>
                <td align="left">
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
            <tr>
                <td height="35" align="justify" colspan="4">
                    <asp:CheckBox ID="CheckBox1" runat="server" />
                    मैं शपथ पूर्वक बचन देता हूँ कि समाज की कार्यकारिणी सदस्य पदाधिकारी पद पर रह्ते हुए
                    समाज के कार्यों मे अपनी जिम्मेदारी पूरे लगन एवम निष्ठा पूर्वक नि:स्वार्थ भाव से
                    निर्वहन करुंगा । सामाजिक एकता बनाये रखने में अपना पूर्ण सहयोग प्रदान करुंगा । कार्यकारिणी
                    द्वारा लाये गये प्रस्ताव पर अपनी सूझबूझ से कार्यकारिणी में ही विचार बिमर्श करूँगा
                    ।
                </td>
            </tr>
            <tr>
                <td height="35" colspan="3">
                    &nbsp;
                    &nbsp;
                    &nbsp;
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label>
                </td>
                <td align="center">
                    <asp:Button ID="btnSubmit" runat="server" Text="Proceed to Submit" 
                        Height="35px" Width="150px"
                        OnClick="btnSubmit_Click" />
                </td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
