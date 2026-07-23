package com.traffic.servlet;

import com.traffic.db.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/CaptureViolationServlet")
public class CaptureViolationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String vehicleNo = request.getParameter("vehicleNo");
        String offenseType = request.getParameter("offenseType");
        String captureDate = request.getParameter("captureDate");
        String dueDate = request.getParameter("dueDate");
        double baseFine = Double.parseDouble(request.getParameter("baseFine"));
        double insurancePenalty = Double.parseDouble(request.getParameter("insurancePenalty"));
        double totalFine = baseFine + insurancePenalty;
        
        String sql = "INSERT INTO violations (vehicle_no, offense_type, capture_date, due_date, base_fine, insurance_penalty, total_fine, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'PENDING')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, vehicleNo);
            stmt.setString(2, offenseType);
            stmt.setString(3, captureDate);
            stmt.setString(4, dueDate);
            stmt.setDouble(5, baseFine);
            stmt.setDouble(6, insurancePenalty);
            stmt.setDouble(7, totalFine);
            stmt.executeUpdate();
            
            response.sendRedirect("adminDashboard.jsp?msg=captured");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminDashboard.jsp?error=failed");
        }
    }
}
