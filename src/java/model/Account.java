package model;

public class Account {
    private String accountNumber;
    private String accountHolder;
    private double balance;
    private double dailyWithdrawalLimit;
    private double withdrawnToday;
    private String lastWithdrawalDate;
    private String createdAt;

    // Getters and Setters
    public String getAccountNumber() { return accountNumber; }
    public void setAccountNumber(String accountNumber) { this.accountNumber = accountNumber; }

    public String getAccountHolder() { return accountHolder; }
    public void setAccountHolder(String accountHolder) { this.accountHolder = accountHolder; }

    public double getBalance() { return balance; }
    public void setBalance(double balance) { this.balance = balance; }

    public double getDailyWithdrawalLimit() { return dailyWithdrawalLimit; }
    public void setDailyWithdrawalLimit(double dailyWithdrawalLimit) { this.dailyWithdrawalLimit = dailyWithdrawalLimit; }

    public double getWithdrawnToday() { return withdrawnToday; }
    public void setWithdrawnToday(double withdrawnToday) { this.withdrawnToday = withdrawnToday; }

    public String getLastWithdrawalDate() { return lastWithdrawalDate; }
    public void setLastWithdrawalDate(String lastWithdrawalDate) { this.lastWithdrawalDate = lastWithdrawalDate; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
}