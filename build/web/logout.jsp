<%-- 
    Document   : logout
    Created on : 16 thg 8, 2025, 22:45:57
    Author     : macbook
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    session.invalidate();
    response.sendRedirect("Login/login.jsp");
%>
