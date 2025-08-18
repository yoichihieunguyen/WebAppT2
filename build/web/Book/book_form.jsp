<%-- 
    Document   : bookForm
    Created on : 17 thg 8, 2025, 23:28:27
    Author     : macbook
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Book" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Form</title>
</head>
<body>
    <h2>
        <%= request.getAttribute("book") == null ? "Add new Book" : "Edit Book" %>
    </h2>

    <%
        Book book = (Book) request.getAttribute("book");
    %>

    <form action="${pageContext.request.contextPath}/BookServlet" method="post">
        <input type="hidden" name="action" value="<%= book == null ? "insert" : "update" %>">
        <% if (book != null) { %>
            <input type="hidden" name="id" value="<%= book.getId() %>">
        <% } %>

        <p>Title: <input type="text" name="title" value="<%= book != null ? book.getTitle() : "" %>"></p>
        <p>Author: <input type="text" name="author" value="<%= book != null ? book.getAuthor() : "" %>"></p>
        <p>Publisher: <input type="text" name="publisher" value="<%= book != null ? book.getPublisher() : "" %>"></p>
        <p>Price: <input type="number" step="0.01" name="price" value="<%= book != null ? book.getPrice() : "" %>"></p>
        <p>Quantity: <input type="number" name="stockQuantity" value="<%= book != null ? book.getStockQuantity() : "" %>"></p>

        <p>
            <input type="submit" value="Submit">
            <a href="BookServlet?action=list">Back</a>
        </p>
    </form>
</body>
</html>
