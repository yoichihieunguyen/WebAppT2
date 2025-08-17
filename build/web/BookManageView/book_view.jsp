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
    <title>Chi tiết sách</title>
</head>
<body>
    <h2>Chi tiết sách</h2>

    <%
        Book book = (Book) request.getAttribute("book");
        if (book != null) {
    %>
        <p><b>ID:</b> <%= book.getId() %></p>
        <p><b>Tiêu đề:</b> <%= book.getTitle() %></p>
        <p><b>Tác giả:</b> <%= book.getAuthor() %></p>
        <p><b>NXB:</b> <%= book.getPublisher() %></p>
        <p><b>Giá:</b> <%= book.getPrice() %></p>
        <p><b>Số lượng:</b> <%= book.getStockQuantity() %></p>
    <% } %>

    <p>
        <a href="BookServlet?action=edit&id=<%= book.getId() %>">Sửa</a> |
        <a href="BookServlet?action=list">Quay lại danh sách</a>
    </p>
</body>
</html>
