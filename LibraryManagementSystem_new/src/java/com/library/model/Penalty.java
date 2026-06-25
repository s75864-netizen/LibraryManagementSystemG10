package com.library.model;

public class Penalty {
    private String penaltyID;
    private String loanID;
    private String penaltyType;
    private String penaltySubType;
    private int daysLate;
    private double amount;
    private String status;
    private String borrowerName;
    private String borrowerID;
    private String bookTitle;

    public Penalty() {}

    public String getPenaltyID() { return penaltyID; }
    public void setPenaltyID(String penaltyID) { this.penaltyID = penaltyID; }
    public String getLoanID() { return loanID; }
    public void setLoanID(String loanID) { this.loanID = loanID; }
    public String getPenaltyType() { return penaltyType; }
    public void setPenaltyType(String penaltyType) { this.penaltyType = penaltyType; }
    public String getPenaltySubType() { return penaltySubType; }
    public void setPenaltySubType(String penaltySubType) { this.penaltySubType = penaltySubType; }
    public int getDaysLate() { return daysLate; }
    public void setDaysLate(int daysLate) { this.daysLate = daysLate; }
    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getBorrowerName() { return borrowerName; }
    public void setBorrowerName(String borrowerName) { this.borrowerName = borrowerName; }
    public String getBorrowerID() { return borrowerID; }
    public void setBorrowerID(String borrowerID) { this.borrowerID = borrowerID; }
    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }
}