<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="course_page.aspx.cs" Inherits="website.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    
    <link
  rel="stylesheet"
  href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
/>

<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>Devio - Courses</title>
<link rel="stylesheet" href="~/Content/styles.css" />

</head>
  <body>
      <div id="navbar"></div>
    <div class="ground"></div>

    <div class="container course-content">
      <div class="course-left">
        <div class="button-group">
          <button id="btn1" class="tab-btn active-btn">Overview</button>
          <button id="btn2" class="tab-btn">Curriculum</button>
          <button id="btn3" class="tab-btn">Instructor</button>
          <button id="btn4" class="tab-btn">Reviews</button>
        </div>

        <div class="rating-box">
          <h3>
            <i class="fa-solid fa-user"></i>
            <span id="reviewer">Rahma Mohamed</span>
          </h3>
          <p id="review-content">
            I learned the basics of machine learning quickly. The examples were
            very practical, and the hands-on exercises really helped me
            understand how to apply algorithms in real-world scenarios. The
            course pace was perfect for beginners.
          </p>
        </div>
      </div>

      <div class="course-right">
        <h2>
          <span class="course-name">Applied Machine Learning</span>
        </h2>
        <button class="buy-btn">Paid</button>
        <h3>This Course Includes</h3>
        <ul id="course-include">
          <li>Basic ML concepts</li>
          <li>Data preparation</li>
          <li>Key ML algorithms</li>
        </ul>
      </div>
    </div>
    <div class="course-overview">
      <div class="course-text">
        <h2>Machine Learning Course</h2>
        <p>
          This Machine Learning course introduces students to the fundamentals
          of ML, including supervised and unsupervised learning techniques. You
          will learn to prepare data, build predictive models, and evaluate
          their performance. Practical projects will help you apply these skills
          in real-world scenarios, giving you hands-on experience and confidence
          in machine learning concepts
        </p>
        <ul id="course-desc">
          <li>Understand basic ML concepts and algorithms</li>
          <li>Learn data preparation and cleaning</li>
          <li>Build and evaluate predictive models</li>
          <li>Work on real-life hands-on projects</li>
        </ul>
        <a href="course_content.html" class="enroll-btn">Enroll Now</a>
      </div>
      <div class="course-image">
        <img src="https://plus.unsplash.com/premium_photo-1677094310956-7f88ae5f5c6b?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NzN8fG1sfGVufDB8fDB8fHww" alt="Machine Learning" />
      </div>
    </div>
    <div class="feedback-form-container">
      <h2>Share Your Feedback</h2>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label1" runat="server" Text="name">Enter your name</asp:Label><br />
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox><br />
            <asp:Label ID="Label2" runat="server" Text="note">write here</asp:Label><br />
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox><br />
            <asp:Button ID="Button1" runat="server" Text="send" OnClick="Button1_Click" /><br />
         
        </div><br />
        <!-- Feedback Display Section -->
<asp:Repeater ID="RepeaterFeedback" runat="server" OnItemCommand="RepeaterFeedback_ItemCommand">
    <ItemTemplate>
        <div class="feedback-card">
            <h4><%# Eval("name") %></h4>
            <p><%# Eval("text") %></p>
        </div>
    </ItemTemplate>
</asp:Repeater>

<asp:Button 
    ID="BtnLoadFeedback" 
    runat="server" 
    Text="Load Feedback"
    OnClick="BtnLoadFeedback_Click" />



    </form>
        </div>
<script src="<%= ResolveUrl("~/Scripts/script.js") %>"></script>
<div id="footer"></div>

<script>
 fetch('nav.html')
.then(response => response.text())
.then(data => {
  document.getElementById('navbar').innerHTML = data;
});
</script>

<script>
 fetch('footer.html')
.then(response => response.text())
.then(data => {
  document.getElementById('footer').innerHTML = data;
});
</script>

</body>
</html>
