<%-- 
    Document   : register
    Created on : 17 thg 8, 2025, 21:05:39
    Author     : macbook
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String msg = (String) request.getAttribute("msg");
    if (msg != null) {
%>
    <p style="color:green;"><%= msg %></p>
<%
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
</head>
<body>
    <h2>Register</h2>

    <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">
        <label for="username">Username:</label><br>
        <input type="text" name="username" required><br><br>

        <label for="password">Password:</label><br>
        <input type="password" name="password" required><br><br>

        <label for="name">Full Name:</label><br>
        <input type="text" name="name" required><br><br>

        <label for="email">Email:</label><br>
        <input type="email" name="email" required><br><br>

        <label for="tel">Telephone:</label><br>
        <input type="text" name="tel" required><br><br>

        <label for="dob">Date of Birth:</label><br>
        <input type="date" name="dob" required><br><br>

        <input type="submit" value="Register">
    </form>

    <br>
    <a href="<%= request.getContextPath() %>/Login/login.jsp">Login</a>
    <br>
    <a href="<%= request.getContextPath() %>/index.html">Back to Home</a>
</body>
</html>

