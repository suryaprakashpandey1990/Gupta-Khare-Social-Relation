<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Girls-and-boys-marriage-ragistration.aspx.cs" Inherits="Girls_and_boys_marriage_ragistration" Title="Untitled Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style type="text/css">
        .style1
        {
            font-size: 28pt;
        }
        .TextBox1
        {
            width: 80%;
            color: Gray;
            border-radius: 2px;
            text-indent: 5px;
        }
        </style>
<h1>&#2358;&#2381;&#2352;&#2368; &#2326;&#2352;&#2375; &#2357;&#2376;&#2358;&#2381;&#8205;&#2351; &#2360;&#2350;&#2366;&#2332; - &#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2357;&#2367;&#2357;&#2366;&#2361; &#2352;&#2332;&#2367;&#2360;&#2381;&#8205;&#2335;&#2381;&#2352;&#2375;&#2358;&#2344; &#2347;&#2377;&#2352;&#2381;&#2350;</h1>
 <br />
 <form id="form1" runat="server">
 
<div class="text">
  
<br />
 <div align="center">
        <table style="border: 1px solid #808080; width: 90%; font-family: arial, Helvetica, sans-serif;
            font-size: 12px; font-weight: bold; text-indent: 2px;">
            <tr>
                <td align="left" colspan="2" style="color: #FF0000">
                    The fields Marks with * Mandatory to fill..!&nbsp; &nbsp;
                </td>
                <td align="left" colspan="2">
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
            </tr>
            <%--<tr>
                  <td align="center" colspan="4">
                      
                      <img src="Membership-Image/maa_karma.png" style="width: 120px; height: 120px" />&nbsp;
                      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  <img src="Membership-Image/rajadhar_singh.jpg" 
                          style="width: 120px; height: 120px" />&nbsp;
                     
                      &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                   <img src="Membership-Image/SampatSahu.png" style="width: 120px; height: 120px" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                  
                  <img src="Membership-Image/danveer_bhamashah.jpg" 
                          style="width: 120px; height: 120px" />
                      &nbsp;<br />
&nbsp;&#2350;&#2366;&#2340;&#2366; &#2325;&#2352;&#2381;&#2350;&#2366; &#2342;&#2375;&#2357;&#2368;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                      &#2340;&#2376;&#2354;&#2346; &#2344;&#2352;&#2375;&#2358; &#2343;&#2366;&#2352; &#2360;&#2367;&#2306;&#2361;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                      &#2309;&#2350;&#2352; &#2360;&#2361;&#2368;&#2342; &#2360;&#2306;&#2346;&#2340; &#2360;&#2366;&#2361;&#2370;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                      &#2342;&#2366;&#2344;&#2357;&#2368;&#2352; &#2349;&#2366;&#2350;&#2366;&#2358;&#2366;&#2361;</td>
              </tr>--%>
            <tr>
                <td align="center" colspan="4" style="font-size: 22px; font-weight: normal;" valign="bottom">
                    &nbsp; &nbsp; &nbsp;<span class="style1"> &#2358;&#2381;&#2352;&#2368; &#2326;&#2352;&#2375; &#2357;&#2376;&#2358;&#2381;&#2351; &#2360;&#2350;&#2366;&#2332; &#2352;&#2368;&#2357;&#2366; (&#2350;.&#2346;&#2381;&#2352;.) </span>
                    <br />
                    &#2325;&#2366;&#2352;&#2381;&#2351;&#2366;&#2354;&#2351;: &#2358;&#2381;&#2352;&#2368; &#2325;&#2359;&#2381;&#2336;&#2361;&#2352;&#2339; &#2358;&#2367;&#2357; &#2350;&#2306;&#2342;&#2367;&#2352;, &#2327;&#2369;&#2338;&#2361;&#2366;&#2312; &#2348;&#2366;&#2332;&#2366;&#2352;, &#2352;&#2368;&#2357;&#2366;(&#2350;. &#2346;&#2381;&#2352;.) &#2410;&#2414;&#2412;&#2406;&#2406;&#2407;  </td>
            </tr>
            <tr>
                <td align="center" colspan="4" style="font-size: 22px; font-weight: normal; border-bottom-style: solid;
                    border-bottom-width: 1px; border-bottom-color: #808080;" valign="top">
                    &#2351;&#2369;&#2357;&#2325; - &#2351;&#2369;&#2357;&#2340;&#2368; &#2346;&#2352;&#2367;&#2330;&#2351; &#2347;&#2366;&#2352;&#2381;&#2350;
                   <br />
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2325;&#2366; &#2344;&#2366;&#2350; <asp:Label ID="Label2" runat="server" ForeColor="Red" 
                        Text="*"></asp:Label>
                    &nbsp;</td>
                <td>
                    <asp:TextBox ID="txtUname" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtUname" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
                <td>
                    
                    &#2332;&#2344;&#2381;&#2350; &#2342;&#2367;&#2344;&#2366;&#2306;&#2325; (DD/MM/YYYY)<asp:Label ID="Label8" runat="server" ForeColor="Red" Text="*"></asp:Label>
                    
                                    </td>
                <td>
                    
                    <asp:TextBox ID="txtDob" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ControlToValidate="txtDob" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                    
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2332;&#2344;&#2381;&#2350; &#2360;&#2381;&#2341;&#2366;&#2344;                 </td>
                <td>
                    <asp:TextBox ID="txtDobPlace" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    &#2348;&#2366;&#2344;</td>
                <td>
                    <asp:TextBox ID="txtBan" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2314;&#2306;&#2330;&#2366;&#2312;&nbsp;
                </td>
                <td>
                    <asp:TextBox ID="txtHeight" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    &#2325;&#2379;&#2335;&#2367;                     
                </td>
                <td>
                    <asp:DropDownList ID="txtkoti" runat="server" Height="25px" Width="80%">
                        <asp:ListItem>Khariya</asp:ListItem>
                        <asp:ListItem>Kesharwani</asp:ListItem>
                        <asp:ListItem>Agrahri</asp:ListItem>
                        <asp:ListItem>Kashodhan</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2352;&#2306;&#2327;                </td>  
                <td>
                    <asp:TextBox ID="txtColor" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    &#2354;&#2367;&#2306;&#2327;
                                        </td>
                <td>
                    <asp:DropDownList ID="DropDownList2" runat="server" Height="25px" Width="80%">
                        <asp:ListItem>Male</asp:ListItem>
                        <asp:ListItem>Female</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2357;&#2381;&#2351;&#2357;&#2360;&#2366;&#2351; &#2357; &#2346;&#2340;&#2366;               </td>
                <td>
                    <asp:TextBox ID="txtBusiAddress" runat="server" CssClass="TextBox1" 
                        TextMode="MultiLine"></asp:TextBox>
                </td>
                <td>
                    &nbsp;&#2358;&#2367;&#2325;&#2381;&#2359;&#2366;                     <asp:Label ID="Label7" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtEducation" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2346;&#2342; </td>
                <td>
                    <asp:TextBox ID="txtPost" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                                        </td>
                <td>
                    &#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2351;&#2342;&#2367; &#2360;&#2352;&#2381;&#2357;&#2367;&#2360; &#2350;&#2375;&#2306; &#2361;&#2376;&#2306; &#2340;&#2379; &#2325;&#2367;&#2360; &#2325;&#2350;&#2381;&#2346;&#2344;&#2368; &#2350;&#2375;&#2306;</td>
                <td>
                    <asp:TextBox ID="txtServiceCompany" runat="server" CssClass="TextBox1" 
                        TextMode="MultiLine"></asp:TextBox>
                                        </td>
            </tr>
            <tr>
                <td height="35">
                    &#2349;&#2366;&#2312;</td>
                <td>
                    <asp:TextBox ID="txtBrother" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                                        </td>
                <td>
                    &#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340;/ &#2309;&#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340; </td>
                <td>
                    <asp:DropDownList ID="DropDownList3" runat="server" Height="25px" Width="80%">
                        <asp:ListItem>0 Married</asp:ListItem>
                        <asp:ListItem>1 Married</asp:ListItem>
                        <asp:ListItem>2 Married</asp:ListItem>
                        <asp:ListItem>3 Married</asp:ListItem>
                        <asp:ListItem>4 Married</asp:ListItem>
                        <asp:ListItem>5 Married</asp:ListItem>
                        <asp:ListItem>6 Married</asp:ListItem>
                        <asp:ListItem>7 Married</asp:ListItem>
                    </asp:DropDownList>
                                        </td>
            </tr>
            <tr>
                <td height="35">
                    &#2348;&#2361;&#2344;</td>
                <td>
                    <asp:TextBox ID="txSister" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                                        </td>
                <td>
                    &#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340;/ &#2309;&#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340; </td>
                <td>
                    <asp:DropDownList ID="DropDownList1" runat="server" Height="25px" Width="80%">
                        <asp:ListItem>0 Married</asp:ListItem>
                        <asp:ListItem>1 Married</asp:ListItem>
                        <asp:ListItem>2 Married</asp:ListItem>
                        <asp:ListItem>3 Married</asp:ListItem>
                        <asp:ListItem>4 Married</asp:ListItem>
                        <asp:ListItem>5 Married</asp:ListItem>
                        <asp:ListItem>6 Married</asp:ListItem>
                        <asp:ListItem>7 Married</asp:ListItem>
                    </asp:DropDownList>
                                        </td>
            </tr>
            <tr>
                <td height="35">
                    &#2346;&#2367;&#2340;&#2366; &#2325;&#2366; &#2344;&#2366;&#2350; (&#2358;&#2381;&#2352;&#2368;)                     <asp:Label ID="Label3" runat="server" ForeColor="Red" Text="*"></asp:Label></td>
                <td>
                    <asp:TextBox ID="txtFathersName" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="txtFathersName" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator></td>
                <td>
                    &#2346;&#2367;&#2340;&#2366; &#2357;&#2381;&#2351;&#2357;&#2360;&#2366;&#2351; </td>
                <td>
                    <asp:TextBox ID="txtFBusiness" runat="server" CssClass="TextBox1" 
                        TextMode="MultiLine"></asp:TextBox>
                    </td>
            </tr>
            <tr>
                <td height="35">
                    &#2350;&#2366;&#2340;&#2366; &#2325;&#2366; &#2344;&#2366;&#2350; </td>
                <td>
                    <asp:TextBox ID="txtMname" runat="server" CssClass="TextBox1" 
                        Height="25px"></asp:TextBox>
                </td>
                <td>
                    &#2344;&#2367;&#2357;&#2366;&#2360; &#2325;&#2366; &#2346;&#2340;&#2366; </td>
                <td>
                    <asp:TextBox ID="txtResiAddress" runat="server" CssClass="TextBox1" 
                        Height="25px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2340;&#2361;&#2360;&#2368;&#2354;
                    <asp:Label ID="Label5" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtTehsil" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                        ControlToValidate="txtTehsil" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
                <td>
                    &#2332;&#2367;&#2354;&#2366;
                    <asp:Label ID="Label4" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtDistrict" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                        ControlToValidate="txtDistrict" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2310;&#2343;&#2366;&#2352; &#2344;&#2306;&#2348;&#2352;
                </td>
                <td>
                    <asp:TextBox ID="txtAadhar" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                </td>
                <td>
                    &#2350;&#2379;&#2348;&#2366;&#2311;&#2354; &#2344;&#2306;&#2348;&#2352; (&#2350;&#2369;&#2326;&#2367;&#2351;&#2366; &#2325;&#2366;)
                    <asp:Label ID="Label6" runat="server" ForeColor="Red" Text="*"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txtMobile" runat="server" CssClass="TextBox1" Height="25px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                        ControlToValidate="txtMobile" ErrorMessage="*" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &#2347;&#2379;&#2335;&#2379;                 </td>
                <td rowspan="2" align="left">

                    <script type="text/javascript">
        function previewFile() {
            var preview = document.querySelector('#<%=Avatar.ClientID %>');
            var file = document.querySelector('#<%=FileUpload1.ClientID %>').files[0];
            var reader = new FileReader();

            reader.onloadend = function () {
                preview.src = reader.result;
            }

            if (file) {
                reader.readAsDataURL(file);
            } else {
                preview.src = "";
            }
        }
                    </script>

                    <center style="width: 155px;">
                        <asp:Image ID="Avatar" runat="server" Height="175px" Width="155px" 
                            ImageUrl="~/DefaultImages/NotFound.jpg" /><br />
                    </center>
                </td>
                <td>
                    &#2361;&#2360;&#2381;&#2340;&#2366;&#2325;&#2381;&#2359;&#2352;
                </td>
                <td rowspan="2" align="left">

                    <script type="text/javascript"> 
                
                function previewFile2() {
            var preview2 = document.querySelector('#<%=Avatar2.ClientID %>');
            var file2 = document.querySelector('#<%=FileUpload2.ClientID %>').files[0];
            var reader2 = new FileReader();

            reader2.onloadend = function () {
                preview2.src = reader2.result;
            }

            if (file2) {
                reader2.readAsDataURL(file2);
            } else {
                preview2.src = "";
            }
        }
                    </script>

                    <center style="width: 100px">
                        <asp:Image ID="Avatar2" runat="server" Height="80px" Width="130px" 
                            ImageUrl="~/DefaultImages/sig.jpg" /><br />
                        <asp:FileUpload id="FileUpload2" type="file" name="file2" runat="server" onchange="previewFile2()"
                            style="width: 100px; color: #000000;" tabindex="78" title="select Signature" />
                    </center>
                </td>
            </tr>
            <tr>
                <td height="35">
                    &nbsp;
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td height="35">
                    &nbsp;
                </td>
                <td>
                    <asp:FileUpload id="FileUpload1" runat="server" name="file" onchange="previewFile()" style="width: 100px;
                        color: #000000;" tabindex="78" title="Choose Photo" type="file" />
                </td>
                <td>
                    &nbsp;
                </td>
                <td align="left">
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
            </tr>
            <tr>
                <td height="35">
                    &nbsp;</td> <td height="35">
                    &nbsp;</td>
                <td  
                    style="font-family: arial, Helvetica, sans-serif; font-size: 18px; font-weight: bold">
                    &#2309;&#2349;&#2367;&#2349;&#2366;&#2357;&#2325; &#2328;&#2379;&#2359;&#2339;&#2366; &#2346;&#2366;&#2340;&#2381;&#2352;
                </td>
                <td align="left">
                    &nbsp;</td>
            </tr>
            <tr>
                <td height="35" align="justify" colspan="4">
                    <asp:CheckBox ID="CheckBox1" runat="server" />
                    &#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2360;&#2375; &#2360;&#2306;&#2348;&#2306;&#2343;&#2367;&#2340; &#2360;&#2306;&#2346;&#2370;&#2352;&#2381;&#2339; &#2313;&#2346;&#2352;&#2379;&#2325;&#2381;&#2340; &#2332;&#2366;&#2344;&#2325;&#2366;&#2352;&#2368; &#2361;&#2350;&#2366;&#2352;&#2375; &#2344;&#2367;&#2332;&#2368; &#2332;&#2381;&#2334;&#2366;&#2344; &#2350;&#2375;&#2306; &#2360;&#2361;&#2368;&nbsp; &#2357; &#2360;&#2340;&#2381;&#2351; 
                    &#2361;&#2376; &#2340;&#2341;&#2366; &#2346;&#2370;&#2352;&#2381;&#2339; &#2312;&#2350;&#2366;&#2344;&#2342;&#2366;&#2352;&#2368; &#2360;&#2375; &#2346;&#2352;&#2367;&#2330;&#2351; &#2347;&#2366;&#2352;&#2381;&#2350; &#2349;&#2352;&#2366; &#2327;&#2351;&#2366; &#2361;&#2376; &#2351;&#2342;&#2367; &#2325;&#2379;&#2312; &#2340;&#2381;&#2352;&#2369;&#2335;&#2367; &#2346;&#2366;&#2312; &#2332;&#2366;&#2340;&#2368; &#2361;&#2376; &#2340;&#2379; 
                    &#2313;&#2360;&#2325;&#2375; &#2354;&#2367;&#2319; &#2361;&#2350; &#2360;&#2381;&#2357;&#2351;&#2306;&nbsp; &#2332;&#2367;&#2350;&#2381;&#2350;&#2375;&#2342;&#2366;&#2352; &#2361;&#2379;&#2327;&#2375; |</td>
            </tr>
            <tr>
                <td height="35" colspan="3">
                    &nbsp; &nbsp; &nbsp;
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label>
                </td>
                <td align="center">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" 
                        Height="35px" Width="150px" onclick="btnSubmit_Click"
                        />
                </td>
            </tr>
        </table>
    </div>
     

</div></form>
</asp:Content>

