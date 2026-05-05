package dao;

import model.Account;
import java.sql.*;
import java.time.LocalDate;
import java.util.Random;

public class AccountDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/banking_system";
    private static final String USER = "root";
    private static final String PASS = ""; // Leave blank for default XAMPP

    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }

    // Generate unique 10-digit account number
    private String generateAccountNumber() {
        return String.valueOf(1000000000L + new Random().nextInt(900000000));
    }

    // a. Create Account
    public String createAccount(String accNo, String holderName, double initialDeposit, double dailyLimit) {
    // Validate: must be exactly 10 digits
    if (accNo == null || !accNo.matches("[0-9]{10}")) {
        return null;
    }
        String sql = "INSERT INTO accounts (account_number, account_holder, balance, daily_withdrawal_limit) VALUES (?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, accNo);
            ps.setString(2, holderName);
            ps.setDouble(3, initialDeposit);
            ps.setDouble(4, dailyLimit);
            ps.executeUpdate();
            // Log initial deposit as transaction
            if (initialDeposit > 0) logTransaction(conn, accNo, "DEPOSIT", initialDeposit);
            return accNo;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // b. Deposit Money
    public String deposit(String accNo, double amount) {
        if (amount <= 0) return "ERROR: Invalid deposit amount.";
        String sql = "UPDATE accounts SET balance = balance + ? WHERE account_number = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, amount);
            ps.setString(2, accNo);
            int rows = ps.executeUpdate();
            if (rows == 0) return "ERROR: Account not found.";
            logTransaction(conn, accNo, "DEPOSIT", amount);
            return "SUCCESS: ₹" + amount + " deposited successfully.";
        } catch (Exception e) {
            e.printStackTrace();
            return "ERROR: " + e.getMessage();
        }
    }

    // c & d. Withdraw with Daily Limit Check
    public String withdraw(String accNo, double amount) {
        if (amount <= 0) return "ERROR: Invalid withdrawal amount.";
        String selectSQL = "SELECT * FROM accounts WHERE account_number = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(selectSQL)) {
            ps.setString(1, accNo);
            ResultSet rs = ps.executeQuery();
            if (!rs.next()) return "ERROR: Account not found.";

            double balance = rs.getDouble("balance");
            double dailyLimit = rs.getDouble("daily_withdrawal_limit");
            double withdrawnToday = rs.getDouble("withdrawn_today");
            String lastDate = rs.getString("last_withdrawal_date");
            String today = LocalDate.now().toString();

            // Reset daily withdrawn if it's a new day
            if (lastDate == null || !lastDate.equals(today)) {
                withdrawnToday = 0;
            }

            // Check balance
            if (amount > balance) return "ERROR: Insufficient balance. Current balance: ₹" + balance;

            // Check daily limit
            if (withdrawnToday + amount > dailyLimit) {
                double remaining = dailyLimit - withdrawnToday;
                return "ERROR: Daily withdrawal limit exceeded. Remaining limit today: ₹" + remaining;
            }

            // Perform withdrawal
            String updateSQL = "UPDATE accounts SET balance = balance - ?, withdrawn_today = ?, last_withdrawal_date = ? WHERE account_number = ?";
            try (PreparedStatement ups = conn.prepareStatement(updateSQL)) {
                ups.setDouble(1, amount);
                ups.setDouble(2, withdrawnToday + amount);
                ups.setString(3, today);
                ups.setString(4, accNo);
                ups.executeUpdate();
            }
            logTransaction(conn, accNo, "WITHDRAWAL", amount);
            return "SUCCESS: ₹" + amount + " withdrawn. Remaining daily limit: ₹" + (dailyLimit - withdrawnToday - amount);

        } catch (Exception e) {
            e.printStackTrace();
            return "ERROR: " + e.getMessage();
        }
    }

    // e. Check Balance
    public double checkBalance(String accNo) {
        String sql = "SELECT balance FROM accounts WHERE account_number = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, accNo);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble("balance");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    // f. Get Account Info
    public Account getAccount(String accNo) {
        String sql = "SELECT * FROM accounts WHERE account_number = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, accNo);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Account acc = new Account();
                acc.setAccountNumber(rs.getString("account_number"));
                acc.setAccountHolder(rs.getString("account_holder"));
                acc.setBalance(rs.getDouble("balance"));
                acc.setDailyWithdrawalLimit(rs.getDouble("daily_withdrawal_limit"));
                acc.setWithdrawnToday(rs.getDouble("withdrawn_today"));
                acc.setLastWithdrawalDate(rs.getString("last_withdrawal_date"));
                acc.setCreatedAt(rs.getString("created_at"));
                return acc;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private void logTransaction(Connection conn, String accNo, String type, double amount) throws SQLException {
        String sql = "INSERT INTO transactions (account_number, type, amount) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, accNo);
            ps.setString(2, type);
            ps.setDouble(3, amount);
            ps.executeUpdate();
        }
    }
}