<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.traffic.model.User, com.traffic.dao.ViolationDAO, com.traffic.model.Violation, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
    ViolationDAO dao = new ViolationDAO();
    List<Violation> violations = dao.getAllViolations();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Officer Dashboard</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
    <link rel="stylesheet" type="text/css" href="css/admin.css">
</head>
<body class="admin-body">
    <div class="navbar">
        <div class="logo">Central Admin Portal</div>
        <div class="logout"><a href="LoginServlet?action=logout" class="btn-danger-sm">Secure Logout</a></div>
    </div>
    
    <div class="dashboard-container">
        
        <div class="module-card">
            <div class="module-header">
                <h3>Traffic Camera Network</h3>
                <p>Manually trigger the street camera simulation to detect violations and automatically route data to the police network.</p>
            </div>
            <button class="btn-warning" onclick="document.getElementById('captureModal').style.display='block'">📸 Trigger Camera</button>
        </div>
        
        <div class="module-card text-center">
            <h3>Live Revenue Analytics</h3>
            <div class="chart-mock">
                <!-- Simple CSS pie chart mock -->
                <div class="pie"></div>
                <p><small>Pending Fines vs Collected</small></p>
            </div>
        </div>

        <div class="table-container">
            <h3>Pending Violations Database</h3>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>VEHICLE NO.</th>
                        <th>OFFENSE TYPE</th>
                        <th>CAPTURE DATE</th>
                        <th>DUE DATE</th>
                        <th>TOTAL FINE</th>
                        <th>STATUS</th>
                    </tr>
                </thead>
                <tbody>
                <% for(Violation v : violations) { %>
                    <tr>
                        <td>#<%= v.getId() %></td>
                        <td><b><%= v.getVehicleNo() %></b></td>
                        <td><%= v.getOffenseType() %></td>
                        <td><%= v.getCaptureDate() %></td>
                        <td><%= v.getDueDate() %></td>
                        <td>₹<%= v.getTotalFine() %></td>
                        <td><span class="badge <%= v.getStatus().toLowerCase() %>"><%= v.getStatus() %></span></td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- The Modal -->
    <div id="captureModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="document.getElementById('captureModal').style.display='none'">&times;</span>
            <h2>Capture Violation</h2>
            <form action="CaptureViolationServlet" method="post">
                <div class="form-group">
                    <label>Vehicle No.</label>
                    <input type="text" name="vehicleNo" required>
                </div>
                <div class="form-group">
                    <label>Offense Type</label>
                    <input type="text" name="offenseType" required>
                </div>
                <div class="form-group">
                    <label>Capture Date (YYYY-MM-DD HH:MM:SS)</label>
                    <input type="text" name="captureDate" value="2026-05-18 10:00:00" required>
                </div>
                <div class="form-group">
                    <label>Due Date (YYYY-MM-DD)</label>
                    <input type="text" name="dueDate" value="2026-05-24" required>
                </div>
                <div class="form-group">
                    <label>Base Fine (₹)</label>
                    <input type="number" step="0.01" name="baseFine" required>
                </div>
                <div class="form-group">
                    <label>Insurance Penalty (₹)</label>
                    <input type="number" step="0.01" name="insurancePenalty" value="0.00" required>
                </div>
                <button type="submit" class="btn-primary">Submit Violation</button>
            </form>
        </div>
    </div>
</body>
</html>
