package com.traffic.servlet;

import com.traffic.dao.LiabilityTransferDAO;
import com.traffic.dao.ViolationDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/TransferLiabilityServlet")
public class TransferLiabilityServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int violationId = Integer.parseInt(request.getParameter("violationId"));
        String vehicleNo = request.getParameter("vehicleNo");
        String name = request.getParameter("driverName");
        String email = request.getParameter("driverEmail");
        String phone = request.getParameter("driverPhone");
        String license = request.getParameter("driverLicense");
        
        LiabilityTransferDAO transferDao = new LiabilityTransferDAO();
        boolean transferSuccess = transferDao.transferLiability(violationId, name, email, phone, license);
        
        if (transferSuccess) {
            ViolationDAO violationDao = new ViolationDAO();
            violationDao.updateStatus(violationId, "TRANSFERRED");
            response.sendRedirect("citizenPortal.jsp?vehicleNo=" + vehicleNo + "&msg=transferred");
        } else {
            response.sendRedirect("liabilityTransfer.jsp?violationId=" + violationId + "&error=failed");
        }
    }
}
