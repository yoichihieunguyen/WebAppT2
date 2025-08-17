<%-- 
    Document   : login
    Created on : 16 thg 8, 2025, 10:37:46
    Author     : macbook
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <link rel="stylesheet" href="login.css"/>
    </head>
    <body>
         <div class="login-container">
     <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
        <h2 className="login-title">
          <strong>Welcome</strong>
        </h2>
        <label>Username</label>
        <input
          class="login-input"
          type="text"
          placeholder="username"
          name="username"
          required
        />
        <label>Password</label>
        <input
          class="login-input"
          type="password"
          placeholder="password"
          name="password"
          required
        />
        <button class="login-btn" type="submit">
          Login
        </button>
     </form>
        
        <a href="<%= request.getContextPath() %>/index.html">Back</a>
        </div>
    </body>
</html>
