<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management System</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .container {
            width: 80%;
            margin: 0 auto;
            padding: 20px;
        }
        .header {
            background-color: #3498db;
            color: white;
            padding: 20px 0;
            text-align: center;
        }
        .content {
            background-color: white;
            padding: 30px;
            margin-top: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .btn-container {
            display: flex;
            justify-content: center;
            margin-top: 30px;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 0 10px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        .btn:hover {
            background-color: #2980b9;
        }
        .footer {
            margin-top: 30px;
            text-align: center;
            color: #777;
            font-size: 0.9em;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Welcome to Employee Management System</h1>
        </div>
    </div>

    <div class="container">
        <div class="content">
            <h2>Streamline Your Workplace Management</h2>
            <p>My Employee Management System helps organizations efficiently manage their workforce,
            handle leave requests, track performance, and more. Login to access your portal or sign up as an administrator.</p>

            <div class="btn-container">
                <a href="${pageContext.request.contextPath}/login" class="btn">Login</a>
                <a href="${pageContext.request.contextPath}/admin/signup" class="btn">Signup</a>
            </div>
        </div>

        <div class="footer">
            <p>&copy; 2025 Employee Management System. All rights reserved.</p>
        </div>
    </div>
</body>
</html>