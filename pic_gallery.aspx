<%@ Page Title="::साहू समाज रीवा में आपका स्वागत है  ,Sahu Samaj Rewa, MP, India" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="pic_gallery.aspx.cs" Inherits="pic_gallery" %>

  

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">






 
  
      <p class="main-heading">फोटो गैलिरी</p>
     
      <div class="text1">
      
      
    <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" RepeatColumns="4"
        DataKeyField="Album_ID" CellPadding="0" RepeatDirection="Horizontal"
        Style="margin-right: 0px;" Width="100%" >
       
        <ItemTemplate>
          <%-- <div align="center" style="width:100%;">
           <div style="width:100%; ">
          <%-- <a href="#">--%>
           
        <%-- <%-- </a>--%>
          <a href='<%#"ShowAlbumImage.aspx?Alid=" + Eval("Album_ID")%>'>
          <asp:Image ID="img" runat="server" ImageUrl='<%#"Showimagenew.ashx?id=" + Eval("Image_ID") %>' Width="100%" Height="220px" />
         <p align="center" style="font-family: Arial, Helvetica, sans-serif; font-size: 14px; font-weight: bold; color: #CC00FF"> <%# Eval("Album_Caption") %></p> 
          </a>
          <%--
          <br />
          </div>
           </div>--%>
           
        </ItemTemplate>
       
       
    </asp:DataList>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:S_DBConnectionString %>"
        SelectCommand="SELECT * FROM [QAlbumDetail]" 
        ProviderName="<%$ ConnectionStrings:S_DBConnectionString.ProviderName %>"></asp:SqlDataSource>
 </div> 



 
</asp:Content>
