<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true" CodeFile="ENQUIRY_List.aspx.cs" Inherits="S_Admin_DaanData_Contact_List" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">


        <div style="font-family: Arial, Helvetica, sans-serif; font-size: 16px; font-weight: Bold" align="center">
            ENQUIRY CONTACT LIST
        </div>
        
        
        <div align="center">
            <p >
               
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataKeyNames="Daan_ID" DataSourceID="SqlDataSource1" 
                    ForeColor="#333333" Width="100%" AllowPaging="True">
                    <RowStyle BackColor="#E3EAEB" Height="50px" />
                    <Columns>
                    <asp:TemplateField HeaderText="S.No.">
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%#Container.DataItemIndex+1+"." %>'></asp:Label>
                    </ItemTemplate>
                      </asp:TemplateField>
                        <asp:BoundField DataField="Daan_ID" HeaderText="Daan_ID" 
                            SortExpression="Daan_ID" ReadOnly="True" Visible="false" />
                        <asp:BoundField DataField="DaanData_Name" HeaderText="Name" 
                            SortExpression="DaanData_Name">
                       
                        </asp:BoundField>
                       
                        <asp:BoundField DataField="Email" HeaderText="Email" 
                            SortExpression="Email" >
                        </asp:BoundField>
                        <asp:BoundField DataField="City" HeaderText="City" 
                            SortExpression="City" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Contact" HeaderText="Contact" 
                            SortExpression="Contact" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Address" HeaderText="Message/Query" 
                            SortExpression="Address" >
                        </asp:BoundField>
                        
                        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
                        
                    </Columns>
                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <HeaderStyle BackColor="#C90000" Font-Bold="True" ForeColor="White" 
                        Height="40px" />
                    <EditRowStyle BackColor="#7C6F57" />
                    <AlternatingRowStyle BackColor="White" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
                    
                    SelectCommand="SELECT [Daan_ID], [DaanData_Name], [Email], [City], [Contact], [Address] FROM [DaanDataMaster]" 
                    DeleteCommand="DELETE FROM [DaanDataMaster] WHERE [Daan_ID] = @Daan_ID" 
                    InsertCommand="INSERT INTO [DaanDataMaster] ([Daan_ID], [DaanData_Name], [Email], [City], [Contact], [Address]) VALUES (@Daan_ID, @DaanData_Name, @Email, @City, @Contact, @Address)" 
                    
                    
                    UpdateCommand="UPDATE [DaanDataMaster] SET [DaanData_Name] = @DaanData_Name, [Email] = @Email, [City] = @City, [Contact] = @Contact, [Address] = @Address WHERE [Daan_ID] = @Daan_ID">
                    <DeleteParameters>
                        <asp:Parameter Name="Daan_ID" Type="Int32" />
                    </DeleteParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="DaanData_Name" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                        <asp:Parameter Name="City" Type="String" />
                        <asp:Parameter Name="Contact" Type="String" />
                        <asp:Parameter Name="Address" Type="String" />
                        <asp:Parameter Name="Daan_ID" Type="Int32" />
                    </UpdateParameters>
                    <InsertParameters>
                        <asp:Parameter Name="Daan_ID" Type="Int32" />
                        <asp:Parameter Name="DaanData_Name" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                        <asp:Parameter Name="City" Type="String" />
                        <asp:Parameter Name="Contact" Type="String" />
                        <asp:Parameter Name="Address" Type="String" />
                    </InsertParameters>
                </asp:SqlDataSource>
               </p>
            
                
              <%--<asp:TemplateField HeaderText="S.No.">
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%#Container.DataItemIndex+1 %>'></asp:Label>
                    </ItemTemplate>
                      </asp:TemplateField>
              
              
              
              
              --%>  
             <%-- <asp:TemplateField HeaderText="View/Print Form">
                        <ItemTemplate>
                        <a href='Print_Form.aspx?id=<%#Eval("Std_ID")%>'>View/Print</a>
                        
                         
                    
                        </ItemTemplate>
                        </asp:TemplateField>--%>
          
           
            <div style="clear: both">
            </div>
        </div>

</asp:Content>

