<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
  <title>Contact Messages</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-5">
  <h2 class="mb-4 text-center">Contact Form Submissions</h2>

  <div class="table-responsive shadow rounded p-3">
    <table class="table table-bordered table-hover">
      <thead class="table-dark">
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Email</th>
          <th>Subject</th>
          <th>Message</th>
          <th>Submitted At</th>
        </tr>
      </thead>
      <tbody>
        <%
          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolioDB","root","12345678");
              Statement st = con.createStatement();
              ResultSet rs = st.executeQuery("SELECT * FROM contact_messages ORDER BY submitted_at DESC");

              while(rs.next()){
        %>
        <tr>
          <td><%= rs.getInt("id") %></td>
          <td><%= rs.getString("name") %></td>
          <td><%= rs.getString("email") %></td>
          <td><%= rs.getString("subject") %></td>
          <td><%= rs.getString("message") %></td>
          <td><%= rs.getTimestamp("submitted_at") %></td>
        </tr>
        <%
              }
              rs.close();
              st.close();
              con.close();
          } catch(Exception e){
        %>
        <tr>
          <td colspan="6" class="text-center text-danger">Error: <%= e.getMessage() %></td>
        </tr>
        <% } %>
      </tbody>
    </table>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
