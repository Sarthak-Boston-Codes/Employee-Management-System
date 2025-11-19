<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Department Management</title>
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
        color: #333; display: block;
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
    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Department Management</h1>
        </div>
    </div>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/employees">Employee Management</a></div>
                <div class="menu-item active"><a href="${pageContext.request.contextPath}/admin/departments">Department Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/leaves">Leave Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/reports">Reports</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/settings">Settings</a></div>
                <div style="margin-top: 20px">
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="main-content">
                <h2>Department List</h2>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Location</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${departments}" var="department">
                            <tr>
                                <td>${department.id}</td>
                                <td>${department.name}</td>
                                <td>${department.location}</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty departments}">
                            <tr>
                                <td colspan="3" align="center">No departments found</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>