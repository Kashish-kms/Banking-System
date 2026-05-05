<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.AccountDAO" %>
<!DOCTYPE html>
<html>
<head><title>Check Balance</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; }
  body { font-family:'Segoe UI',sans-serif; background:#0f172a; color:#e2e8f0; display:flex; flex-direction:column; align-items:center; justify-content:center; min-height:100vh; }
  .card { background:#1e293b; border:1px solid #334155; border-radius:16px; padding:40px; width:400px; }
  h2 { margin-bottom:24px; color:#a78bfa; }
  label { display:block; margin-bottom:6px; color:#94a3b8; font-size:.9rem; }
  input { width:100%; padding:10px 14px; background:#0f172a; border:1px solid #334155; border-radius:8px; color:#e2e8f0; margin-bottom:18px; font-size:1rem; }
  input:focus { outline:none; border-color:#a78bfa; }
  button { width:100%; padding:12px; background:#7c3aed; border:none; border-radius:8px; color:#fff; font-size:1rem; font-weight:600; cursor:pointer; }
  button:hover { background:#6d28d9; }
  .balance-box { background:#0f172a; border:1px solid #4c1d95; border-radius:10px; padding:20px; text-align:center; margin-bottom:16px; }
  .balance-label { color:#94a3b8; font-size:.9rem; }
  .balance-amount { font-size:2rem; font-weight:700; color:#a78bfa; }
  .msg-error { background:#450a0a; color:#fca5a5; padding:12px; border-radius:8px; margin-bottom:16px; font-weight:600; }
  a { display:block; text-align:center; margin-top:16px; color:#38bdf8; text-decoration:none; }
</style>
</head>
<body>
<div class="card">
  <h2>📊 Check Balance</h2>
  <%
    String accNo = request.getParameter("accountNumber");
    if (accNo != null && !accNo.trim().isEmpty()) {
        AccountDAO dao = new AccountDAO();
        double balance = dao.checkBalance(accNo.trim());
        if (balance >= 0) { %>
    <div class="balance-box">
      <div class="balance-label">Current Balance</div>
      <div class="balance-amount">₹<%= String.format("%.2f", balance) %></div>
      <div class="balance-label" style="margin-top:6px">Account: <%= accNo %></div>
    </div>
  <% } else { %>
    <div class="msg-error">Account not found: <%= accNo %></div>
  <% } } %>
  <form method="get">
    <label>Account Number</label>
    <input type="text" name="accountNumber" required placeholder="10-digit account number" maxlength="10" value="<%= accNo != null ? accNo : "" %>" />
    <button type="submit">Check Balance</button>
  </form>
  <a href="index.jsp">← Back to Home</a>
</div>
</body>
</html>