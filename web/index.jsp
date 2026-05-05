<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Banking System</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #0f172a; color: #e2e8f0; min-height: 100vh; display: flex; flex-direction: column; align-items: center; justify-content: center; }
        h1 { font-size: 2rem; margin-bottom: 8px; color: #38bdf8; }
        p { color: #94a3b8; margin-bottom: 40px; }
        .grid { display: grid; grid-template-columns: repeat(3, 200px); gap: 16px; }
        a.card { background: #1e293b; border: 1px solid #334155; border-radius: 12px; padding: 28px 20px; text-align: center; text-decoration: none; color: #e2e8f0; transition: all 0.2s; }
        a.card:hover { background: #0ea5e9; color: #fff; border-color: #0ea5e9; transform: translateY(-3px); }
        .icon { font-size: 2rem; margin-bottom: 10px; }
        .label { font-size: 0.95rem; font-weight: 600; }
    </style>
</head>
<body>
    <h1>🏦 Banking System</h1>
    <p>Select an operation to get started</p>
    <div class="grid">
        <a href="createAccount.jsp" class="card"><div class="icon">➕</div><div class="label">Create Account</div></a>
        <a href="deposit.jsp" class="card"><div class="icon">💰</div><div class="label">Deposit Money</div></a>
        <a href="withdraw.jsp" class="card"><div class="icon">💸</div><div class="label">Withdraw Money</div></a>
        <a href="checkBalance.jsp" class="card"><div class="icon">📊</div><div class="label">Check Balance</div></a>
        <a href="accountInfo.jsp" class="card"><div class="icon">📋</div><div class="label">Account Info</div></a>
        <a href="index.jsp" class="card"><div class="icon">🏠</div><div class="label">Home</div></a>
    </div>
</body>
</html>