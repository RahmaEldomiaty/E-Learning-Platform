<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="pment.aspx.cs" Inherits="website.pment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Devio – Subscription Checkout</title>
    <link rel="stylesheet" href="Content/pment.css" />
</head>

<body>

<form id="form1" runat="server">

    <div id="navbar"></div>

    <div class="container">

        <!-- LEFT SIDE (Payment Form) -->
        <div class="payment-box">
            <h2>Complete Your Subscription</h2>
            <p>By subscribing, you get unlimited access to all courses for 12 months.</p>

            <img src="https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png"
                 class="visa-logo" alt="VISA" />

            <div class="input-group">
                <asp:Label ID="lblName" runat="server" Text="Name on Card" />
                <asp:TextBox ID="txtName" runat="server"
                    CssClass="input"
                    Placeholder="Enter Name on Card" />
            </div>

            <div class="input-group">
                <asp:Label ID="lblCardNumber" runat="server" Text="Card Number" />
                <asp:TextBox ID="txtCardNumber" runat="server"
                    CssClass="input"
                    Placeholder="Enter Card Number" />
            </div>

            <div class="row">
                <div class="input-group" style="width: 50%;">
                    <asp:Label ID="lblExpDate" runat="server" Text="Expiration Date (MM/YY)" />
                    <asp:TextBox ID="txtExpDate" runat="server"
                        CssClass="input"
                        Placeholder="MM/YY" />
                    
                </div>

                <div class="input-group" style="width: 50%;">
                    <asp:Label ID="lblCVC" runat="server" Text="CVC" />
                    <asp:TextBox ID="txtCVC" runat="server"
                        CssClass="input"
                        Placeholder="Enter CVC" />
                </div>
            </div>

            <div class="checkbox">
                <asp:CheckBox ID="chkSaveInfo" runat="server" />
                <span>Save my information for faster checkout</span>
            </div>

            <asp:Button ID="Button1" runat="server"
    CssClass="confirm-btn"
    Text="Confirm Payment"
    OnClick="Button1_Click" />
        </div>

        <!-- RIGHT SIDE (Summary Box) -->
        <div class="summary-box">
            <img src="images/payment.jpg" alt="Courses" />

            <div class="summary-title">Unlimited Access to All Courses</div>
            <div class="summary-sub">One-Year Subscription</div>

            <table class="summary-table">
                <tr>
                    <td>Full Access for 12 Months</td>
                    <td>1500 EGP</td>
                </tr>
                <tr>
                    <td>TAX</td>
                    <td>5 EGP</td>
                </tr>
                <tr>
                    <td>Discount</td>
                    <td>0%</td>
                </tr>
                <tr>
                    <td class="total">Total</td>
                    <td class="total">1505 EGP</td>
                </tr>
            </table>
        </div>

    </div>

</form>

<script src="pment.js"></script>

<script>
    fetch('nav.html')
        .then(response => response.text())
        .then(data => {
            document.getElementById('navbar').innerHTML = data;
        });
</script>

</body>
</html>
