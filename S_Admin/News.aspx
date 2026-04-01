<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true"
    CodeFile="News.aspx.cs" Inherits="NagarNigam_Admin_News2" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <div class="panel panel-default">
        <div class="panel-heading">
             News & Events
        </div>
        <div class="panel-body">
            <div class="table-responsive">
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">
                   <tr>
                <td align="right">
                    News/Event Heading
                </td>
                 <td align="left">
                    <asp:TextBox ID="Txtheading" runat="server"  Height="40px"
                        Width="300px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*"
                        ControlToValidate="Txtheading" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            
            <tr>
                <td align="right">
                   About News & Event
                </td>
                <td align="left">
                    <asp:TextBox ID="Txtnewsdetail" runat="server" Height="100px" Rows="15" TextMode="MultiLine"
                        Width="300px" CssClass="Textbox_Future" ForeColor="Gray"></asp:TextBox>
                </td>
            </tr>
            
            <tr>
                <td align="right">
                    News/Event Image
                </td>
                 <td align="left">
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                &nbsp;<asp:Label ID="lblmes" runat="server" Font-Bold="True" Font-Size="12px" ForeColor="#CC0000"></asp:Label>
                    &nbsp;<asp:Label ID="lblmes0" runat="server" Font-Bold="True" Font-Size="12px" ForeColor="#CC0000"></asp:Label>
                </td>
            </tr>
            
            <tr>
                <td align="right">
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="12px" ForeColor="#CC0000"
                        Text="Field marks with * mandatory"></asp:Label>
                </td>
                 <td align="left">
                    <asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click"
                        Height="38px" Width="128px" />
                    &nbsp;<asp:Label ID="Label6" runat="server" Font-Bold="True" ForeColor="#003300"></asp:Label>
                </td>
            </tr>
            
    <tr><td colspan="2">
       
        </td></tr>
        </table> 
        
        
                <table class="table table-striped table-bordered table-hover" id="dataTables-example">
                    <tr>
                        
                        <td>
                                  
         <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="2"
            DataKeyNames="ID" DataSourceID="SqlDataSource1" Width="100%"
            AllowPaging="True" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" 
                                HorizontalAlign="Justify">
            <RowStyle HorizontalAlign="Justify" VerticalAlign="Top" />
            <Columns>
                <asp:TemplateField HeaderText="S.No.">
                    <ItemTemplate>
                        <asp:Label ID="Label2" runat="server" Text='<%#Container.DataItemIndex+1+"."%>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="ID" HeaderText="ID" ReadOnly="True" SortExpression="ID"
                    Visible="false" />
                <asp:BoundField DataField="Heading" HeaderText="News Heading" SortExpression="Heading">
                    <ItemStyle Font-Bold="True" />
                </asp:BoundField>
                
                
                <asp:BoundField DataField="News_Detail" HeaderText="News Detail" SortExpression="News_Detail">
                    <ItemStyle HorizontalAlign="Justify" VerticalAlign="Top" />
                </asp:BoundField>
                <asp:TemplateField HeaderText="News Image">
                    <ItemTemplate>
                        <asp:Image Width="50px" Height="50px" ID="Image1" ImageUrl='<%#"Showimage.ashx?ID="+Eval("ID")%>'
                            runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" Visible="false" />
                <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
            </Columns>
            <FooterStyle BackColor="Tan" />
            <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" 
                 HorizontalAlign="Justify" />
            <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
            <HeaderStyle BackColor="Tan" Font-Bold="True" HorizontalAlign="Left" VerticalAlign="Middle" />
            <AlternatingRowStyle BackColor="PaleGoldenrod" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>"
            SelectCommand="SELECT [ID], [Heading], [News_Detail], [Photo], [Type] FROM [NewsMaster]"
            DeleteCommand="DELETE FROM [NewsMaster] WHERE [ID] = @ID" InsertCommand="INSERT INTO [NewsMaster] ([ID], [Heading], [News_Detail], [Photo], [Type]) VALUES (@ID, @Heading, @News_Detail, @Photo, @Type)"
            UpdateCommand="UPDATE [NewsMaster] SET [Heading] = @Heading, [News_Detail] = @News_Detail, [Photo] = @Photo, [Type] = @Type WHERE [ID] = @ID"
            ProviderName="<%$ ConnectionStrings:S_DBConnectionString.ProviderName %>">
            <DeleteParameters>
                <asp:Parameter Name="ID" Type="Int32" />
            </DeleteParameters>
            <UpdateParameters>
                <asp:Parameter Name="Heading" Type="String" />
                <asp:Parameter Name="News_Detail" Type="String" />
                <asp:Parameter Name="Photo" Type="Object" />
                <asp:Parameter Name="Type" Type="String" />
                <asp:Parameter Name="ID" Type="Int32" />
            </UpdateParameters>
            <InsertParameters>
                <asp:Parameter Name="ID" Type="Int32" />
                <asp:Parameter Name="Heading" Type="String" />
                <asp:Parameter Name="News_Detail" Type="String" />
                <asp:Parameter Name="Photo" Type="Object" />
                <asp:Parameter Name="Type" Type="String" />
            </InsertParameters>
        </asp:SqlDataSource>  
                        </td>
                       
                    </tr>
                    </table>
        
        </div> 
        </div> 
    </div>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">

    
    <style type="text/css">
        .style1
        {
            height: 20px;
        }
    </style>

    
</asp:Content>

