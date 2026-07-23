package com.traffic.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Violation {
    private int id;
    private String vehicleNo;
    private String offenseType;
    private Timestamp captureDate;
    private Date dueDate;
    private double baseFine;
    private double insurancePenalty;
    private double totalFine;
    private String status;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getVehicleNo() { return vehicleNo; }
    public void setVehicleNo(String vehicleNo) { this.vehicleNo = vehicleNo; }
    public String getOffenseType() { return offenseType; }
    public void setOffenseType(String offenseType) { this.offenseType = offenseType; }
    public Timestamp getCaptureDate() { return captureDate; }
    public void setCaptureDate(Timestamp captureDate) { this.captureDate = captureDate; }
    public Date getDueDate() { return dueDate; }
    public void setDueDate(Date dueDate) { this.dueDate = dueDate; }
    public double getBaseFine() { return baseFine; }
    public void setBaseFine(double baseFine) { this.baseFine = baseFine; }
    public double getInsurancePenalty() { return insurancePenalty; }
    public void setInsurancePenalty(double insurancePenalty) { this.insurancePenalty = insurancePenalty; }
    public double getTotalFine() { return totalFine; }
    public void setTotalFine(double totalFine) { this.totalFine = totalFine; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
