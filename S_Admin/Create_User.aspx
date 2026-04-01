<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true" CodeFile="Create_User.aspx.cs" Inherits="MLCT_Admin_Change_Password" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">

    

</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   
    
    <div class="panel panel-default">
        <div class="panel-heading">
            Create new user
        </div>
        <div class="panel-body">
            <div class="table-responsive">
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">
    
       <tr>
        <td align="right" 
            >
            Name :</td>
        <td align="left">
            <asp:TextBox ID="txtname" runat="server" Width="200px" CssClass="Textbox" 
                Height="40px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ErrorMessage="The name field mandatory" ControlToValidate="txtname" 
                Display="None" SetFocusOnError="True"></asp:RequiredFieldValidator>
            <cc1:ValidatorCalloutExtender ID="ValidatorCalloutExtender2" runat="server" 
                TargetControlID="RequiredFieldValidator1">
            </cc1:ValidatorCalloutExtender>
        </td>
    </tr>
    <tr>
        <td align="right" >
            Email :</td>
        <td align="left" >
            <asp:TextBox ID="txtemail" runat="server" Width="200px" CssClass="Textbox" 
                Height="40px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td align="right" 
            >
            Contact :</td>
        <td align="left">
            <asp:TextBox ID="txtcontact" runat="server" Width="150px" MaxLength="10" 
                CssClass="Textbox" Height="40px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ErrorMessage="The contact field mandatory" ControlToValidate="txtcontact" 
                Display="None" SetFocusOnError="True"></asp:RequiredFieldValidator>
            <cc1:ValidatorCalloutExtender ID="ValidatorCalloutExtender3" runat="server" 
                TargetControlID="RequiredFieldValidator2">
            </cc1:ValidatorCalloutExtender>
        </td>
    </tr>
    <tr>
        <td align="right" 
            >
            Address :</td>
        <td align="left">
            <asp:TextBox ID="txtaddress" runat="server" Rows="3" TextMode="MultiLine" 
                Width="200px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td align="right" 
            >
            Login ID </td>
        <td align="left">
            <asp:TextBox ID="txtlogin_id" runat="server" Width="200px" CssClass="Textbox" 
                Height="40px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ErrorMessage="Please enter valid login id" ControlToValidate="txtlogin_id" 
                Display="None" SetFocusOnError="True"></asp:RequiredFieldValidator>
            <cc1:ValidatorCalloutExtender ID="ValidatorCalloutExtender4" runat="server" 
                TargetControlID="RequiredFieldValidator3">
            </cc1:ValidatorCalloutExtender>
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="12px" 
                ForeColor="#CC0000"></asp:Label>
        </td>
    </tr>
    <tr>
        <td align="right" 
            >
            Sex </td>
        <td align="left">
            <asp:DropDownList ID="cmbsex" runat="server" Height="40px" Width="100px">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
                <asp:ListItem>Other</asp:ListItem>
            </asp:DropDownList>
        </td>
    </tr>
    <tr>
        <td align="right" 
            >
            &nbsp;Password </td>
        <td align="left">
            <asp:TextBox ID="txtpass" runat="server" Width="200px" TextMode="Password" 
                CssClass="Textbox" Height="40px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td align="right"    >
            Confirm Password </td>
        <td align="left">
            <asp:TextBox ID="txtconfirmpass" runat="server" Width="200px" 
                TextMode="Password" CssClass="Textbox" Height="40px"></asp:TextBox>
            <asp:CompareValidator ID="CompareValidator1" runat="server" 
                ControlToValidate="txtpass" 
                ErrorMessage="Password and confirm password did not match" Display="None" 
                ControlToCompare="txtconfirmpass" SetFocusOnError="True"></asp:CompareValidator>
            <cc1:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" runat="server" 
                TargetControlID="CompareValidator1">
            </cc1:ValidatorCalloutExtender>
        </td>
    </tr>
    <tr>
        <td align="right">
            &nbsp;</td>
        <td align="left">
            <asp:Button ID="btnsubmit" runat="server" Text="Submit" 
                onclick="btnsubmit_Click" CssClass="SubmitBtn" Height="40px" 
                Width="150px" />
        &nbsp;<asp:Label ID="Label2" runat="server" ForeColor="#CC0000"></asp:Label>
        </td>
    </tr>
    

    </table>
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">
                  
                    <tr>
                       
                        <td>
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
        CellPadding="2" DataSourceID="SqlDataSource1" ForeColor="Black" 
        Width="100%" HorizontalAlign="Center" 
        DataKeyNames="userid" AllowPaging="True" PageSize="5" 
        BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px">
        <FooterStyle BackColor="Tan" />
        <RowStyle HorizontalAlign="Center" VerticalAlign="Middle" 
            Width="80px" />
        <Columns>
            <asp:BoundField DataField="userid" HeaderText="userid" 
                SortExpression="userid" Visible="false"/>
            <asp:BoundField DataField="username" HeaderText="Login ID" 
                SortExpression="username" >
                <ControlStyle Width="80px" />
            </asp:BoundField>
            <asp:BoundField DataField="password" HeaderText="Password" 
                SortExpression="password" >
                <ControlStyle Width="80px" />
            </asp:BoundField>
            <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" >
                <ControlStyle Width="100px" />
                <ItemStyle Width="100px" />
            </asp:BoundField>
            <asp:BoundField DataField="contact" HeaderText="Contact" 
                SortExpression="contact" >
                <ControlStyle Width="60px" />
            </asp:BoundField>
            <asp:BoundField DataField="address" HeaderText="address" 
                SortExpression="address">
                <ControlStyle Width="150px" />
            </asp:BoundField>
            <asp:BoundField DataField="name" HeaderText="Name" SortExpression="name" >
                <ControlStyle Width="150px" />
            </asp:BoundField>
            <asp:BoundField DataField="sex" HeaderText="Gender" SortExpression="sex" >
                <ControlStyle Width="50px" />
            </asp:BoundField>
            <asp:CommandField ButtonType="Button" ShowEditButton="True" HeaderText="Edit" 
                CausesValidation="False" >
                <ControlStyle Width="50px" />
            </asp:CommandField>
            <asp:CommandField ButtonType="Button" HeaderText="Delete" 
                ShowDeleteButton="True" CausesValidation="False" >
                <ControlStyle Width="50px" />
            </asp:CommandField>
        </Columns>
        <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" 
            HorizontalAlign="Center" />
        <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
        <HeaderStyle BackColor="Tan" Font-Bold="True" 
            Height="40px" />
        <EditRowStyle HorizontalAlign="Center" 
            VerticalAlign="Middle" Width="50px" />
        <AlternatingRowStyle BackColor="PaleGoldenrod" />
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
        DeleteCommand="DELETE FROM [UserMaster] WHERE [userid] = @userid" 
        SelectCommand="SELECT [userid], [username], [password], [Email], [contact], [address], [name], [sex] FROM [UserMaster]" 
        
        UpdateCommand="UPDATE [UserMaster] SET [username] = @username, [password] = @password, [Email] = @Email, [contact] = @contact, [address] = @address, [name] = @name, [sex] = @sex WHERE [userid] = @userid" 
        
         ProviderName="<%$ ConnectionStrings:S_DBConnectionString.ProviderName %>" 
        InsertCommand="INSERT INTO [UserMaster] ([userid], [username], [password], [Email], [contact], [address], [name], [sex]) VALUES (@userid, @username, @password, @Email, @contact, @address, @name, @sex)">
        <DeleteParameters>
            <asp:Parameter Name="userid" Type="Int32" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="username" Type="String" />
            <asp:Parameter Name="password" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="contact" Type="String" />
            <asp:Parameter Name="address" Type="String" />
            <asp:Parameter Name="name" Type="String" />
            <asp:Parameter Name="sex" Type="String" />
           
            <asp:Parameter Name="userid" Type="Int32" />
           
        </UpdateParameters>
       
        
       
       
    </asp:SqlDataSource> 
                        </td>
                        
                    </tr>
                    
                </table>
</div>
</div> 
</div> 

</asp:Content>




