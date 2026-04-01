<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master"
    AutoEventWireup="true" CodeFile="Addvideo.aspx.cs" Inherits="SainikSchoolRewa_SchoolMaster_Addvideo"
    Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="../../GridviewStyle.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div style="font-family: Arial, Helvetica, sans-serif; font-size: 16px; font-weight: Bold" align="center">
       VIDEO GALLERY
        </div>
    <div align="center">
        <br />
        <table style="width: 100%; font-family: Arial; font-size: 13px;
            font-weight: bold; height: 300px; text-indent: 5px;">
            
            <tr>
                <td colspan="2" align="center" style="font-family: Arial; font-size: 16px; font-weight: bold;
                    color: #0000CC">
                    <asp:Label ID="lblerrormsg" runat="server" Font-Size="14px" ForeColor="Red" Visible="False"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="right" height="40" width="500">
                    Rank</td>
                <td align="left">
                    <asp:DropDownList ID="cmbevnt" runat="server" DataSourceID="SqlDataSource1"
                        DataTextField="S_N" DataValueField="S_N" Width="250px"
                        OnSelectedIndexChanged="cmbevnt_SelectedIndexChanged" Height="30px">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                        ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
                        SelectCommand="SELECT [S_N] FROM [VedioGallery]"></asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td align="right" height="40">
                    Video Heading</td>
                <td align="left">
                    <asp:TextBox ID="txthead" runat="server" Height="30px" Width="248px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txthead"
                        Display="Dynamic" ErrorMessage="*" Font-Bold="True" Font-Names="Arial" Font-Size="18px"
                        SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td align="right" height="40">
                    Video
                    Url</td>
                <td align="left">
                    <asp:TextBox ID="txturl" runat="server" Height="30px" Width="248px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txturl"
                        Display="Dynamic" ErrorMessage="*" Font-Bold="True" Font-Names="Arial" Font-Size="18px"
                        SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td align="right" height="40">
                    Decription
                </td>
                <td align="left">
                    <asp:TextBox ID="txtdec" runat="server" Height="40px" Width="248px" 
                        TextMode="MultiLine"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtdec"
                        Display="Dynamic" ErrorMessage="*" Font-Bold="True" Font-Names="Arial" Font-Size="18px"
                        SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td align="right" height="40">
                    Date
                </td>
                <td align="left">
                    <asp:TextBox ID="txtdate" runat="server" Height="25px" Width="127px"></asp:TextBox>
                    <cc1:CalendarExtender ID="txtdate_CalendarExtender" runat="server" 
                        Enabled="True" Format="dd-MM-yy" TargetControlID="txtdate">
                    </cc1:CalendarExtender>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtdate"
                        Display="Dynamic" ErrorMessage="*" Font-Bold="True" Font-Names="Arial" Font-Size="18px"
                        SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td align="right" height="40">
                    This is new Vedio&nbsp;
                </td>
                <td align="left">
                    <asp:CheckBox ID="CheckBox1" runat="server" />
                </td>
            </tr>
            <tr>
                <td height="40">
                    <asp:Label ID="Label2" runat="server" Visible="False" ForeColor="Red"></asp:Label>
                </td>
                <td align="left">
                    &nbsp;<asp:Button ID="Button1" runat="server" Height="30px" Text="Submit" 
                        OnClick="Button1_Click" style="font-weight: 700" Width="150px" />
                </td>
            </tr>
        </table>
        <br />
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            CellPadding="4" DataKeyNames="S_N" DataSourceID="SqlDataSource2" 
            ForeColor="#333333" GridLines="None" Width="100%">
            <RowStyle BackColor="#E3EAEB" Height="40px" />
            <Columns>
                <asp:BoundField DataField="S_N" HeaderText="S.No." ReadOnly="True" 
                    SortExpression="S_N" />
                <asp:BoundField DataField="Ved_Heading" HeaderText="Heading" 
                    SortExpression="Ved_Heading" />
                <asp:BoundField DataField="Ved_Url" HeaderText="URL" 
                    SortExpression="Ved_Url" />
                <asp:BoundField DataField="Ved_Des" HeaderText="Description" 
                    SortExpression="Ved_Des" />
                <asp:BoundField DataField="Ved_Date" 
                    HeaderText="Date" SortExpression="Ved_Date" DataFormatString="{0:d}" />
            </Columns>
            <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#666666" ForeColor="White" 
                HorizontalAlign="Center" />
            <SelectedRowStyle BackColor="#C5BBAF" ForeColor="#333333" Font-Bold="True" />
            <HeaderStyle BackColor="#CC6600" Font-Bold="True" ForeColor="White" 
                Height="45px" />
            <EditRowStyle BackColor="#7C6F57" />
            <AlternatingRowStyle BackColor="White" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
            ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
            SelectCommand="SELECT [S_N], [Ved_Heading], [Ved_Url], [Ved_Des], [Ved_Date] FROM [VedioGallery]">
        </asp:SqlDataSource>
        <br />
        <br />
    </div>
</asp:Content>
