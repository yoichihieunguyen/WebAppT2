<%-- 
    Document   : bookList
    Created on : 17 thg 8, 2025, 23:27:09
    Author     : macbook
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Book" %>
<!DOCTYPE html>
<html>
<head>
    <title>List of books</title>
</head>
<body>
    <h2>List of books</h2>

    <form action="${pageContext.request.contextPath}/BookServlet" method="get">
        <input type="hidden" name="action" value="search">
        <input type="text" name="keyword" placeholder="Enter name...">
        <input type="submit" value="Search">
    </form>

    <p><a href="${pageContext.request.contextPath}/BookServlet?action=new">Add new book</a></p>
    <p><a href="<%=request.getContextPath()%>/index.html">Back</a></p>

    <table border="1" cellpadding="5" cellspacing="0">
        <tr>
            <th>ID</th><th>Title</th><th>Author</th><th>Publisher</th><th>Price</th><th>Qunatity</th><th>Action</th>
        </tr>
        <%
            List<Book> list = (List<Book>) request.getAttribute("listBooks");
            if (list != null) {
                for (Book b : list) {
        %>
        <tr>
            <td><%= b.getId() %></td>
            <td><%= b.getTitle() %></td>
            <td><%= b.getAuthor() %></td>
            <td><%= b.getPublisher() %></td>
            <td><%= b.getPrice() %></td>
            <td><%= b.getStockQuantity() %></td>
            <td>
                <a href="BookServlet?action=view&id=<%= b.getId() %>">Enter</a> | 
                <a href="BookServlet?action=edit&id=<%= b.getId() %>">Fix</a> | 
                <a href="BookServlet?action=delete&id=<%= b.getId() %>" onclick="return confirm('Delete?');">Delete</a>
            </td>
        </tr>
        <% }} %>
    </table>
</body>
</html>
