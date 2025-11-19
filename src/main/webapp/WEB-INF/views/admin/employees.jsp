<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management - Employee Management System</title>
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
            border: none;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #2980b9;
        }
        .btn-danger {
            background-color: #e74c3c;
        }
        .btn-danger:hover {
            background-color: #c0392b;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #f5f5f5;
        }
        tr:hover {
            background-color: #f9f9f9;
        }
        .search-container {
            margin-bottom: 20px;
        }
        .search-container input {
            padding: 8px;
            width: 250px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Employee Management</h1>
        </div>
    </div>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <div class="user-info">
                    <h3>Admin Panel</h3>
                    <p>Welcome, ${email}</p>
                </div>

                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></div>
                <div class="menu-item active"><a href="${pageContext.request.contextPath}/admin/employees">Employee Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/departments">Department Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/leaves">Leave Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/reports">Reports</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/settings">Settings</a></div>

                <div class="logout">
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="main-content">
                <h2>Employee List</h2>

                <div class="search-container">
                    <form action="${pageContext.request.contextPath}/admin/employees/search" method="get">
                        <input type="text" name="keyword" placeholder="Search by name or department..." value="${keyword}">
                        <button type="submit" class="btn">Search</button>
                        <a href="${pageContext.request.contextPath}/admin/employees" class="btn">Clear</a>
                    </form>
                </div>

                <a href="${pageContext.request.contextPath}/admin/employees/add" class="btn">Add New Employee</a>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Salary</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${employees}" var="employee">
                            <tr>
                                <td>${employee.id}</td>
                                <td>${employee.firstName}</td>
                                <td>${employee.lastName}</td>
                                <td>${employee.email}</td>
                                <td>${employee.department}</td>
                                <td>${employee.salary}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/admin/employees/edit/${employee.id}" class="btn">Edit</a>
                                    <a href="${pageContext.request.contextPath}/admin/employees/delete/${employee.id}" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this employee?')">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty employees}">
                            <tr>
                                <td colspan="7" align="center">No employees found</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>