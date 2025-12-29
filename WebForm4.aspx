<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm4.aspx.cs" Inherits="website.WebForm4" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Page</title>
    <link rel="stylesheet" type="text/css" href="<%= ResolveUrl("~/Content/studentreg.css") %>" />
</head>
<body>
    <h1>Login</h1>
<form id="form1" runat="server">
    <div>
    <asp:Label ID="Label1" runat="server" Text="Username"></asp:Label>
    <asp:TextBox ID="TextBox1" runat="server" CssClass="aspNetTextBox" ></asp:TextBox>

    <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label>
    <asp:TextBox ID="TextBox2" runat="server" CssClass="aspNetTextBox" TextMode="Password"></asp:TextBox>

    <asp:Button ID="Button1" runat="server" CssClass= "aspNetButton" Text="Login" OnClick="Button1_Click" UseSubmitBehavior="false" />
</div>
</form>
    
</body>
</html>
