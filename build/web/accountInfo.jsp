<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Account" %>
<!DOCTYPE html>
<html>
<head><title>Account Info</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; }
  body { font-family:'Segoe UI',sans-serif; background:#0f172a; color:#e2e8f0; display:flex; flex-direction:column; align-items:center; justify-content:center; min-height:100vh; }
  .card { background:#1e293b; border:1px solid #334155; border-radius:16px; padding:40px; width:440px; }
  h2 { margin-bottom:24px; color:#38bdf8; }
  label { display:block; margin-bottom:6px; color:#94a3b8; font-size:.9rem; }
  input { width:100%; padding:10px 14px; background:#0f172a; border:1px solid #334155; border-radius:8px; color:#e2e8f0; margin-bottom:18px; font-size:1rem; }
  input:focus { outline:none; border-color:#38bdf8; }
  button { width:100%; padding:12px; background:#0ea5e9; border:none; border-radius:8px; color:#fff; font-size:1rem; font-weight:600; cursor:pointer; }
  button:hover { background:#0284c7; }
  .info-table { width:100%; border-collapse:collapse; margin-bottom:16px; }
  .info-table tr { border-bottom:1px solid #334155; }
  .info-table td { padding:12px 8px; }
  .info-table td:first-child { color:#94a3b8; font-size:.9rem; width:50%; }
  .info-table td:last-child { color:#e2e8f0; font-weight:600; }
  .msg-error { background:#450a0a; color:#fca5a5; padding:12px; border-radius:8px; margin-bottom:16px; font-weight:600; }
  a { display:block; text-align:center; margin-top:16px; color:#38bdf8; text-decoration:none; }
</style>
</head>
<body>
<div class="card">
  <h2>📋 Account Information</h2>
  <% 
    Account acc = (Account) request.getAttribute("account");
    String errMsg = (String) request.getAttribute("message");
    if (acc != null) { %>
    <table class="info-table">
      <tr><td>Account Number</td><td><%= acc.getAccountNumber() %></td></tr>
      <tr><td>Account Holder</td><td><%= acc.getAccountHolder() %></td></tr>
      <tr><td>Balance</td><td>₹<%= String.format("%.2f", acc.getBalance()) %></td></tr>
      <tr><td>Daily Limit</td><td>₹<%= String.format("%.2f", acc.getDailyWithdrawalLimit()) %></td></tr>
      <tr><td>Withdrawn Today</td><td>₹<%= String.format("%.2f", acc.getWithdrawnToday()) %></td></tr>
      <tr><td>Last Withdrawal</td><td><%= acc.getLastWithdrawalDate() != null ? acc.getLastWithdrawalDate() : "N/A" %></td></tr>
      <tr><td>Created At</td><td><%= acc.getCreatedAt() %></td></tr>
    </table>
  <% } else if (errMsg != null) { %>
    <div class="msg-error"><%= errMsg %></div>
  <% } %>
  <form method="post" action="AccountInfo">
    <label>Account Number</label>
    <input type="text" name="accountNumber" required placeholder="10-digit account number" maxlength="10" />
    <button type="submit">Get Info</button>
  </form>
  <a href="index.jsp">← Back to Home</a>
</div>
</body>
</html>