<%@ Page Language="C#" MasterPageFile="~/S_Admin/MasterPage.master" AutoEventWireup="true" CodeFile="Defaulthome.aspx.cs" Inherits="Y_Admin_Defaulthome" Title="श्री खरे वैश्‍य समाज रीवा  Shri Khare Vaishya Samaj Rewa, MP, INDIA" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="row">
                    <div class="col-md-12">
                     <h2>Admin Dashboard</h2>   
                        <h5>Welcome 
                            <asp:Label ID="Label1" runat="server" Text=" "></asp:Label> , Love to see you back. </h5>
                    </div>
                </div> 
               <hr />
                <div class="row">
                <div class="col-md-3 col-sm-6 col-xs-6">           
			<div class="panel panel-back noti-box">
                <span class="icon-box bg-color-red set-icon">
                    <i class="fa fa-envelope-o"></i>
                </span>
                <div class="text-box" >
                    <%--<p class="main-text">120 New</p>
                    <p class="text-muted">Messages</p>--%>
                </div>
             </div>
		     </div>
                    <div class="col-md-3 col-sm-6 col-xs-6">           
			<div class="panel panel-back noti-box">
                <span class="icon-box bg-color-green set-icon">
                    <i class="fa fa-bars"></i>
                </span>
                <div class="text-box" >
                    <%--<p class="main-text">30 Tasks</p>
                    <p class="text-muted">Remaining</p>--%>
                </div>
             </div>
		     </div>
                    <div class="col-md-3 col-sm-6 col-xs-6">           
			<div class="panel panel-back noti-box">
                <span class="icon-box bg-color-blue set-icon">
                    <i class="fa fa-bell-o"></i>
                </span>
                <div class="text-box">
                    <%--<p class="main-text">240 New</p>
                    <p class="text-muted">Notifications</p>--%>
                </div>
             </div>
		     </div>
                    <div class="col-md-3 col-sm-6 col-xs-6">           
			<div class="panel panel-back noti-box">
                <span class="icon-box bg-color-brown set-icon">
                    <i class="fa fa-rocket"></i>
                </span>
                <div class="text-box" >
                    <%--<p class="main-text">3 Orders</p>
                    <p class="text-muted">Pending</p--%>>
                </div>
             </div>
		     </div>
			</div>
			<hr />

</asp:Content>

