
<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true" CodeFile="Applicants_List.aspx.cs" Inherits="Soss_Edu_Admin_Student_Admission_List" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    
        <div style="font-family: Arial, Helvetica, sans-serif; font-size: 16px; font-weight: Bold" align="center">
       MEMBERSHIP LIST
        </div>
        
        
        <div align="center">
            <p >
               
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataKeyNames="Reg_ID" DataSourceID="SqlDataSource1" 
                    ForeColor="#333333" Width="100%" AllowPaging="True">
                    <RowStyle BackColor="#E3EAEB" Height="60px" />
                    <Columns>
                    <asp:TemplateField HeaderText="S.No.">
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%#Container.DataItemIndex+1 %>'></asp:Label>
                    </ItemTemplate>
                        <ItemStyle HorizontalAlign="Left" />
                      </asp:TemplateField>
                        <asp:BoundField DataField="Reg_ID" HeaderText="Reg_ID" 
                            SortExpression="Reg_ID" ReadOnly="True"  Visible="false" />
                        <asp:BoundField DataField="Applicant_Name" HeaderText="Applicants Name" 
                            SortExpression="Applicant_Name">
                       
                            <ItemStyle HorizontalAlign="Justify" />
                        </asp:BoundField>
                       
                        <asp:BoundField DataField="Fathers_Name" HeaderText="Father's Name" 
                            SortExpression="Fathers_Name" >
                            <ItemStyle HorizontalAlign="Justify" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Age" HeaderText="Age" 
                            SortExpression="Age" >
                            <ItemStyle HorizontalAlign="Left" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Education" HeaderText="Education" 
                            SortExpression="Education" >
                            <ItemStyle HorizontalAlign="Justify" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Mobile_No" HeaderText="Mobile No." 
                            SortExpression="Mobile_No" >
                            <ItemStyle HorizontalAlign="Left" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Address" HeaderText="Address" 
                            SortExpression="Address" >
                            <ItemStyle HorizontalAlign="Justify" />
                        </asp:BoundField>
                        <asp:BoundField DataField="District" HeaderText="District" 
                            SortExpression="District" >
                             <ItemStyle HorizontalAlign="Left" />
                        </asp:BoundField>
                             <asp:CheckBoxField DataField="Terms" HeaderText="Terms" 
                            SortExpression="Terms" >
                                 <ItemStyle HorizontalAlign="Left" />
                        </asp:CheckBoxField>
                            <asp:TemplateField HeaderText="View & Print Form">
                        <ItemTemplate>
                        <a href='Print_Form.aspx?id=<%#Eval("Reg_ID")%>'>View & Print Form</a>
                                                                    
                        </ItemTemplate>
                                <ItemStyle HorizontalAlign="Left" />
                        </asp:TemplateField>
                        
                        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True">
                            <ItemStyle HorizontalAlign="Left" />
                        </asp:CommandField>
                        
                    </Columns>
                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <HeaderStyle BackColor="#C90000" Font-Bold="True" ForeColor="White" 
                        Height="45px" />
                    <EditRowStyle BackColor="#7C6F57" />
                    <AlternatingRowStyle BackColor="White" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
                    
                    SelectCommand="SELECT [Reg_ID], [Applicant_Name], [Fathers_Name], [Age], [District], [Terms], [Education], [Address], [Mobile_No] FROM [MimbershipRegistration]" 
                    DeleteCommand="DELETE FROM [MimbershipRegistration] WHERE [Reg_ID] = @Reg_ID" 
                    InsertCommand="INSERT INTO [MimbershipRegistration] ([Reg_ID], [Applicant_Name], [Fathers_Name], [Age], [District], [Terms], [Education], [Address], [Mobile_No]) VALUES (@Reg_ID, @Applicant_Name, @Fathers_Name, @Age, @District, @Terms, @Education, @Address, @Mobile_No)" 
                    
                    UpdateCommand="UPDATE [MimbershipRegistration] SET [Applicant_Name] = @Applicant_Name, [Fathers_Name] = @Fathers_Name, [Age] = @Age, [District] = @District, [Terms] = @Terms, [Education] = @Education, [Address] = @Address, [Mobile_No] = @Mobile_No WHERE [Reg_ID] = @Reg_ID">
                    <DeleteParameters>
                        <asp:Parameter Name="Reg_ID" Type="Int64" />
                    </DeleteParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="Applicant_Name" Type="String" />
                        <asp:Parameter Name="Fathers_Name" Type="String" />
                        <asp:Parameter Name="Age" Type="String" />
                        <asp:Parameter Name="District" Type="String" />
                        <asp:Parameter Name="Terms" Type="Boolean" />
                        <asp:Parameter Name="Education" Type="String" />
                        <asp:Parameter Name="Address" Type="String" />
                        <asp:Parameter Name="Mobile_No" Type="String" />
                        <asp:Parameter Name="Reg_ID" Type="Int64" />
                    </UpdateParameters>
                    <InsertParameters>
                        <asp:Parameter Name="Reg_ID" Type="Int64" />
                        <asp:Parameter Name="Applicant_Name" Type="String" />
                        <asp:Parameter Name="Fathers_Name" Type="String" />
                        <asp:Parameter Name="Age" Type="String" />
                        <asp:Parameter Name="District" Type="String" />
                        <asp:Parameter Name="Terms" Type="Boolean" />
                        <asp:Parameter Name="Education" Type="String" />
                        <asp:Parameter Name="Address" Type="String" />
                        <asp:Parameter Name="Mobile_No" Type="String" />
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

