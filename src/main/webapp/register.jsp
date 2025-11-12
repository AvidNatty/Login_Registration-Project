<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register</title>
    <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap');
    * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", serif;
    }

        body {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        background: linear-gradient(to right, #e2e2e2, #c9d6ff);
        color: #333;
        }
        .container {
        margin: o 15px;
        }
       .form-box {
        width: 100%;
        max-width: 450px;
        padding: 30px;
        background: #fff;
        border-radius: 10px;
        box-shadow:0 0 10px rgba(0, 0, 0, 0.1);
        display: none;
        }
        .form-box.active {
        display: block;
        }
  h2 {
        font-size: 34px;
        text-align: center;
        margin-bottom: 20px;
        }
        input,
         select {
        width: 100%;
        padding: 12px;
        background: #eee;
        border-radius: 6px;
        border: none;
        outline: none;
        font-size: 16px;
        color: #333;
        margin-bottom: 20px;
        }
        button {
        width: 100%;
        padding: 12px;
        background: #7494ec;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        font-size: 16px;
        color: #fff;
        font-weight: 500;
        margin-bottom: 20px;
        transition: 0.5s;
        }
        button:hover {
        background: #6884d3;
        }
        p {
        font-size: 14.5px;
        text-align: center;
        margin-bottom: 10px;
        }
        p a {
        color: #7494ec;
        text-decoration: none;
        }
        p a:hover {
        text-decoration: underline;
        }
</style>



        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Registration Form</title>
        <link rel="stylesheet" href="style.css">
        </head>
        <body>
                <div class="container">
 <div class="form-box active" id="register-form">

              <form action="RegisterServlet" method="post">
                <h2>Register</h2>
                <input type="text" name="name" placeholder="Name" required>
                <input type="email" name="email" placeholder="Email" required>
                <input type="password" name="password" placeholder="Password" required>
                <select name="role" required>
                <option value="">--Select Role--</option>
                <option value="user">User</option>
                <option value="admin">Admin</option>
                </select>
                <button type="submit" name="register">Register</button>
            <p>Already have an account? <a href="login.jsp">Login</a></p>
                </form>
                </div>
        </div>
<script>
// Toggle between login and register forms with smooth transitions
function toggleForms() {
    const loginForm = document.getElementById('login-form');
    const registerForm = document.getElementById('register-form');

    if (loginForm.classList.contains('active')) {
        loginForm.classList.remove('active');
        registerForm.classList.add('active');
    } else {
        registerForm.classList.remove('active');
        loginForm.classList.add('active');
    }
}
</script>

        </body>
        </html>



