<%@ Page Language="C#" AutoEventWireup="true" CodeFile="frmDaanData.aspx.cs" Inherits="frmDaanData" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Contact information</title>
    <style type="text/css" >
   .TextBox1
    {
    	width:100%;
    	color:Gray;
    	border-Radius:4px;
    	text-indent:5px;
    	}
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    

  
      <table style="width: 100%; " border="0">
          <tr>
              <td height="30">
                  <asp:TextBox ID="txtName" runat="server" Height="25px" 
                      CssClass="TextBox1"></asp:TextBox>
                  <cc1:TextBoxWatermarkExtender ID="txtName_TextBoxWatermarkExtender" 
                      runat="server" Enabled="True" TargetControlID="txtName" 
                      WatermarkText="Your Name">
                  </cc1:TextBoxWatermarkExtender>
                <%--  <asp:RequiredFieldValidator ID="RequiredFieldValidator1" 
                      ControlToValidate="txtName" runat="server" 
                      ErrorMessage="आपका नाम खाली सबमिट नहीं होगा..!" Font-Size="12px" 
                      SetFocusOnError="True"></asp:RequiredFieldValidator>--%>
              </td>
              
          </tr>
          <tr>
              <td height="30">
                  <asp:TextBox ID="txtEmail" runat="server" Height="25px" 
                      CssClass="TextBox1"></asp:TextBox>
                  <cc1:TextBoxWatermarkExtender ID="txtEmail_TextBoxWatermarkExtender" 
                      runat="server" Enabled="True" TargetControlID="txtEmail" 
                      WatermarkText="Your E-mail">
                  </cc1:TextBoxWatermarkExtender>
              </td>
             
          </tr>
          <tr>
              <td height="30">
                  <asp:TextBox ID="txtCity" runat="server" Height="25px" 
                      CssClass="TextBox1"></asp:TextBox>
                  <cc1:TextBoxWatermarkExtender ID="txtCity_TextBoxWatermarkExtender" 
                      runat="server" Enabled="True" TargetControlID="txtCity" 
                      WatermarkText="City Name">
                  </cc1:TextBoxWatermarkExtender>
              </td>
             
          </tr>
          <tr>
              <td height="30">
                  <asp:TextBox ID="txtContact" runat="server" Height="25px" 
                      CssClass="TextBox1"></asp:TextBox>
                  <cc1:TextBoxWatermarkExtender ID="txtContact_TextBoxWatermarkExtender" 
                      runat="server" Enabled="True" TargetControlID="txtContact" 
                      WatermarkText="Contact number ">
                  </cc1:TextBoxWatermarkExtender>
              </td>
             
          </tr>
          <tr>
              <td>
                  <asp:TextBox ID="txtAddress" runat="server" Rows="3" TextMode="MultiLine" 
                      CssClass="TextBox1"></asp:TextBox>
                  <cc1:TextBoxWatermarkExtender ID="txtAddress_TextBoxWatermarkExtender" 
                      runat="server" Enabled="True" TargetControlID="txtAddress" 
                      WatermarkText="Message or Query">
                  </cc1:TextBoxWatermarkExtender>
              </td>
             
          </tr>
          <tr>
              <td height="35" align="center">
                  <asp:Button ID="btnSubmit" runat="server" Font-Bold="True" 
                      Font-Names="Arial" Font-Size="12px" Text="SUBMIT" 
                      Height="30px" Width="40%" CssClass="TextBox1" onclick="btnSubmit_Click"/>
              </td>
             
          </tr>
          <tr>
              <td height="35" align="center">
                  <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Arial" 
                      Font-Size="12px" ForeColor="White"></asp:Label>
                  <asp:Label ID="Label2" runat="server" ForeColor="Red"></asp:Label>
              </td>
             
          </tr>
      </table>

  
    </form>
</body>
</html>
