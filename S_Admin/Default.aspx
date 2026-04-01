<%@ Page Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" Language="C#" AutoEventWireup="true"
    CodeFile="Default.aspx.cs" Inherits="GTVResort_Admin_Default" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA</title>
   <link rel="stylesheet" type="text/css" href="assets/css/style.css" />
</head>
<body>
    <div class="container">
        <div id="login">
            <form runat="server" id="Form1">
            <asp:ScriptManager ID="ScriptManager1" runat="server">
            </asp:ScriptManager>
            <fieldset class="clearfix">
                <p>
                    <span class="fontawesome-user"></span>
                    <asp:TextBox runat="server" ID="txtuid" onBlur="if(this.value == '') this.value = 'Username'"
                        onFocus="if(this.value == 'Username') this.value = ''" BorderStyle="None" />
                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender1" runat="server" TargetControlID="txtuid"
                        WatermarkText="Username">
                    </cc1:TextBoxWatermarkExtender>
                    <asp:RequiredFieldValidator ID="nreq" runat="server" Display="None" ErrorMessage="<b>This Field Mandatory </><br/> User id is Required"
                        ControlToValidate="txtuid"></asp:RequiredFieldValidator>
                    <cc1:ValidatorCalloutExtender ID="nreq_ValidatorCalloutExtender" runat="server" Enabled="True"
                        TargetControlID="nreq">
                    </cc1:ValidatorCalloutExtender>
                </p>
                <!-- JS because of IE support; better: placeholder="Username" -->
                <p>
                    <span class="fontawesome-lock"></span>
                    <asp:TextBox runat="server" ID="txtpwd" onBlur="if(this.value == '') this.value = 'Password'"
                        onFocus="if(this.value == 'Password') this.value = ''" TextMode="Password" BorderStyle="None" />
                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender2" runat="server" TargetControlID="txtpwd"
                        WatermarkText="Password">
                    </cc1:TextBoxWatermarkExtender>
                    <asp:RequiredFieldValidator ID="preq" runat="server" Display="None" ErrorMessage="<b>This Field Mandatory </b><br/> Password is Required"
                        ControlToValidate="txtpwd"></asp:RequiredFieldValidator>
                    <cc1:ValidatorCalloutExtender ID="preq_ValidatorCalloutExtender" runat="server" Enabled="True"
                        TargetControlID="preq">
                    </cc1:ValidatorCalloutExtender>
                </p>
                <!-- JS because of IE support; better: placeholder="Password" -->
                <p>
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Sign In" CssClass="input" /></p>
            </fieldset>
            </form>
            <p>
                <asp:Label ID="Label1" runat="server" ForeColor="#FF3300" Width="261px"></asp:Label></p>
        </div>
        <!-- end login -->
    </div>
    <%--<table style="height: 581px; width: 896px;" 
            align="center">
            <tr>
                <td align="center" valign="middle">
                    <table cellpadding="0" 
                        style="border: 1px solid #666666; height: 190px; margin-left: 0px; width: 289px; text-indent: 10px;">
                        <tr>
                            <td colspan="2" 
                                style="text-align: center; font-family: 'French Script MT';">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td>
                                Login ID</td>
                            <td style="text-align: left">
                                <asp:TextBox ID="txtuid" runat="server" Height="16px" 
                                    Width="104px"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Password</td>
                            <td style="text-align: left">
                                <asp:TextBox ID="txtpwd" runat="server" Height="16px" TextMode="Password" 
                                    Width="105px"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                </td>
                            <td style="text-align: left">
                                <asp:Button ID="Button1" runat="server" Font-Bold="True" Font-Names="Arial" 
                                    Font-Size="12px" Font-Underline="False" Height="32px" Text="Login" 
                                    Width="102px" onclick="Button1_Click" />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <asp:Label ID="Label1" runat="server" ForeColor="#FF3300" Width="261px"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <asp:RequiredFieldValidator ID="nreq" runat="server" Display="None" 
                                    ErrorMessage="<b>This Field Mandatory </><br/> User id is Required" 
                                    ControlToValidate="txtuid"></asp:RequiredFieldValidator>
                                    <cc1:ValidatorCalloutExtender ID="nreq_ValidatorCalloutExtender" runat="server" 
                                    Enabled="True" TargetControlID="nreq">
                                </cc1:ValidatorCalloutExtender>
                                    
                                <asp:RequiredFieldValidator ID="preq" runat="server" Display="None" 
                                    ErrorMessage="<b>This Field Mandatory </b><br/> Password is Required" 
                                    ControlToValidate="txtpwd"></asp:RequiredFieldValidator>
                                     <cc1:ValidatorCalloutExtender ID="preq_ValidatorCalloutExtender" runat="server" 
                                    Enabled="True" TargetControlID="preq">
                                </cc1:ValidatorCalloutExtender>
                                
                                
                               
                                
                            </td>
                        </tr>
                        </table>
                    <br />
                    <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
        </table>--%>
</body>
</html>
