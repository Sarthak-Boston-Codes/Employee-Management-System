<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reports - Employee Management System</title>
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

        .report-section {
        margin-bottom: 30px;
        }
        .report-card {
        padding: 15px;
        background-color: #f9f9f9;
        border-radius: 5px;
        margin-bottom: 15px;
        }
        .flex-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        }
        .chart-container {
        width: 48%;
        margin-bottom: 20px;
        padding: 15px;
        background-color: #fff;
        border-radius: 5px;
        box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }

        table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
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
            <h1>Reports & Analytics</h1>
        </div>
    </div>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/employees">Employee Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/departments">Department Management</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/leaves">Leave Management</a></div>
                <div class="menu-item active"><a href="${pageContext.request.contextPath}/admin/reports">Reports</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/admin/settings">Settings</a></div>
                <div style="margin-top: 20px">
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="main-content">
                <h2>Reports & Analytics</h2>

                <div class="flex-container">
                    <div class="chart-container">
                        <h3>Department-wise Employee Count</h3>
                        <table>
                            <thead>
                                <tr>
                                    <th>Department</th>
                                    <th>Number of Employees</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${departmentCounts}" var="entry">
                                    <tr>
                                        <td>${entry.key}</td>
                                        <td>${entry.value}</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty departmentCounts}">
                                    <tr>
                                        <td colspan="2" align="center">No data available</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>

                    <div class="chart-container">
                        <h3>Leave Utilization by Department</h3>
                        <table>
                            <thead>
                                <tr>
                                    <th>Department</th>
                                    <th>Approved Leaves</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${departmentLeaveCount}" var="entry">
                                    <tr>
                                        <td>${entry.key}</td>
                                        <td>${entry.value}</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty departmentLeaveCount}">
                                    <tr>
                                        <td colspan="2" align="center">No data available</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>
        </div>
    </div>
</body>
</html>