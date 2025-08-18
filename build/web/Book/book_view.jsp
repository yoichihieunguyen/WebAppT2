<%-- 
    Document   : bookView
    Created on : 17 thg 8, 2025, 23:27:59
    Author     : macbook
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Book" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book's Detail</title>
</head>
<body>
    <h2>Book's Detail</h2>

    <%
        Book book = (Book) request.getAttribute("book");
        if (book != null) {
    %>
        <p><b>ID:</b> <%= book.getId() %></p>
        <p><b>Title:</b> <%= book.getTitle() %></p>
        <p><b>Author:</b> <%= book.getAuthor() %></p>
        <p><b>Publisher:</b> <%= book.getPublisher() %></p>
        <p><b>Price:</b> <%= book.getPrice() %></p>
        <p><b>Quantity:</b> <%= book.getStockQuantity() %></p>
    <% } %>

    <p>
        <a href="BookServlet?action=edit&id=<%= book.getId() %>">Fix</a> |
        <a href="BookServlet?action=list">Back</a>
    </p>
</body>
</html>
