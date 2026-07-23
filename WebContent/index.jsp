<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Smart Traffic Management System</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
</head>
<body class="home-body">
    <div class="container text-center">
        <h1>Smart Traffic Violation Detection and Management System</h1>
        <p>Select your portal to continue</p>
        
        <div class="portal-cards">
            <div class="card" onclick="window.location='adminLogin.jsp'">
                <h2>Officer Portal</h2>
                <p>For Traffic Authorities to capture and manage violations.</p>
            </div>
            
            <div class="card" onclick="window.location='citizenPortal.jsp'">
                <h2>Citizen Portal</h2>
                <p>View pending fines, pay penalties, or transfer liability.</p>
            </div>
        </div>
    </div>
</body>
</html>
