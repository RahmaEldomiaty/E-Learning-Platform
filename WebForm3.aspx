<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm3.aspx.cs" Inherits="website.WebForm3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Instructor Register</title>
    <link rel="stylesheet" type="text/css" href="<%= ResolveUrl("~/Content/studentreg.css") %>" />
</head>
<body>
    <h1>Instructor Register</h1>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label1" runat="server" Text="Email address"></asp:Label>
<asp:TextBox ID="TextBox1" runat="server" CssClass="aspNetTextBox" Placeholder="Enter your email"></asp:TextBox>

<asp:Label ID="Label2" runat="server" Text="Username"></asp:Label>
<asp:TextBox ID="TextBox2" runat="server" CssClass="aspNetTextBox" Placeholder="Enter your username"></asp:TextBox>

<asp:Label ID="Label3" runat="server" Text="Password"></asp:Label>
<asp:TextBox ID="TextBox3" runat="server" CssClass="aspNetTextBox" TextMode="Password" Placeholder="Enter your password"></asp:TextBox>

            <asp:Label ID="Label4" runat="server" Text="Specification"></asp:Label>
            <asp:TextBox ID="TextBox4" runat="server" CssClass="aspNetTextBox"></asp:TextBox>

            <asp:Label ID="Label5" runat="server" Text="Description"></asp:Label>
            <asp:TextBox ID="TextBox5" runat="server" CssClass="aspNetTextBox"></asp:TextBox>

            <asp:Label ID="Label6" runat="server" Text="LinkedIn"></asp:Label>
            <asp:TextBox ID="TextBox6" runat="server" CssClass="aspNetTextBox"></asp:TextBox>

<asp:Button ID="Button1" runat="server" CssClass= "aspNetButton" Text="Register" OnClick="Button1_Click" UseSubmitBehavior="false" />
        </div>
    </form>
</body>
</html>
