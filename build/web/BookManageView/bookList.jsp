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
    <title>Danh sách sách</title>
</head>
<body>
    <h2>Danh sách sách</h2>

    <form action="${pageContext.request.contextPath}/BookServlet" method="get">
        <input type="hidden" name="action" value="search">
        <input type="text" name="keyword" placeholder="Nhập tên sách...">
        <input type="submit" value="Tìm kiếm">
    </form>

    <p><a href="${pageContext.request.contextPath}/BookServlet?action=new">Thêm sách mới</a></p>
    <p><a href="<%=request.getContextPath()%>/index.html">Về trang chủ</a></p>

    <table border="1" cellpadding="5" cellspacing="0">
        <tr>
            <th>ID</th><th>Tiêu đề</th><th>Tác giả</th><th>NXB</th><th>Giá</th><th>Số lượng</th><th>Hành động</th>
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
                <a href="BookServlet?action=view&id=<%= b.getId() %>">Xem</a> | 
                <a href="BookServlet?action=edit&id=<%= b.getId() %>">Sửa</a> | 
                <a href="BookServlet?action=delete&id=<%= b.getId() %>" onclick="return confirm('Xóa sách này?');">Xóa</a>
            </td>
        </tr>
        <% }} %>
    </table>
</body>
</html>
