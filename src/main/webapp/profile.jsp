<%@ page import="com.log.Regist.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h2>Profile</h2>
<h2>Welcome, <%= user.getUsername() %></h2>
<p>Email: <%= user.getEmail() %></p>

<nav>
  <a href="welcome.jsp">Back to Welcome</a> |
  <a href="editProfile.jsp">Edit Profile</a> |
  <a href="User?action=logout">Logout</a>
</nav>
