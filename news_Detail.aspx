<%@ Page Language="C#" MasterPageFile="MasterPage.master" AutoEventWireup="true" CodeFile="news_Detail.aspx.cs" Inherits="NagarNigam_Admin_Detail" Title="::साहू समाज रीवा में आपका स्वागत है  ,Sahu Samaj Rewa, MP, India" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
    
    <div class="wrapper row3">
  <main class="hoc container clear"> 
    <!-- main body -->
    <!-- ################################################################################################ -->
    <div class="center btmspace-30">
      <h1 style="color:#CC0000; font-family:Arial;">News  Detail</h1>  
	  
    </div>
   
   <div align="center" id="testparchi" >
   
        <table cellpadding="0" cellspacing="0" 
            style="width: 100%; text-indent: 5px; line-height: 20px; border-radius:5px;">
            <tr>
                <td align="left" height="42" style="height: 20px">
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="18px" 
                        ForeColor="#333333"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="justify"><p >
                    <asp:Label ID="Label2" runat="server"></asp:Label></p> 
                </td>
            </tr>
            <tr>
                <td align="justify" id="dpfdo" runat="server">
                    </td>
            </tr>
            <tr>
                <td align="center" style="height: 238px">
                    <asp:Image ID="Image1" runat="server" />
                </td>
            </tr>
           
            <tr>
                <td align="justify">
                <asp:Label ID="lblmes" runat="server" Font-Bold="True" Font-Size="12px" 
                    ForeColor="#CC0000"></asp:Label>
                </td>
            </tr>
        </table>
       
   
    </div>
    
    <!-- ################################################################################################ -->
    <!-- / main body -->
    <div class="clear"></div>
  </main>
</div>
    
    

</asp:Content>

