<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Account</title>
    <style>
        * { box-sizing: border-box; margin:0; padding:0; }
        body {
            font-family:'Segoe UI',sans-serif;
            background:#0f172a;
            color:#e2e8f0;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            min-height:100vh;
        }
        .card {
            background:#1e293b;
            border:1px solid #334155;
            border-radius:16px;
            padding:40px;
            width:400px;
        }
        h2 { margin-bottom:24px; color:#38bdf8; }
        label { display:block; margin-bottom:6px; color:#94a3b8; font-size:.9rem; }
        input {
            width:100%;
            padding:10px 14px;
            background:#0f172a;
            border:1px solid #334155;
            border-radius:8px;
            color:#e2e8f0;
            margin-bottom:18px;
            font-size:1rem;
        }
        input:focus { outline:none; border-color:#38bdf8; }
        button {
            width:100%;
            padding:12px;
            background:#0ea5e9;
            border:none;
            border-radius:8px;
            color:#fff;
            font-size:1rem;
            font-weight:600;
            cursor:pointer;
        }
        button:hover { background:#0284c7; }

        .msg-success {
            background:#064e3b;
            color:#6ee7b7;
            padding:12px;
            border-radius:8px;
            margin-bottom:16px;
            font-weight:600;
        }

        .msg-error {
            background:#450a0a;
            color:#fca5a5;
            padding:12px;
            border-radius:8px;
            margin-bottom:16px;
            font-weight:600;
        }

        a {
            display:block;
            text-align:center;
            margin-top:16px;
            color:#38bdf8;
            text-decoration:none;
        }
    </style>
</head>

<body>
<div class="card">
    <h2>➕ Create Account</h2>

    <%-- Safe message display --%>
    <%
        String msg = (String) request.getAttribute("message");
        String type = (String) request.getAttribute("type");

        if (msg != null && type != null) {
    %>
        <div class="msg-<%= type %>"><%= msg %></div>
    <%
        }
    %>

    <!-- IMPORTANT: match this with @WebServlet("/CreateAccount") -->
    <form method="post" action="<%=request.getContextPath()%>/CreateAccount">

        <label>Account Holder Name</label>
        <input type="text" name="holderName" required placeholder="Full name" />

        <label>Account Number (Your 10 digits phone no.)</label>
        <input type="text" name="accountNumber" required placeholder="Enter 10-digit account number" 
       maxlength="10" oninput="this.value=this.value.replace(/[^0-9]/g,'')" />

        <label>Initial Deposit (₹)</label>
        <input type="number"
               name="initialDeposit"
               min="0"
               step="0.01"
               required
               placeholder="0.00" />

        <label>Daily Withdrawal Limit (₹)</label>
        <input type="number"
               name="dailyLimit"
               min="100"
               step="0.01"
               value="10000"
               required />

        <button type="submit">Create Account</button>
    </form>

    <a href="<%=request.getContextPath()%>/index.jsp">← Back to Home</a>
</div>
</body>
</html>