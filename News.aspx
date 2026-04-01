<%@ Page Language="C#" AutoEventWireup="true" CodeFile="News.aspx.cs" Inherits="News" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>::साहू समाज रीवा में आपका स्वागत है  ,Sahu Samaj Rewa, MP, India</title>
</head>
<body>
    <form id="form1" runat="server">
    <div align="left">
                          <marquee direction="up" onmouseover="this.stop();" onmouseout="this.start();" scrollamount="2" scrolldlay="3" 
                              style="width: 100%px; height: 280px">
                    <div style="text-align:left;">
                        <asp:DataList ID="DataList1" runat="server" DataKeyField="ID" 
                            DataSourceID="SqlDataSource1" Height="50px" Width="100%" SeparatorStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                            <ul><li>
                            <asp:Label ID="IDLabel" runat="server" Text='<%# Eval("ID") %>' Visible="False" />
                             
                                
                               <a href='<%#"news_Detail.aspx?id="+ Eval("ID")%>' target="_parent" style="font-family: arial, Helvetica, sans-serif; font-size: 14px; font-weight: bold; font-style: normal; color: #993333; text-align:left;">  
                                
                                 <asp:Label ID="HeadingLabel" runat="server" Text='<%# Eval("Heading") %>' /> </a><img src="DefaultImages/new_icon.gif" />
                                      </li></ul>                         
                            </ItemTemplate>
                        </asp:DataList>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                            ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>" 
                            SelectCommand="SELECT [ID], [Heading] FROM [NewsMaster] order by [ID] desc">
                        </asp:SqlDataSource>
                        </div></marquee>
                      </div>
    </form>
</body>
</html>
