<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>SecurePay Gateway</title>
    <link rel="stylesheet" type="text/css" href="css/styles.css">
    <style>
        .payment-container { max-width: 400px; margin: 40px auto; background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .payment-header { background: #0c1a2d; color: white; padding: 20px; text-align: center; }
        .payment-body { padding: 20px; }
        .amount-display { text-align: center; margin-bottom: 20px; }
        .amount-display h2 { color: #2ecc71; font-size: 32px; margin: 5px 0; }
        .payment-tabs { display: flex; border-bottom: 1px solid #ddd; margin-bottom: 20px; }
        .payment-tabs div { flex: 1; text-align: center; padding: 10px; cursor: pointer; color: #777; font-size: 14px; }
        .payment-tabs div.active { color: #3498db; border-bottom: 2px solid #3498db; font-weight: bold; }
        .warning-text { color: #f39c12; font-size: 12px; text-align: center; margin-top: 15px; }
    </style>
</head>
<body style="background: #eef2f5;">
    <div class="payment-container">
        <div class="payment-header">
            <h3>🔒 SecurePay Gateway</h3>
            <p style="font-size: 14px; margin:0; color: #ccc;">Vehicle: <%= request.getParameter("vehicleNo") %></p>
        </div>
        <div class="payment-body">
            <div class="amount-display">
                <p style="margin:0; font-size: 12px; color: #888; text-transform: uppercase;">Amount to Pay</p>
                <h2>₹<%= request.getParameter("amount") %></h2>
            </div>
            
            <div class="payment-tabs">
                <div class="active">UPI</div>
                <div>Debit/Credit Card</div>
                <div>Net Banking</div>
            </div>
            
            <form action="PayFineServlet" method="post">
                <input type="hidden" name="violationId" value="<%= request.getParameter("violationId") %>">
                <input type="hidden" name="vehicleNo" value="<%= request.getParameter("vehicleNo") %>">
                
                <div class="form-group">
                    <label style="color:#555;">Enter UPI ID (e.g. name@okhdfcbank)</label>
                    <input type="text" name="upiId" placeholder="your_upi_id" style="border: 1px solid #ccc; background:#fff; color:#333;">
                </div>
                <div class="form-group">
                    <label style="color:#555;">Enter 6-Digit UPI PIN</label>
                    <input type="password" name="upiPin" placeholder="******" style="border: 1px solid #ccc; background:#fff; color:#333;">
                </div>
                
                <button type="submit" class="btn-primary" style="border-radius: 6px; padding: 12px; font-size: 16px;">PAY ₹<%= request.getParameter("amount") %></button>
            </form>
            
            <p class="warning-text">⚠️ Note: This is a simulation. No real money will be deducted.</p>
        </div>
    </div>
</body>
</html>
