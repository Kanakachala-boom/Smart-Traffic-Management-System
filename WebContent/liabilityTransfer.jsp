<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Nominate Driver - Transfer Liability</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
</head>
<body class="dark-theme">
    <div class="transfer-container">
        <h2 class="text-center text-blue">Nominate Driver</h2>
        <p class="text-center text-muted">Transfer liability by providing the details of the actual driver at the time of the offense.</p>
        
        <form action="TransferLiabilityServlet" method="post">
            <input type="hidden" name="violationId" value="<%= request.getParameter("violationId") %>">
            <input type="hidden" name="vehicleNo" value="<%= request.getParameter("vehicleNo") %>">
            
            <div class="form-group">
                <label>Driver's Full Name</label>
                <input type="text" name="driverName" placeholder="e.g. John Doe" required>
            </div>
            <div class="form-group">
                <label>Driver's Email Address</label>
                <input type="email" name="driverEmail" placeholder="e.g. driver@email.com">
            </div>
            <div class="form-group">
                <label>Driver's Phone Number</label>
                <input type="text" name="driverPhone" placeholder="e.g. 9876543210">
            </div>
            <div class="form-group">
                <label>Driver's License Number</label>
                <input type="text" name="driverLicense" placeholder="e.g. DL-KA-9999" required>
            </div>
            
            <button type="submit" class="btn-primary btn-block">Transfer Liability</button>
        </form>
    </div>
</body>
</html>
