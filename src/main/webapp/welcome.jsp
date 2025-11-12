<%@ page import="com.log.Regist.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome - Avidnatty Global</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #c8e0ff, #f0f4ff);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            background-color: #ffffffb8;
            backdrop-filter: blur(8px);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .welcome-box {
            background: #fff;
            margin: auto;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            text-align: center;
            max-width: 500px;
        }
        .logout-btn {
            background-color: #5c7cfa;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            color: white;
            font-weight: bold;
        }
        .logout-btn:hover {
            background-color: #4b68e2;
        }
        footer {
            text-align: center;
            padding: 15px;
            margin-top: auto;
            font-size: 0.9rem;
            color: #666;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">Avidnatty Global</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target=".navbar-collapse">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="#">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Profile</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Settings</a></li>
                <li class="nav-item"><a class="btn btn-outline-danger ms-2" href="LogoutServlet">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<<div class="welcome-box mt-5">
     <h2>Welcome</h2>
     <h3 class="fw-bold text-primary"><%= user.getUsername() %></h3>
     <p class="mt-3">You are logged into <strong>Avidnatty Global Website!</strong></p>

     <nav>
       <a href="User?action=profile" class="btn btn-outline-primary me-2">My Profile</a>
       <a href="editProfile.jsp" class="btn btn-outline-secondary me-2">Edit Profile</a>
       <a href="User?action=logout" class="btn btn-danger">Logout</a>
     </nav>
</div>


<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <!-- Notes Section -->
            <div class="card p-3 mb-3">
                <h5 class="card-title text-primary">Notes:</h5>
                <ul class="card-text">
                    <li>You can access your profile and settings from the navbar above.</li>
                    <li>Remember to log out after finishing your session to keep your account secure.</li>
                    <li>If you encounter any issues, contact our support team.</li>
                    <li>Check the latest updates and announcements regularly to stay informed.</li>
                </ul>
            </div>

            <!-- Optional: Quick Tips -->
            <div class="alert alert-info" role="alert">
                Tip: You can customize your profile and preferences from the "Profile" and "Settings" links above.
            </div>

        </div>
    </div>
</div>


<footer>
© <%= java.time.Year.now() %> Avidnatty Global. All rights reserved.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
