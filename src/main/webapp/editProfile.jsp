<%@ page import="com.log.Regist.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<form action="UpdateProfile" method="post">
    <label>Username:</label>
    <input type="text" name="username" value="<%= user.getUsername() %>" required><br>
    <label>Email:</label>
    <input type="email" name="email" value="<%= user.getEmail() %>" required><br>
    <input type="submit" value="Update Profile">
</form>
