<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true"
    CodeFile="frmAchievement.aspx.cs" Inherits="Y_Admin_frmAchievement" Title="DE PAUL SCHOOL, MAIDANI, REWA (M.P.)" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <table width="100%">
        <tr>
            <td bgcolor="Black" style="color: #FFFFFF; font-weight: bold" height="30" 
                align="left">
       Achievement
            </td>
        </tr>
    </table>
    <div align="center">
        <table cellpadding="0" cellspacing="0" style="width: 450px; text-indent: 5px; font-size: 12px;
            font-weight: bold;" >
            <tr>
                <td align="left">
                    &nbsp;</td>
            </tr>
            <tr style="height: 30px">
                <td align="left" width="150">
                    Achievement Year</td>
            </tr>
            <tr style="height: 30px">
                <td align="left" >
                    <asp:TextBox ID="txtYear" runat="server" Height="25px" Width="150px" ></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ErrorMessage="* Year field mandatory to fill !" 
                        ControlToValidate="txtYear" Display="Dynamic" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr style="height: 30px">
                <td align="left">
                    Achievement Caption
                </td>
            </tr>
            <tr style="height: 30px">
                <td align="left">
                    <asp:TextBox ID="txtachieveCaption" runat="server" CssClass="Textbox" 
                        Height="25px" Width="217px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ControlToValidate="txtachieveCaption" Display="Dynamic" 
                        ErrorMessage="* Caption requires to fill!" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr style="height: 30px">
                <td align="left">
                    Achievement Photo
                </td>
            </tr>
            <tr style="height: 30px">
                <td align="left">
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                </td>
            </tr>
            <tr style="height: 20px">
                <td align="left">
                    <asp:Label ID="lblmes" runat="server" Font-Bold="True" Font-Size="12px" ForeColor="#CC0000"></asp:Label>
                </td>
            </tr>
            <tr style="height: 40px">
                <td align="left">
                    <asp:Button ID="btnsubmit" runat="server" Text="Submit" Width="128px" OnClick="btnsubmit_Click"
                        Height="38px" />
                    <asp:Label ID="Label6" runat="server" Font-Bold="True" ForeColor="#003300"></asp:Label>
                </td>
            </tr>
            <tr>
                <td align="center">
                    &nbsp;</td>
            </tr>
            </table>
    </div>
    <br />
    <div align="center">
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="2"
            DataKeyNames="Achievement_ID" DataSourceID="SqlDataSource1" ForeColor="Black"
            Width="80%" BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px">
            <FooterStyle BackColor="Tan" />
            <RowStyle HorizontalAlign="Center" />
            <Columns>
                <asp:BoundField DataField="Achievement_ID" HeaderText="Achievement_ID" ReadOnly="True"
                    SortExpression="Achievement_ID" Visible="false" />
                <asp:TemplateField HeaderText="S.No.">
                    <ItemTemplate>
                        <%#Container.DataItemIndex+1 %>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="Achievement_Year" HeaderText="Achievement Year" SortExpression="Achievement_Year" />
                <asp:BoundField DataField="Achievement_Caption" HeaderText="Achievement Caption"
                    SortExpression="Achievement_Caption" />
                <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" Visible="false" />
                
                 <asp:TemplateField HeaderText="Achievement Photo">
                <ItemTemplate>
                    <asp:Image Width="130px" Height="100px" ID="Image1" ImageUrl='<%#"Showimage_Achievemnt.ashx?id="+Eval("Achievement_ID")%>' runat="server"  />
                </ItemTemplate>
                </asp:TemplateField>
                
                <asp:CommandField ButtonType="Button" HeaderText="Delete" 
                    ShowDeleteButton="True" />
                
            </Columns>
            <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
            <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
            <HeaderStyle BackColor="Tan" Font-Bold="True" HorizontalAlign="Center" />
            <AlternatingRowStyle BackColor="PaleGoldenrod" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:YDBConnectionString %>"
            DeleteCommand="DELETE FROM [AchievementMaster] WHERE [Achievement_ID] = @Achievement_ID"
            SelectCommand="SELECT [Achievement_ID], [Achievement_Year], [Achievement_Caption], [Photo], [Type] FROM [AchievementMaster]"
            InsertCommand="INSERT INTO [AchievementMaster] ([Achievement_ID], [Achievement_Year], [Achievement_Caption], [Photo], [Type]) VALUES (@Achievement_ID, @Achievement_Year, @Achievement_Caption, @Photo, @Type)"
            UpdateCommand="UPDATE [AchievementMaster] SET [Achievement_Year] = @Achievement_Year, [Achievement_Caption] = @Achievement_Caption, [Photo] = @Photo, [Type] = @Type WHERE [Achievement_ID] = @Achievement_ID"
            ProviderName="<%$ ConnectionStrings:YDBConnectionString.ProviderName %>">
            <DeleteParameters>
                <asp:Parameter Name="Achievement_ID" Type="Int32" />
            </DeleteParameters>
            <UpdateParameters>
                <asp:Parameter Name="Achievement_Year" Type="String" />
                <asp:Parameter Name="Achievement_Caption" Type="String" />
                <asp:Parameter Name="Photo" Type="Object" />
                <asp:Parameter Name="Type" Type="String" />
                <asp:Parameter Name="Achievement_ID" Type="Int32" />
            </UpdateParameters>
            <InsertParameters>
                <asp:Parameter Name="Achievement_ID" Type="Int32" />
                <asp:Parameter Name="Achievement_Year" Type="String" />
                <asp:Parameter Name="Achievement_Caption" Type="String" />
                <asp:Parameter Name="Photo" Type="Object" />
                <asp:Parameter Name="Type" Type="String" />
            </InsertParameters>
        </asp:SqlDataSource>
    </div>
    <br />
</asp:Content>
