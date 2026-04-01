<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="ShowAlbumImage.aspx.cs" Inherits="ShowAlbumImage" Title="Picture Gallery" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
   
   
   
   
    <div class="wrapper bgded overlay light" style="background-image: url('images/02.jpg')">
        <section class="hoc container clear"> 
    <!-- ################################################################################################ -->   
   
    <div class="clear"></div>
  </section>
    </div>
    <!-- ################################################################################################ -->
    <div class="wrapper row3">
        <div id="areas" class="hoc clear">
            <!-- ################################################################################################ -->
            <ul class="nospace group">
                <li class="one_quarter first">
                    <div class="group">
                        <i class="icon fa fa-bank"></i>
                        <p class="heading">
                            <a href="Admission.aspx">Admission</a></p>
                    </div>
                </li>
                <li class="one_quarter">
                    <div class="group">
                        <i class="icon fa fa-bullhorn"></i>
                        <p class="heading">
                            <a href="Uniforn.aspx">Uniform</a></p>
                    </div>
                </li>
                <li class="one_quarter">
                    <div class="group">
                        <i class="icon fa fa-building-o"></i>
                        <p class="heading">
                            <a href="pic_gallery.aspx">Picture Gallery</a></p>
                    </div>
                </li>
                <li class="one_quarter">
                    <div class="group">
                        <i class="icon fa fa-plus"></i>
                        <p class="heading">
                            <a href="Contact_us.aspx">Contact us</a></p>
                    </div>
                </li>
            </ul>
            <!-- ################################################################################################ -->
            <div class="clear">
            </div>
        </div>
    </div>
    <!-- ################################################################################################ -->
    <div class="wrapper row3">
        <main class="hoc container clear"> 
    <!-- main body -->

    <div class="content"> 
   
      <p class="heading_text">Gallery</h2>
     
     
        <div align="center" style="width: 100%"><a href="pic_gallery.aspx">
            Back</a></div>
<div align="center">
    <asp:FormView ID="FormView1" runat="server" DataKeyNames="Image_ID" 
       Height="400px" HorizontalAlign="Center" 
        OnItemCommand="Formview_OnItemCommand" Width="70%">
        <ItemTemplate>
            <Table cellspacing="0"  cellpadding="0">
               
               
                <tr>
                    <td colspan="2" align="center">
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("Image_Order") %>' 
                            Visible="false" />
                        <asp:Image ID="Image1" runat="server" Height="500px" 
                            ImageUrl='<%# "~/Showimage1.ashx?id="+Eval("Image_ID") %>' Width="100%" />
                    </td>
                </tr>
                <tr valign="top">
                    <td align="center" colspan="2">
                        <asp:Label ID="lbldetail" runat="server" ForeColor="Black" 
                            Text='<%# Eval("Image_Caption") %>' Width="100%"> </asp:Label>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" style="width: 50%"> <div style="width: 100%;">
                    <div style="float:left;">
                        <asp:Button ID="btnprevious" runat="server" 
                            CommandArgument='<%# Eval("Image_Order") %>' CommandName="previous" 
                            Text="&lt;&lt;" /></div> <div style="float:right;">
                    
                   
                        <asp:Button ID="btnnext" runat="server" 
                            CommandArgument='<%# Eval("Image_Order") %>' CommandName="Next" 
                            Text="&gt;&gt;" />
                            <asp:Label ID="lbl" runat="server" Text='<%# Eval("Image_Order") %>' Visible="False"></asp:Label></div></div> 
                    </td>
                </tr>
            </table>
        </ItemTemplate>
    </asp:FormView></div>
    
    <asp:Label ID="lblsid" runat="server" Text="0" Visible="false"></asp:Label>
        
      </div>
   
  </main>
    </div>
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   

</asp:Content>

