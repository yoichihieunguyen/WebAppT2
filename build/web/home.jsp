<%-- 
    Document   : home.jsp
    Created on : 16 thg 8, 2025, 11:32:44
    Author     : macbook
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String username = (String) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
</head>
<body>
    <h2>Welcome, <%= username %>!</h2>
    <a href="logout.jsp">Logout</a>
</body>
</html>

