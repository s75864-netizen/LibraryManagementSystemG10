package com.library.model;

public class Borrower {
    private String borrowerID;
    private String borrowerName;
    private String ic;
    private String phone;
    private String address;

    public Borrower() {}

    public String getBorrowerID() { return borrowerID; }
    public void setBorrowerID(String borrowerID) { this.borrowerID = borrowerID; }
    public String getBorrowerName() { return borrowerName; }
    public void setBorrowerName(String borrowerName) { this.borrowerName = borrowerName; }
    public String getIc() { return ic; }
    public void setIc(String ic) { this.ic = ic; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
}