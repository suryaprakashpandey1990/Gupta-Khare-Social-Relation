<%@ Page Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" Language="C#" MasterPageFile="~/S_Admin/MasterPage.master"
    AutoEventWireup="true" CodeFile="AddAlbum.aspx.cs" Inherits="Rewa_Admin_AddAlbum" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="panel panel-default">
        <div class="panel-heading">
            Album Registration
        </div>
        <div class="panel-body">
            <div class="table-responsive">
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">
                    <tr>
                        <td align="right">
                            Album Caption
                        </td>
                        <td align="left">
                            <asp:TextBox ID="txtcaption" runat="server" Height="40px" Width="250px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtcaption"
                                Display="Dynamic" ErrorMessage="* Album Caption can not be blank !" SetFocusOnError="True"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td align="right">
                            Album Order
                        </td>
                        <td align="left">
                            <asp:TextBox ID="txtorder" runat="server" Height="40px" Width="250px"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtorder"
                                Display="Dynamic" ErrorMessage="* Please enter valid Album order !" SetFocusOnError="True"></asp:RequiredFieldValidator>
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
                    
                </table>
                
                 <table class="table table-striped table-bordered table-hover" id="Table1">
                    <tr>
                        
                        <td>
                          <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="2"
                                DataKeyNames="Album_ID" DataSourceID="SqlDataSource1" ForeColor="Black" BackColor="LightGoldenrodYellow"
                                BorderColor="Tan" BorderWidth="1px" Width="100%">
                                <FooterStyle BackColor="Tan" />
                                <Columns>
                                    <asp:BoundField DataField="Album_ID" HeaderText="ID" ReadOnly="True" SortExpression="Album_ID" />
                                    <asp:BoundField DataField="Album_Caption" HeaderText="Caption" SortExpression="Album_Caption" />
                                    <asp:BoundField DataField="Album_Order" HeaderText="Order" SortExpression="Album_Order" />
                                    <asp:CommandField HeaderText="Delete" ButtonType="Button" ShowDeleteButton="True"
                                        CausesValidation="False" />
                                </Columns>
                                <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
                                <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                                <HeaderStyle BackColor="Tan" Font-Bold="True" />
                                <AlternatingRowStyle BackColor="PaleGoldenrod" />
                            </asp:GridView>  
                        </td>
                       
                    </tr>
                    </table>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>"
                                SelectCommand="SELECT * FROM [AlbumMaster]" ProviderName="<%$ ConnectionStrings:S_DBConnectionString.ProviderName %>"
                                DeleteCommand="DeleteAlbumANDImage" DeleteCommandType="StoredProcedure">
                                <DeleteParameters>
                                    <asp:Parameter Name="Album_ID" Type="Int32" />
                                </DeleteParameters>
                            </asp:SqlDataSource>
            </div>
        </div>
    </div>
    <%--style="font-family: Arial; font-size: 12px; font-weight: bold; border-collapse: collapse; width: 95%;--%>
    
</asp:Content>
