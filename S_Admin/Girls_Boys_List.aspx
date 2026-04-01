<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true" CodeFile="Girls_Boys_List.aspx.cs" Inherits="S_Admin_Girls_Boys_List" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

 
        <div style="font-family: Arial, Helvetica, sans-serif; font-size: 16px; font-Gender: Bold" align="center">
       REGISTERED BOYS LIST
        </div>
        
        <div align="center">
            <p >
 <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataKeyNames="U_ID" DataSourceID="SqlDataSource1" 
                    ForeColor="#333333" Width="100%" AllowPaging="True">
                    <RowStyle BackColor="#E3EAEB" Height="60px" />
                    <Columns>
                    <asp:TemplateField HeaderText="&#2360;&#2306;.&#2325;&#2381;&#2352;.">
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%#Container.DataItemIndex+1 %>'></asp:Label>
                    </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                      </asp:TemplateField>
                        <asp:BoundField DataField="U_ID" HeaderText="U_ID" 
                            SortExpression="U_ID" ReadOnly="True"  Visible="False" />
                        <asp:BoundField DataField="U_Name" HeaderText="&#2344;&#2366;&#2350;" 
                            SortExpression="U_Name">
                       
                        </asp:BoundField>
                       
                        <asp:BoundField DataField="Dob" HeaderText="&#2332;&#2344;&#2381;&#2350; &#2342;&#2367;&#2344;&#2366;&#2306;&#2325;" 
                            SortExpression="Dob" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Education" HeaderText="&#2358;&#2367;&#2325;&#2381;&#2359;&#2366; " 
                            SortExpression="Education" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Post" HeaderText="&#2346;&#2342;" 
                            SortExpression="Post" >
                        </asp:BoundField>
                        <asp:BoundField DataField="ServiceCompany" HeaderText="&#2360;&#2306;&#2360;&#2381;&#2341;&#2366;&#2344;" 
                            SortExpression="ServiceCompany" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Gender" HeaderText="&#2354;&#2367;&#2306;&#2327;" 
                            SortExpression="Gender" Visible="false" >
                        </asp:BoundField>
                        <asp:BoundField DataField="District" HeaderText="&#2332;&#2367;&#2354;&#2366;" 
                            SortExpression="District" >
                        </asp:BoundField>
                             <asp:BoundField DataField="Mobile" HeaderText="&#2360;&#2306;&#2346;&#2352;&#2381;&#2325;" 
                            SortExpression="Mobile" />
                             <asp:TemplateField HeaderText="&#2347;&#2379;&#2335;&#2379;">
                    <ItemTemplate>
                        <asp:Image Width="120px" Height="100px" ID="Image1" ImageUrl='<%#"../ShowimageUU.ashx?ID="+Eval("U_ID")%>'
                            runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                        
                        <asp:CommandField DeleteText="हटायें" HeaderText="हटायें" 
                            ShowDeleteButton="True" />
                        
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
                    
                    DeleteCommand="DELETE FROM [UUMaster] WHERE [U_ID] = @U_ID" 
                    SelectCommand="SELECT [U_ID], [U_Name], [Dob], [Education], [Post], [ServiceCompany], [Gender], [District], [Mobile], [Photo] FROM [UUMaster] WHERE ([Gender] = @Gender)">
                   
                    <SelectParameters>
                        <asp:Parameter DefaultValue="Male" Name="Gender" Type="String" />
                    </SelectParameters>
                     <DeleteParameters>
                        <asp:Parameter Name="U_ID" Type="Int64" />
                    </DeleteParameters>
                </asp:SqlDataSource>
               
                
                
               </p>
            <br />
            <div style="font-family: Arial, Helvetica, sans-serif; font-size: 16px; font-Gender: Bold" align="center">
       REGISTERED GIRLS LIST
        </div>
            <p >
 <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataKeyNames="U_ID" DataSourceID="SqlDataSource2" 
                    ForeColor="#333333" Width="100%" AllowPaging="True">
                    <RowStyle BackColor="#E3EAEB" Height="60px" />
                    <Columns>
                    <asp:TemplateField HeaderText="&#2360;&#2306;.&#2325;&#2381;&#2352;.">
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%#Container.DataItemIndex+1 %>'></asp:Label>
                    </ItemTemplate>
                        <ItemStyle HorizontalAlign="Center" />
                      </asp:TemplateField>
                        <asp:BoundField DataField="U_ID" HeaderText="U_ID" 
                            SortExpression="U_ID" ReadOnly="True"  Visible="False" />
                        <asp:BoundField DataField="U_Name" HeaderText="&#2344;&#2366;&#2350;" 
                            SortExpression="U_Name">
                       
                        </asp:BoundField>
                       
                        <asp:BoundField DataField="Dob" HeaderText="&#2332;&#2344;&#2381;&#2350; &#2342;&#2367;&#2344;&#2366;&#2306;&#2325;" 
                            SortExpression="Dob" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Education" HeaderText="&#2358;&#2367;&#2325;&#2381;&#2359;&#2366; " 
                            SortExpression="Education" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Post" HeaderText="&#2346;&#2342;" 
                            SortExpression="Post" >
                        </asp:BoundField>
                        <asp:BoundField DataField="ServiceCompany" HeaderText="&#2360;&#2306;&#2360;&#2381;&#2341;&#2366;&#2344;" 
                            SortExpression="ServiceCompany" >
                        </asp:BoundField>
                        <asp:BoundField DataField="Gender" HeaderText="&#2354;&#2367;&#2306;&#2327;" 
                            SortExpression="Gender" Visible="false" >
                        </asp:BoundField>
                        <asp:BoundField DataField="District" HeaderText="&#2332;&#2367;&#2354;&#2366;" 
                            SortExpression="District" >
                        </asp:BoundField>
                             <asp:BoundField DataField="Mobile" HeaderText="&#2360;&#2306;&#2346;&#2352;&#2381;&#2325;" 
                            SortExpression="Mobile" />
                             <asp:TemplateField HeaderText="&#2347;&#2379;&#2335;&#2379;">
                    <ItemTemplate>
                        <asp:Image Width="120px" Height="100px" ID="Image1" ImageUrl='<%#"../ShowimageUU.ashx?ID="+Eval("U_ID")%>'
                            runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                        
                        <asp:CommandField DeleteText="हटायें" HeaderText="हटायें" 
                            ShowDeleteButton="True" />
                        
                    </Columns>
                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <HeaderStyle BackColor="#C90000" Font-Bold="True" ForeColor="White" 
                        Height="45px" />
                    <EditRowStyle BackColor="#7C6F57" />
                    <AlternatingRowStyle BackColor="White" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
                    
                    DeleteCommand="DELETE FROM [UUMaster] WHERE [U_ID] = @U_ID" 
                    SelectCommand="SELECT [U_ID], [U_Name], [Dob], [Education], [Post], [ServiceCompany], [Gender], [District], [Mobile], [Photo] FROM [UUMaster] WHERE ([Gender] = @Gender)">
                   
                    <SelectParameters>
                        <asp:Parameter DefaultValue="Female" Name="Gender" Type="String" />
                    </SelectParameters>
                     <DeleteParameters>
                        <asp:Parameter Name="U_ID" Type="Int64" />
                    </DeleteParameters>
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

