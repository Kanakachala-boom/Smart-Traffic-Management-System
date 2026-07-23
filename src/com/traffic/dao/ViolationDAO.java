package com.traffic.dao;

import com.traffic.db.DBConnection;
import com.traffic.model.Violation;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ViolationDAO {

    public List<Violation> getAllViolations() {
        List<Violation> list = new ArrayList<>();
        String sql = "SELECT * FROM violations ORDER BY capture_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
             
            while (rs.next()) {
                Violation v = new Violation();
                v.setId(rs.getInt("id"));
                v.setVehicleNo(rs.getString("vehicle_no"));
                v.setOffenseType(rs.getString("offense_type"));
                v.setCaptureDate(rs.getTimestamp("capture_date"));
                v.setDueDate(rs.getDate("due_date"));
                v.setBaseFine(rs.getDouble("base_fine"));
                v.setInsurancePenalty(rs.getDouble("insurance_penalty"));
                v.setTotalFine(rs.getDouble("total_fine"));
                v.setStatus(rs.getString("status"));
                list.add(v);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Violation> getViolationsByVehicle(String vehicleNo) {
        List<Violation> list = new ArrayList<>();
        String sql = "SELECT * FROM violations WHERE vehicle_no = ? ORDER BY capture_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
             
            stmt.setString(1, vehicleNo);
            ResultSet rs = stmt.executeQuery();
             
            while (rs.next()) {
                Violation v = new Violation();
                v.setId(rs.getInt("id"));
                v.setVehicleNo(rs.getString("vehicle_no"));
                v.setOffenseType(rs.getString("offense_type"));
                v.setCaptureDate(rs.getTimestamp("capture_date"));
                v.setDueDate(rs.getDate("due_date"));
                v.setBaseFine(rs.getDouble("base_fine"));
                v.setInsurancePenalty(rs.getDouble("insurance_penalty"));
                v.setTotalFine(rs.getDouble("total_fine"));
                v.setStatus(rs.getString("status"));
                list.add(v);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE violations SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return false;
    }
}
