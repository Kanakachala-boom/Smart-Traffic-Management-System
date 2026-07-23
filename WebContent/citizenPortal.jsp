<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traffic.dao.ViolationDAO, com.traffic.model.Violation, java.util.List" %>
<%
    String vehicleNo = request.getParameter("vehicleNo");
    List<Violation> violations = null;
    if (vehicleNo != null && !vehicleNo.trim().isEmpty()) {
        ViolationDAO dao = new ViolationDAO();
        violations = dao.getViolationsByVehicle(vehicleNo);
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Citizen Portal</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
</head>
<body class="citizen-body">
    <div class="citizen-container">
        <h2>💳 Citizen Portal</h2>
        
        <% if("success".equals(request.getParameter("msg"))) { %>
            <div class="alert success">Payment Successful! Fine marked as PAID.</div>
        <% } %>
        <% if("transferred".equals(request.getParameter("msg"))) { %>
            <div class="alert success">Liability Transferred Successfully!</div>
        <% } %>
        
        <form action="citizenPortal.jsp" method="get">
            <div class="form-group">
                <label>Enter Vehicle Number</label>
                <input type="text" name="vehicleNo" value="<%= (vehicleNo!=null)?vehicleNo:"" %>" placeholder="e.g. KA37DE1234" required>
            </div>
            <button type="submit" class="btn-primary-dark">🔍 Check Pending Fines</button>
        </form>
        <p class="text-center mt-3"><a href="index.jsp" class="text-muted">&larr; Return Home</a></p>
        
        <% if (violations != null) { %>
            <div class="results-container mt-4">
                <h3>Violations for <%= vehicleNo %></h3>
                <% if(violations.isEmpty()) { %>
                    <p>No violations found for this vehicle.</p>
                <% } else { %>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Offense</th>
                                <th>Date</th>
                                <th>Fine</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                        <% for(Violation v : violations) { %>
                            <tr>
                                <td><%= v.getOffenseType() %></td>
                                <td><%= v.getCaptureDate() %></td>
                                <td>₹<%= v.getTotalFine() %></td>
                                <td><span class="badge <%= v.getStatus().toLowerCase() %>"><%= v.getStatus() %></span></td>
                                <td>
                                    <% if("PENDING".equalsIgnoreCase(v.getStatus())) { %>
                                        <a href="paymentSimulation.jsp?violationId=<%= v.getId() %>&amount=<%= v.getTotalFine() %>&vehicleNo=<%= v.getVehicleNo() %>" class="btn-sm btn-success">Pay Fine</a>
                                        <a href="liabilityTransfer.jsp?violationId=<%= v.getId() %>&vehicleNo=<%= v.getVehicleNo() %>" class="btn-sm btn-outline">Nominate Driver</a>
                                    <% } else { %>
                                        -
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
        <% } %>
    </div>
</body>
</html>
