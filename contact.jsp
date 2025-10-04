<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Initialize variables
    String msg = "";
    String alertClass = "";

    // Check if form is submitted
    if(request.getMethod().equalsIgnoreCase("POST")){
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        if(name != null && email != null && subject != null && message != null
           && !name.isEmpty() && !email.isEmpty() && !subject.isEmpty() && !message.isEmpty()){
            try {
                // Connect to MySQL
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portfolioDB","root","12345678");
                String sql = "INSERT INTO contact_messages (name,email,subject,message) VALUES (?,?,?,?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, subject);
                ps.setString(4, message);
                ps.executeUpdate();
                ps.close();
                con.close();

                msg = "Your message has been sent successfully!";
                alertClass = "alert-success";
            } catch(Exception e){
                msg = "Error sending message: " + e.getMessage();
                alertClass = "alert-danger";
            }
        } else {
            msg = "All fields are required!";
            alertClass = "alert-warning";
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Me</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-7">
            <!-- Contact Form -->
            <form action="contact.jsp" method="post" class="php-email-form p-4 shadow rounded" data-aos="fade-up" data-aos-delay="200">
                <h3 class="mb-4">Contact Me</h3>

                <div class="row gy-3">
                    <div class="col-md-6">
                        <label for="name-field" class="form-label">Your Name</label>
                        <input type="text" name="name" id="name-field" class="form-control" required>
                    </div>

                    <div class="col-md-6">
                        <label for="email-field" class="form-label">Your Email</label>
                        <input type="email" class="form-control" name="email" id="email-field" required>
                    </div>

                    <div class="col-md-12">
                        <label for="subject-field" class="form-label">Subject</label>
                        <input type="text" class="form-control" name="subject" id="subject-field" required>
                    </div>

                    <div class="col-md-12">
                        <label for="message-field" class="form-label">Message</label>
                        <textarea class="form-control" name="message" rows="6" id="message-field" required></textarea>
                    </div>

                    <div class="col-md-12 text-center mt-3">
                        <% if(!msg.isEmpty()){ %>
                            <div class="alert <%= alertClass %> alert-dismissible fade show mt-2" role="alert">
                                <%= msg %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        <% } %>
                        <button type="submit" class="btn btn-primary mt-3">Send Message</button>
                    </div>
                </div>
            </form>
            <!-- End Contact Form -->
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
