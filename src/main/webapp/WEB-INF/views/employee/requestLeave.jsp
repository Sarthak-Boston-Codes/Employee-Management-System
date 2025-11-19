<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Request Leave - Employee Management System</title>
    <style>
        body
        {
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

        .form-group {
        margin-bottom: 15px;
        }

        label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
        }

        input[type="date"], select, textarea {
        width: 100%;
        padding: 8px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
        }

        textarea {
        height: 100px;
        resize: vertical;
        }

        .back-link {
        margin-bottom: 20px;
        }

    </style>
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>Request Leave</h1>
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
                <div class="back-link">
                    <a href="${pageContext.request.contextPath}/employee/leaves">← Back to Leave Requests</a>
                </div>

                <h2>Request New Leave</h2>

                <form action="${pageContext.request.contextPath}/employee/leaves/submit" method="post">
                    <input type="hidden" name="employeeId" value="${employee.id}">

                    <div class="form-group">
                        <label for="startDate">Start Date:</label>
                        <input type="date" id="startDate" name="startDate" required>
                    </div>

                    <div class="form-group">
                        <label for="endDate">End Date:</label>
                        <input type="date" id="endDate" name="endDate" required>
                    </div>

                    <div class="form-group">
                        <label for="leaveType">Leave Type:</label>
                        <select id="leaveType" name="leaveType" required>
                            <option value="">-- Select Leave Type --</option>
                            <option value="Vacation">Vacation</option>
                            <option value="Sick">Sick Leave</option>
                            <option value="Personal">Personal Leave</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="reason">Reason:</label>
                        <textarea id="reason" name="reason" required></textarea>
                    </div>

                    <button type="submit" class="btn">Submit Request</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>