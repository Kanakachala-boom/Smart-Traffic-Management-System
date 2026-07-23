package com.traffic.servlet;

import com.traffic.dao.ViolationDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/PayFineServlet")
public class PayFineServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int violationId = Integer.parseInt(request.getParameter("violationId"));
        String vehicleNo = request.getParameter("vehicleNo");
        
        ViolationDAO dao = new ViolationDAO();
        boolean success = dao.updateStatus(violationId, "PAID");
        
        if (success) {
            response.sendRedirect("citizenPortal.jsp?vehicleNo=" + vehicleNo + "&msg=success");
        } else {
            response.sendRedirect("paymentSimulation.jsp?violationId=" + violationId + "&error=failed");
        }
    }
}
