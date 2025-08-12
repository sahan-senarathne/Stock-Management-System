<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" isELIgnored="false" %>
<%@ page import="UserPackage.UserModel" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    UserModel user = (UserModel) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .profile-card {
            padding: 30px;
            width: 100%;
            height: 100vh;
            
        }
        .profile-header {
            text-align: center;
            margin-bottom: 25px;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background-color: #e9ecef;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 36px;
            color: #6c757d;
        }
        .profile-info {
            margin-top: 20px;
        }
        .info-item {
            padding: 12px 0;
            border-bottom: 1px solid #eee;
        }
        .info-item:last-child {
            border-bottom: none;
        }
        .info-label {
            color: #6c757d;
            font-size: 14px;
        }
        .edit-btn {
            background-color: #5b50cb;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
            color: white;
            margin-top: 20px;
        }
        .edit-btn:hover {
            background-color: #4a41a8;
        }
        .wrapper {
            display: flex;
            
        }
    </style>
</head>
<body>
    <div class="wrapper">
    <jsp:include page="SideBar.jsp" />
        <div class="profile-card">
        	
            <div class="profile-header">
            
                <div class="profile-avatar">
                    
                </div>
                <h3>${loggedUser.username}</h3>
            </div>
            
            <div class="profile-info">
                <div class="info-item">
                    <p class="info-label">Email</p>
                    <p>${loggedUser.gmail}</p>
                    
                </div>
                <div class="info-item">
                    <p class="info-label">Password</p>
                    <p>${loggedUser.password}</p>
                </div>
                <div class="info-item">
                    <p class="info-label">Phone</p>
                    <p>${loggedUser.phone}</p>
                </div>
                
                <div class="text-center">
                    <button class="edit-btn">Edit Profile</button>
                </div>
                
            </div>
        </div>
    </div>
</body>
</html>

