<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true" CodeFile="Change_Password.aspx.cs" Inherits="MLCT_Admin_Change_Password" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="panel panel-default">
        <div class="panel-heading">
            Change Password
        </div>
        <div class="panel-body">
            <div class="table-responsive">
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">  

<tr>
        <td align="left">
            Old Password</td>
             <td align="left">
            <asp:TextBox ID="txtOld_Pass" runat="server" Width="200px" TextMode="Password" 
                CssClass="Textbox" Height="40px"></asp:TextBox>
        </td>
    </tr>

    <tr>
        <td align="left">
            New Password</td><td align="left">
            <asp:TextBox ID="txtnewpass" runat="server" Width="200px" TextMode="Password" 
                CssClass="Textbox" Height="40px"></asp:TextBox>
            <asp:CompareValidator ID="CompareValidator1" runat="server" 
                ControlToCompare="txtnewpass" ControlToValidate="txtconfirmpass" 
                ErrorMessage="New password and confirm password did not match" 
                SetFocusOnError="True" Display="None"></asp:CompareValidator>
            <cc1:ValidatorCalloutExtender
                ID="ValidatorCalloutExtender1" runat="server" 
                TargetControlID="CompareValidator1">
            </cc1:ValidatorCalloutExtender>
        </td>
    
        
    </tr>
    <tr>
        <td align="left">
            Confirm Password </td><td align="left">
            <asp:TextBox ID="txtconfirmpass" runat="server" Width="200px" 
                TextMode="Password" CssClass="Textbox" Height="40px"></asp:TextBox>
        &nbsp;</td>
    </tr>
    
    <tr><td></td>
        <td align="left">
            <asp:Button ID="btnchangepass" runat="server" Text="Change" 
                onclick="btnsubmit_Click" CssClass="SubmitBtn" Height="40px" 
                Width="100px" />
        &nbsp;<asp:Label ID="Label2" runat="server" ForeColor="#CC0000"></asp:Label>
        &nbsp;<asp:Label ID="Label3" runat="server" ForeColor="#CC0000"></asp:Label>
        </td>
    </tr>
    </table>
</div> 
</div> 
</div>
</asp:Content>

