<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Withdraw</title>
<style>
  * { box-sizing:border-box; margin:0; padding:0; }
  body { font-family:'Segoe UI',sans-serif; background:#0f172a; color:#e2e8f0; display:flex; flex-direction:column; align-items:center; justify-content:center; min-height:100vh; }
  .card { background:#1e293b; border:1px solid #334155; border-radius:16px; padding:40px; width:400px; }
  h2 { margin-bottom:24px; color:#f59e0b; }
  label { display:block; margin-bottom:6px; color:#94a3b8; font-size:.9rem; }
  input { width:100%; padding:10px 14px; background:#0f172a; border:1px solid #334155; border-radius:8px; color:#e2e8f0; margin-bottom:18px; font-size:1rem; }
  input:focus { outline:none; border-color:#f59e0b; }
  button { width:100%; padding:12px; background:#d97706; border:none; border-radius:8px; color:#fff; font-size:1rem; font-weight:600; cursor:pointer; }
  button:hover { background:#b45309; }
  .msg-success { background:#064e3b; color:#6ee7b7; padding:12px; border-radius:8px; margin-bottom:16px; font-weight:600; }
  .msg-error { background:#450a0a; color:#fca5a5; padding:12px; border-radius:8px; margin-bottom:16px; font-weight:600; }
  a { display:block; text-align:center; margin-top:16px; color:#38bdf8; text-decoration:none; }
</style>
</head>
<body>
<div class="card">
  <h2>💸 Withdraw Money</h2>
  <% String msg = (String) request.getAttribute("message");
     String type = (String) request.getAttribute("type");
     if (msg != null) { %>
    <div class="msg-<%= type %>"><%= msg %></div>
  <% } %>
  <form method="post" action="Withdraw">
    <label>Account Number</label>
    <input type="text" name="accountNumber" required placeholder="10-digit account number" maxlength="10" />
    <label>Amount (₹)</label>
    <input type="number" name="amount" min="1" step="0.01" required placeholder="0.00" />
    <button type="submit">Withdraw</button>
  </form>
  <a href="index.jsp">← Back to Home</a>
</div>
</body>
</html>