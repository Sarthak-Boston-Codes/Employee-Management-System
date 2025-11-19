<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Employee Management System</title>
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
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .menu-item:hover {
            background-color: #f0f0f0;
        }
        .menu-item a {
            text-decoration: none;
            color: #333;
            display: block;
        }
        .active {
            background-color: #3498db;
            color: white;
        }
        .active a {
            color: white;
        }
        .user-info {
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }
        .logout {
            margin-top: 20px;
            text-align: center;
        }
        .btn {
            display: inline-block;
            padding: 8px 15px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            transition: background-color 0.3s;
        }
        .btn:hover {
            background-color: #2980b9;
        }
        .stats-container {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
        }
        .stat-card {
            background-color: #f8f9fa;
            border-radius: 5px;
            padding: 20px;
            width: 30%;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-card h3 {
            margin-top: 0;
            color: #3498db;
        }
        .stat-card p {
            font-size: 24px;
            font-weight: bold;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Admin Dashboard</h1>
        </div>
    </div>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <div class="user-info">
                    <h3>Admin Panel</h3>
                    <p>Welcome, ${email}</p>
                </div>

                <div class="menu-item active"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/employees">Employee Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/departments">Department Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/leaves">Leave Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/reports">Reports</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/settings">Settings</a></div>

                <div class="logout">
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="main-content">
                <h2>Dashboard Overview</h2>

                <div class="stats-container">
                    <div class="stat-card">
                        <h3>Total Employees</h3>
                        <p>${totalEmployees}</p>
                    </div>
                    <div class="stat-card">
                        <h3>Departments</h3>
                        <p>${totalDepartments}</p>
                    </div>
                    <div class="stat-card">
                        <h3>Pending Leaves</h3>
                        <p>${pendingLeaves}</p>
                    </div>
                </div>

                <h3>Recent Activities</h3>
                <ul>
                    <li>New employee John Doe added (2 days ago)</li>
                    <li>Leave request from Jane Smith approved (3 days ago)</li>
                    <li>Department 'Marketing' updated (5 days ago)</li>
                </ul>

                <h3>Quick Actions</h3>
                <p>
                    <a href="${pageContext.request.contextPath}/admin/employees/add" class="btn">Add Employee</a>
                    <a href="${pageContext.request.contextPath}/admin/departments/add" class="btn">Add Department</a>
                    <a href="${pageContext.request.contextPath}/admin/leaves/pending" class="btn">View Pending Leaves</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>