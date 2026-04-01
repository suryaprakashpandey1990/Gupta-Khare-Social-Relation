<%@ Page Language="C#" AutoEventWireup="true" CodeFile="View_Detail.aspx.cs" Inherits="View_Detail" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>&#2358;&#2381;&#2352;&#2368; &#2326;&#2352;&#2375; &#2357;&#2376;&#2358;&#2381;&#8205;&#2351; &#2360;&#2350;&#2366;&#2332; &#2352;&#2368;&#2357;&#2366;  Shri Khare Vaishya Samaj Rewa, MP, INDIA</title>
<script language="javascript" type="text/javascript">

       function CallPrint(strid) 

       {

           var prtContent = document.getElementById(strid);

           var WinPrint =window.open('', '', 'width=750,hieght=800', 'left=0,top=0,width=1,height=1,toolbar=0,scrollbars=0,status=0');

           WinPrint.document.write(prtContent.innerHTML);

           WinPrint.document.close();

           WinPrint.focus();

           WinPrint.print();

           WinPrint.close();

           prtContent.innerHTML = strOldOne;

       }

   </script>

    <style type="text/css">
        .style1
        {
            font-size: large;
            font-weight: bold;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
    <div>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <a href="Default.aspx"><span class="style1">Back</span></a></div>
    <div id="testparchi" >
        <div align="center">
            <table style="border: 1px solid #808080; width: 90%; font-family: arial, Helvetica, sans-serif;
                font-size: 12px; font-weight: bold; text-indent: 2px;">
                <tr>
                    <td align="left" colspan="2" style="color: #FF0000">
                        &nbsp;</td>
                    <td align="left" colspan="2">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    </td>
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
                        &nbsp; &nbsp; &nbsp;<span class="style1"> &#2358;&#2381;&#2352;&#2368; &#2326;&#2352;&#2375;
                            &#2357;&#2376;&#2358;&#2381;&#2351; &#2360;&#2350;&#2366;&#2332; &#2352;&#2368;&#2357;&#2366;
                            (&#2350;.&#2346;&#2381;&#2352;.) </span>
                        <br />
                        &#2325;&#2366;&#2352;&#2381;&#2351;&#2366;&#2354;&#2351;: &#2358;&#2381;&#2352;&#2368;
                        &#2325;&#2359;&#2381;&#2336;&#2361;&#2352;&#2339; &#2358;&#2367;&#2357; &#2350;&#2306;&#2342;&#2367;&#2352;,
                        &#2327;&#2369;&#2338;&#2361;&#2366;&#2312; &#2348;&#2366;&#2332;&#2366;&#2352;,
                        &#2352;&#2368;&#2357;&#2366;(&#2350;. &#2346;&#2381;&#2352;.) &#2410;&#2414;&#2412;&#2406;&#2406;&#2407;
                    </td>
                </tr>
                <tr>
                    <td align="center" colspan="4" style="font-size: 22px; font-weight: normal; border-bottom-style: solid;
                        border-bottom-width: 1px; border-bottom-color: #808080;" valign="top">
                        युवक - युवती की जानकारी
                        <br />
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        आवेदन क्रमांक</td>
                    <td>
                        <asp:Label ID="lbluApplication" runat="server" Font-Bold="True" 
                            Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td height="35">
                        &#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2325;&#2366;
                        &#2344;&#2366;&#2350;
                        
                        &nbsp;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluName" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2332;&#2344;&#2381;&#2350; &#2342;&#2367;&#2344;&#2366;&#2306;&#2325;
                        (DD/MM/YYYY)
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluDob" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2332;&#2344;&#2381;&#2350; &#2360;&#2381;&#2341;&#2366;&#2344;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluDobPlace" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2348;&#2366;&#2344;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluBan" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2314;&#2306;&#2330;&#2366;&#2312;&nbsp;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluHeight" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2325;&#2379;&#2335;&#2367;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluKoti" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2352;&#2306;&#2327;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluColor" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2354;&#2367;&#2306;&#2327;
                    </td>
                    <td>
                        <asp:Label ID="lbluGender" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2357;&#2381;&#2351;&#2357;&#2360;&#2366;&#2351; &#2357; &#2346;&#2340;&#2366;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluBussiAddress" runat="server" Font-Bold="True" 
                            Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &nbsp;&#2358;&#2367;&#2325;&#2381;&#2359;&#2366;
                    </td>
                    <td>
                        <asp:Label ID="lbluEducation" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2346;&#2342;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluPost" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2351;&#2342;&#2367;
                        &#2360;&#2352;&#2381;&#2357;&#2367;&#2360; &#2350;&#2375;&#2306; &#2361;&#2376;&#2306;
                        &#2340;&#2379; &#2325;&#2367;&#2360; &#2325;&#2350;&#2381;&#2346;&#2344;&#2368;
                        &#2350;&#2375;&#2306;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluServiceCompany" runat="server" Font-Bold="True" 
                            Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2349;&#2366;&#2312;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluBrother" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340;/ &#2309;&#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340;
                    </td>
                    <td>
                        <asp:Label ID="lbluMstatus" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2348;&#2361;&#2344;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluSister" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340;/ &#2309;&#2357;&#2367;&#2357;&#2366;&#2361;&#2367;&#2340;
                    </td>
                    <td>
                        <asp:Label ID="lbluMarriStatus" runat="server" Font-Bold="True" 
                            Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2346;&#2367;&#2340;&#2366; &#2325;&#2366; &#2344;&#2366;&#2350; (&#2358;&#2381;&#2352;&#2368;)
                    </td>
                    <td>
                        <asp:Label ID="lbluFatherName" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2346;&#2367;&#2340;&#2366; &#2357;&#2381;&#2351;&#2357;&#2360;&#2366;&#2351;
                    </td>
                    <td>
                        <asp:Label ID="lbluFatherBussiness" runat="server" Font-Bold="True" 
                            Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2350;&#2366;&#2340;&#2366; &#2325;&#2366; &#2344;&#2366;&#2350;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluMother" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2344;&#2367;&#2357;&#2366;&#2360; &#2325;&#2366; &#2346;&#2340;&#2366;
                    </td>
                    <td>
                        <asp:Label ID="lbluResidenceAddress" runat="server" Font-Bold="True" 
                            Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2340;&#2361;&#2360;&#2368;&#2354;
                    </td>
                    <td>
                        <asp:Label ID="lbluTehsil" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2332;&#2367;&#2354;&#2366;
                    </td>
                    <td>
                        <asp:Label ID="lbluDistrict" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2310;&#2343;&#2366;&#2352; &#2344;&#2306;&#2348;&#2352;
                    </td>
                    <td>
                        &nbsp;
                        <asp:Label ID="lbluAadhar" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                    <td>
                        &#2350;&#2379;&#2348;&#2366;&#2311;&#2354; &#2344;&#2306;&#2348;&#2352;
                    </td>
                    <td>
                        <asp:Label ID="lbluMobile" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td height="35">
                        &#2347;&#2379;&#2335;&#2379;
                    </td>
                    <td rowspan="2" align="left">
                        <center style="width: 155px;">
                            <asp:Image ID="Image1" runat="server" Height="175px" Width="155px" ImageUrl="~/DefaultImages/NotFound.jpg" /><br />
                        </center>
                    </td>
                    <td>
                        &#2361;&#2360;&#2381;&#2340;&#2366;&#2325;&#2381;&#2359;&#2352;
                    </td>
                    <td rowspan="2" align="left">
                        <center style="width: 100px">
                            <asp:Image ID="Image2" runat="server" Height="80px" Width="130px" ImageUrl="~/DefaultImages/sig.jpg" /><br />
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
                        &nbsp;
                    </td>
                    <td height="35">
                        &nbsp;
                    </td>
                    <td style="font-family: arial, Helvetica, sans-serif; font-size: 18px; font-weight: bold">
                        &#2309;&#2349;&#2367;&#2349;&#2366;&#2357;&#2325; &#2328;&#2379;&#2359;&#2339;&#2366;
                        &#2346;&#2366;&#2340;&#2381;&#2352;
                    </td>
                    <td align="left">
                        &nbsp;
                    </td>
                </tr>
                <tr>
                    <td height="35" align="justify" colspan="4">
                        मै
                        <asp:Label ID="lbluName2" runat="server" Font-Bold="True" Font-Size="14px"></asp:Label>
&nbsp;&#2351;&#2369;&#2357;&#2325;/&#2351;&#2369;&#2357;&#2340;&#2368; &#2360;&#2375;
                        &#2360;&#2306;&#2348;&#2306;&#2343;&#2367;&#2340; &#2360;&#2306;&#2346;&#2370;&#2352;&#2381;&#2339;
                        &#2313;&#2346;&#2352;&#2379;&#2325;&#2381;&#2340; &#2332;&#2366;&#2344;&#2325;&#2366;&#2352;&#2368;
                        &#2361;&#2350;&#2366;&#2352;&#2375; &#2344;&#2367;&#2332;&#2368; &#2332;&#2381;&#2334;&#2366;&#2344;
                        &#2350;&#2375;&#2306; &#2360;&#2361;&#2368;&nbsp; &#2357; &#2360;&#2340;&#2381;&#2351;
                        &#2361;&#2376; &#2340;&#2341;&#2366; &#2346;&#2370;&#2352;&#2381;&#2339; &#2312;&#2350;&#2366;&#2344;&#2342;&#2366;&#2352;&#2368;
                        &#2360;&#2375; &#2346;&#2352;&#2367;&#2330;&#2351; &#2347;&#2366;&#2352;&#2381;&#2350;
                        &#2349;&#2352;&#2366; &#2327;&#2351;&#2366; &#2361;&#2376; &#2351;&#2342;&#2367;
                        &#2325;&#2379;&#2312; &#2340;&#2381;&#2352;&#2369;&#2335;&#2367; &#2346;&#2366;&#2312;
                        &#2332;&#2366;&#2340;&#2368; &#2361;&#2376; &#2340;&#2379; &#2313;&#2360;&#2325;&#2375;
                        &#2354;&#2367;&#2319; &#2361;&#2350; &#2360;&#2381;&#2357;&#2351;&#2306;&nbsp; &#2332;&#2367;&#2350;&#2381;&#2350;&#2375;&#2342;&#2366;&#2352;
                        &#2361;&#2379;&#2327;&#2375; |
                    </td>
                </tr>
                <tr>
                    <td height="35" colspan="3">
                        &nbsp; &nbsp; &nbsp;
                     
                    </td>
                    <td align="center">
                        <input id="Button1" 

                
                            style="font-family: Arial; font-size: 14px; font-weight: bold; width: 150px; height: 35px;" type="button"      
 
 
 
 
 
 

                value="Print" onclick="CallPrint('testparchi')"  />
                    </td>
                </tr>
            </table>
        </div>
    </div>
    </form>
</body>
</html>
