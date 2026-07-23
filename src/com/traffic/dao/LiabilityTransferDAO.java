package com.traffic.dao;

import com.traffic.db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class LiabilityTransferDAO {
    public boolean transferLiability(int violationId, String name, String email, String phone, String license) {
        String sql = "INSERT INTO liability_transfers (violation_id, driver_name, driver_email, driver_phone, driver_license) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, violationId);
            stmt.setString(2, name);
            stmt.setString(3, email);
            stmt.setString(4, phone);
            stmt.setString(5, license);
            return stmt.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return false;
    }
}
