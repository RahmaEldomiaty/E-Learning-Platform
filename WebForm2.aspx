<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="website.WebForm2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Student Register</title>
    <link rel="stylesheet" type="text/css" href="<%= ResolveUrl("~/Content/studentreg.css") %>" />

</head>
<body>
    <h1>Student Register</h1>
    <form id="form1" runat="server">
        <div>
        <asp:Label ID="Label1" runat="server" Text="Email address"></asp:Label>
        <asp:TextBox ID="TextBox1" runat="server" CssClass="aspNetTextBox" Placeholder="Enter your email"></asp:TextBox>

        <asp:Label ID="Label2" runat="server" Text="Username"></asp:Label>
        <asp:TextBox ID="TextBox2" runat="server" CssClass="aspNetTextBox" Placeholder="Enter your username"></asp:TextBox>

        <asp:Label ID="Label3" runat="server" Text="Password"></asp:Label>
        <asp:TextBox ID="TextBox3" runat="server" CssClass="aspNetTextBox" TextMode="Password" Placeholder="Enter your password"></asp:TextBox>

        <asp:Button ID="Button1" runat="server" CssClass= "aspNetButton" Text="Register" OnClick="Button1_Click" UseSubmitBehavior="false" />
    </div>
    </form>
    
    <script src="<%= ResolveUrl("~/Scripts/studentreg.js") %>"></script>

</body>
</html>
