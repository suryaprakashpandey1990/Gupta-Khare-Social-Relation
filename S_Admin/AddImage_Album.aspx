<%@ Page Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" Language="C#" MasterPageFile="~/S_Admin/MasterPage.master"
    AutoEventWireup="true" CodeFile="AddImage_Album.aspx.cs" Inherits="Rewa_Admin_AddImage_Album" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

<div class="panel panel-default">
        <div class="panel-heading">
            Album Photo Registration
        </div>
        <div class="panel-body">
            <div class="table-responsive">
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">
        
                       
            <tr>
                <td align="right">
                    Album
                </td>
                <td align="left">
                    <asp:DropDownList ID="cmbalbum" runat="server" Width="361px" DataSourceID="SqlDataSource2"
                        DataTextField="Album_Caption" DataValueField="Album_ID" 
                        AutoPostBack="True" Height="40px">
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>"
                        SelectCommand="SELECT [Album_ID], [Album_Caption] FROM [AlbumMaster]" 
                        ProviderName="<%$ ConnectionStrings:S_DBConnectionString.ProviderName %>">
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td align="right">
                    Image Order
                </td>
                <td align="left">
                    <asp:TextBox ID="txtimageorder" runat="server" Height="40px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="txtimageorder" Display="Dynamic" 
                        ErrorMessage="* Please enter valid Image order !" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td align="right">
                    Image Caption
                </td>
                <td align="left">
                    <asp:TextBox ID="txtimageCaption" runat="server" Height="40px" Width="363px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtimageCaption" Display="Dynamic" 
                        ErrorMessage="* Image caption can not be blank !"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td align="right">
                    Image
                </td>
                <td align="left">
                    <asp:FileUpload ID="FileUpload1" runat="server" Width="216px" Height="40px" />
                </td>
            </tr>
            <tr>
                <td align="right">
                    Cover Image
                </td>
                <td align="left">
                    <asp:CheckBox ID="CheckBox1" runat="server" />
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td align="left">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lblid" runat="server" Visible="False" Text=" "></asp:Label>
                </td>
                <td align="left">
                    <asp:Button ID="Button6" runat="server" Font-Bold="True" Height="40px" Text="SUBMIT"
                        OnClick="Button6_Click" Width="100px" />
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td align="left">
                    <asp:Label ID="Label2" runat="server"></asp:Label>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="2"
                        DataKeyNames="Image_ID" DataSourceID="SqlDataSource1" ForeColor="Black"
                        Width="100%" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="LightGoldenrodYellow"
                        BorderColor="Tan" BorderWidth="1px">
                        <FooterStyle BackColor="Tan" />
                        <Columns>
                            <asp:BoundField DataField="Image_ID" HeaderText="ID" ReadOnly="True" SortExpression="Image_ID" />
                            <asp:BoundField DataField="Image_Order" HeaderText="Order" SortExpression="Image_Order" />
                            <asp:BoundField DataField="Image_Caption" HeaderText="Image Caption" SortExpression="Image_Caption" />
                            <asp:BoundField DataField="Album_Image" HeaderText="Image" SortExpression="Album_Image" />
                            <asp:CheckBoxField DataField="Is_Album_Cover" HeaderText="Album Cover" SortExpression="Is_Album_Cover" />
                            <asp:CommandField HeaderText="Delete" ButtonType="Button" 
                                ShowDeleteButton="True" CausesValidation="False" />
                        </Columns>
                        <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                        <HeaderStyle BackColor="Tan" Font-Bold="True" />
                        <AlternatingRowStyle BackColor="PaleGoldenrod" />
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td>
                    &nbsp;
                </td>
                <td>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>"
                        SelectCommand="SELECT * FROM [ImageMaster] WHERE ([Album_ID] = @Album_ID)"
                         DeleteCommand="DELETE FROM [ImageMaster] WHERE [Image_ID] = @Image_ID"
                        InsertCommand="INSERT INTO [ImageMaster] ([Image_ID], [Album_ID], [Image_Order], [Album_Image], [Image_Caption], [Is_Album_Cover]) VALUES (@Image_ID, @Album_ID, @Image_Order, @Album_Image, @Image_Caption, @Is_Album_Cover)"
                        UpdateCommand="UPDATE [ImageMaster] SET [Album_ID] = @Album_ID, [Image_Order] = @Image_Order, [Album_Image] = @Album_Image, [Image_Caption] = @Image_Caption, [Is_Album_Cover] = @Is_Album_Cover WHERE [Image_ID] = @Image_ID"
                       
                        ProviderName="<%$ ConnectionStrings:S_DBConnectionString.ProviderName %>">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="cmbalbum" Name="Album_ID" PropertyName="SelectedValue"
                                Type="Int32" />
                        </SelectParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="Image_ID" Type="Int32" />
                        </DeleteParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Album_ID" Type="Int32" />
                            <asp:Parameter Name="Image_Order" Type="Int32" />
                            <asp:Parameter Name="Album_Image" Type="Object" />
                            <asp:Parameter Name="Image_Caption" Type="String" />
                            <asp:Parameter Name="Is_Album_Cover" Type="Boolean" />
                            <asp:Parameter Name="Image_ID" Type="Int32" />
                        </UpdateParameters>
                        <InsertParameters>
                            <asp:Parameter Name="Image_ID" Type="Int32" />
                            <asp:Parameter Name="Album_ID" Type="Int32" />
                            <asp:Parameter Name="Image_Order" Type="Int32" />
                            <asp:Parameter Name="Album_Image" Type="Object" />
                            <asp:Parameter Name="Image_Caption" Type="String" />
                            <asp:Parameter Name="Is_Album_Cover" Type="Boolean" />
                        </InsertParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
        </table>
    </div>
    </div>
     </div> 
 
</asp:Content>
