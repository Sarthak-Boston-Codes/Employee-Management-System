<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Leave Requests - Employee Management System</title>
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
        border: none;
        cursor: pointer;
        }

        table {
        width: 100%;
        border-collapse: collapse;
        margin: 20px 0;
        }

        th, td {
        padding: 10px;
        border: 1px solid #ddd;
        text-align: left;
        }

        th {
        background-color: #f5f5f5;
        }

        .status-pending {
        color: #f39c12;
        font-weight: bold;
        }
        .status-approved {
        color: #2ecc71;
        font-weight: bold;
        }
        .status-rejected {
        color: #e74c3c;
        font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Leave Requests</h1>
        </div>
    </div>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <div class="menu-item"><a href="${pageContext.request.contextPath}/employee/dashboard">Dashboard</a></div>
                <div class="menu-item"><a href="${pageContext.request.contextPath}/employee/profile">My Profile</a></div>
                <div class="menu-item active"><a href="${pageContext.request.contextPath}/employee/leaves">Leave Requests</a></div>
                <div style="margin-top: 20px">
                    <a href="${pageContext.request.contextPath}/logout" class="btn">Logout</a>
                </div>
            </div>

            <div class="main-content">
                <h2>My Leave Requests</h2>

                <a href="${pageContext.request.contextPath}/employee/leaves/request" class="btn">Request New Leave</a>

                <table>
                    <thead>
                        <tr>
                            <th>Start Date</th>
                            <th>End Date</th>
                            <th>Type</th>
                            <th>Reason</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${leaveRequests}" var="leave">
                            <tr>
                                <td><fmt:formatDate value="${leave.startDate}" pattern="MM/dd/yyyy"/></td>
                                <td><fmt:formatDate value="${leave.endDate}" pattern="MM/dd/yyyy"/></td>
                                <td>${leave.leaveType}</td>
                                <td>${leave.reason}</td>
                                <td>
                                    <span class="status-${leave.status.toLowerCase()}">${leave.status}</span>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty leaveRequests}">
                            <tr>
                                <td colspan="5" align="center">No leave requests found</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>