<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" Title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server" >
      <h1>&#2358;&#2381;&#2352;&#2368; &#2326;&#2352;&#2375; &#2357;&#2376;&#2358;&#2381;&#8205;&#2351; गुप्‍ता  &#2360;&#2350;&#2366;&#2332; &#2344;&#2327;&#2352; &#2360;&#2350;&#2367;&#2340;&#2367; &#2352;&#2368;&#2357;&#2366; &#2350;&#2375; &#2310;&#2346;&#2325;&#2366; &#2360;&#2381;&#8205;&#2357;&#2366;&#2327;&#2340; &#2361;&#2376;</h1>
      
	  <div class="package">
        <div class="Tour">
          <div class="right">
            
            <p><b>अखिल भारतीय श्री खरे वैश्य समाज का इतिहास</b></p>
<p>विश्व की रचना के सम्बन्ध में प्राचीन धर्मग्रन्थो मे वर्णन मिलता है कि शेष सैय्या पर विराजमान भगवान विष्णु जी की नाभि से एक कमल प्रगट हुए। विश्व के पालन का भार श्री विष्णु को विश्व रचना का भार श्री ब्रह्मा जी को तथा संहार का भार श्री शिव जी को सौपा गया।</p>
<p>सृष्टि रचना के लिए ब्रह्मा जी ने कई मानस पुत्र उत्पन्न किए। उनमें  महर्षि मारीच के पुत्र उत्पन्न किए। उनमें महर्षि मारीच के पुत्र कष्यप मुनि का सृष्टि रचना में सबसे महत्वपूर्ण योगदान रहा है। </p>
<p>आज विश्व की अधिकांश प्रजातियाँ कश्यप मुनि की सन्ताने हैं। वैश्य समाज भी महर्षि कष्यप ऋषि की सन्तान है अतः हम लोग अपने को कष्यप गोत्र में पैदा होना मानते हैं। <a href="Society-vaish-samaj.aspx">और पढें</a></p>

          </div>
        </div>
        
      </div>
	  
      <div class="package">
        <div class="Tour">
          <div class="right">
            <h2> <a href="">&#2352;&#2332;&#2367;&#2360;&#2381;&#8205;&#2335;&#2352;&#2381;&#2337; &#2351;&#2369;&#2357;&#2340;&#2368;</a></h2>
            <div class="text">
             <%-- <marquee direction="left" height="150px" onmouseover="stop();" onmouseout="start();" style="padding-left:10px; vertical-align:middle;">
              </marquee>--%>
              
              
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
                        <asp:Image Width="120px" Height="100px" ID="Image1" ImageUrl='<%#"ShowimageUU.ashx?ID="+Eval("U_ID")%>'
                            runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                 <asp:TemplateField HeaderText="View Detail">
                <ItemTemplate>
                   <a href='View_Detail.aspx?id=<%#Eval("U_ID")%>' target="_blank">View Detail</a>
                </ItemTemplate>
                
                </asp:TemplateField>
                        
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
                    
                    
                    SelectCommand="SELECT [U_ID], [U_Name], [Dob], [Education], [Post], [ServiceCompany], [Gender], [District], [Mobile], [Photo] FROM [UUMaster] WHERE ([Gender] = @Gender) order by [U_ID] desc">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="Female" Name="Gender" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
               
            </div>
            
          </div>
        </div>
        <div class="Tour">
          <div class="right">
            <h2> <a href="">&#2352;&#2332;&#2367;&#2360;&#2381;&#8205;&#2335;&#2352;&#2381;&#2337; &#2351;&#2369;&#2357;&#2325;</a></h2>
            <div class="text">
              <%--<marquee direction="left" height="150px" onmouseover="stop();" onmouseout="start();" style="padding-left:10px; vertical-align:middle;">
              comming soon.
              </marquee>--%>
              
              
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
                        <asp:Image Width="120px" Height="100px" ID="Image1" ImageUrl='<%#"ShowimageUU.ashx?ID="+Eval("U_ID")%>'
                            runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
                 <asp:TemplateField HeaderText="View Detail">
                <ItemTemplate>
                   <a href='View_Detail.aspx?id=<%#Eval("U_ID")%>' target="_top">View Detail</a>
                </ItemTemplate>
                
                </asp:TemplateField>
                        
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
                    
                    
                    SelectCommand="SELECT [U_ID], [U_Name], [Dob], [Education], [Post], [ServiceCompany], [Gender], [District], [Mobile], [Photo] FROM [UUMaster] WHERE ([Gender] = @Gender) order by [U_ID] desc">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="Male" Name="Gender" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
               
              
            </div>
            
          </div>
        </div>
      </div>
     <div class="text">
</div>
      </p>
      <table width="100%" border="0" cellspacing="0" cellpadding="0">
        <tr>
          <td style="text-align:center;"><div class="row" vocab="http://schema.org/" typeof="Recipe">
            <!-- Title -->
            <div class="col-xs-12 page-header marginB10 marginT10 text-center">
              <h3 property="name">Shri Khare Vaishya Gupta Samaj Rewa, MP, INDIA.   <small> <span property="datePublished" datetime="2016-06-08">  </span> </small> </h3>
            </div>
            <!-- page-header -->
            <!-- Final pic -->
            <div class="col-xs-12 text-center marginB10">
              <div align="left"><img property="image" src=""/> </div>
            </div>
            <!-- col-xs-12 -->
            <!-- Description -->
            <div class="col-xs-12 line_height_25" property="description">
              <div class="panel panel-default">
                <div class="panel-body"> 
                  <!--more-->
                </div>
                <!-- panel-body -->
              </div>
              <!-- panel panel-default -->
            </div>
            <!-- col-xs-12 -->
            <!-- Pic 1 if present -->
            <!-- Descr1 if present -->
            <!-- Pic 2 if present -->
            <!-- Descr2 if present -->
            <!-- Prep info if present -->
            <div class="col-xs-12 text-center">
              <ul class="list-group list-inline">
                <li class="list-group-item"> 
                  <time property="cookTime"

datetime="PT15M"></time>
                </li>
                <li class="list-group-item"> <span class="glyphicon glyphicon-time"></span> Girls &amp; 
                    Boys, Marriesd 
                  <time property="prepTime"

datetime="PT30M">for Free Register here</time>
                </li>
                <li class="list-group-item"> <span class="glyphicon glyphicon-cutlery"></span> 
                    Contact Number - +91 9039765665  </li>
              </ul>
            </div></td>
        </tr>
      </table>
    </div>
    </form>
</asp:Content>

