<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard - Employee Management System</title>
    <style>
        body {
        font-family: Arial;
        margin: 0;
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

        .dashboard {
        display: flex;
        margin-top: 20px;
        }

        .sidebar {
        width: 250px;
        background-color: white;
        padding: 20px;
        border-radius: 5px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .main-content {
        flex-grow: 1;
        margin-left: 20px;
        background-color: white;
        padding: 20px;
        border-radius: 5px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .menu-item {
        padding: 10px;
        margin-bottom: 5px;
        border-radius: 4px;
        }

        .menu-item a {
        text-decoration: none;
        color: #333;
        display: block;
        }

        .active {
        background-color: #3498db;
        }

        .active a {
        color: white;
        }

        .btn {
        display: inline-block;
        padding: 8px 15px;
        background-color: #3498db;
        color: white;
        text-decoration: none;
        border-radius: 4px;
        }

        .info-card {
        background-color: #f9f9f9;
        padding: 15px;
        margin-bottom: 20px;
        border-radius: 5px;
        }

        .welcome-box {
        background-color: #e8f4fb;
        padding: 20px;
        margin-bottom: 20px;
        border-radius: 5px;
        border-left: 4px solid #3498db;
        }

    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Employee Dashboard</h1>
        </div>
    </div>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <div class="menu-item active"><a href="${pageContext.request.contextPath}/employee/dashboard">Dashboard</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/employee/profile">My Profile</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/employee/leaves">Leave Requests</a></div>
                <div style="margin-top: 20px">
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="main-content">
                <div class="welcome-box">
                    <h2>Welcome, ${employee.firstName} ${employee.lastName}!</h2>
                    <p>This is your personal dashboard where you can manage your profile and leave requests.</p>
                </div>

                <h3>Your Information</h3>
                <div class="info-card">
                    <p><strong>Employee ID:</strong> ${employee.id}</p>
                    <p><strong>Email:</strong> ${employee.email}</p>
                    <p><strong>Department:</strong> ${employee.department}</p>
                </div>
            </div>
        </div>
    </div>
</body>