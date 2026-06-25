package com.library.dao;

import com.library.model.BookLoan;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookLoanDAO {

    public List<BookLoan> getAllLoans() {
        List<BookLoan> list = new ArrayList<>();
        String sql = "SELECT bl.*, b.title AS bookTitle, b.price AS bookPrice, br.borrowerName " +
                     "FROM book_loan bl " +
                     "JOIN book b ON bl.bookID = b.bookID " +
                     "JOIN borrower br ON bl.borrowerID = br.borrowerID " +
                     "ORDER BY bl.loanID";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) { list.add(mapLoan(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public BookLoan getLoanByID(String loanID) {
        String sql = "SELECT bl.*, b.title AS bookTitle, b.price AS bookPrice, br.borrowerName " +
                     "FROM book_loan bl " +
                     "JOIN book b ON bl.bookID = b.bookID " +
                     "JOIN borrower br ON bl.borrowerID = br.borrowerID " +
                     "WHERE bl.loanID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, loanID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapLoan(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    private BookLoan mapLoan(ResultSet rs) throws SQLException {
        BookLoan loan = new BookLoan();
        loan.setLoanID(rs.getString("loanID"));
        loan.setBookID(rs.getString("bookID"));
        loan.setBorrowerID(rs.getString("borrowerID"));
        loan.setBorrowDate(rs.getString("borrowDate"));
        loan.setDueDate(rs.getString("dueDate"));
        loan.setReturnDate(rs.getString("returnDate"));
        loan.setBookTitle(rs.getString("bookTitle"));
        loan.setBookPrice(rs.getDouble("bookPrice"));
        loan.setBorrowerName(rs.getString("borrowerName"));
        return loan;
    }

    public String generateNextID() {
        String sql = "SELECT loanID FROM book_loan ORDER BY loanID DESC LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                int num = Integer.parseInt(rs.getString("loanID").replace("LN-", "")) + 1;
                return String.format("LN-%04d", num);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return "LN-0001";
    }

    public boolean addLoan(BookLoan loan) {
        String sql = "INSERT INTO book_loan (loanID, bookID, borrowerID, borrowDate, dueDate) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, loan.getLoanID());
            ps.setString(2, loan.getBookID());
            ps.setString(3, loan.getBorrowerID());
            ps.setString(4, loan.getBorrowDate());
            ps.setString(5, loan.getDueDate());
            boolean ok = ps.executeUpdate() > 0;
            if (ok) updateBookStatus(loan.getBookID(), "Borrowed", conn);
            return ok;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean returnBook(String loanID, String returnDate, String[] extraPenalties) {
        String checkSql = "SELECT dueDate, bookID FROM book_loan WHERE loanID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
            checkPs.setString(1, loanID);
            ResultSet rs = checkPs.executeQuery();
            if (rs.next()) {
                String dueDate = rs.getString("dueDate");
                String bookID = rs.getString("bookID");

                // Update return date
                PreparedStatement updatePs = conn.prepareStatement(
                    "UPDATE book_loan SET returnDate = ? WHERE loanID = ?");
                updatePs.setString(1, returnDate);
                updatePs.setString(2, loanID);
                updatePs.executeUpdate();

                // Update book status
                updateBookStatus(bookID, "Available", conn);

                PenaltyDAO penaltyDAO = new PenaltyDAO();

                // Auto late penalty
                java.time.LocalDate due = java.time.LocalDate.parse(dueDate);
                java.time.LocalDate ret = java.time.LocalDate.parse(returnDate);
                if (ret.isAfter(due)) {
                    int daysLate = (int) java.time.temporal.ChronoUnit.DAYS.between(due, ret);
                    double amount = daysLate * 1.00;
                    penaltyDAO.autoGenerateLateReturnPenalty(loanID, daysLate, amount, conn);
                }

                // Extra penalties ticked by admin
                if (extraPenalties != null) {
                    for (String ep : extraPenalties) {
                        double amount = 0;
                        String penaltyType = "Buku Rosak";
                        switch (ep) {
                            case "Rosak Teruk":
                                amount = 10.00;
                                break;
                            case "Rosak Sederhana":
                                amount = 5.00;
                                break;
                            case "Rosak Sikit":
                                amount = 3.00;
                                break;
                            case "Buku Hilang":
                                penaltyType = "Buku Hilang";
                                PreparedStatement pricePs = conn.prepareStatement(
                                    "SELECT price FROM book WHERE bookID = ?");
                                pricePs.setString(1, bookID);
                                ResultSet priceRs = pricePs.executeQuery();
                                if (priceRs.next()) amount = priceRs.getDouble("price");
                                break;
                        }
                        if (amount > 0) {
                            penaltyDAO.addExtraPenalty(loanID, penaltyType, ep, amount, conn);
                        }
                    }
                }
                return true;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private void updateBookStatus(String bookID, String status, Connection conn) throws SQLException {
        PreparedStatement ps = conn.prepareStatement(
            "UPDATE book SET status = ? WHERE bookID = ?");
        ps.setString(1, status);
        ps.setString(2, bookID);
        ps.executeUpdate();
    }

    public boolean deleteLoan(String loanID) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            // 1. Get bookID and returnDate so we can restore book status if needed
            PreparedStatement check = conn.prepareStatement(
                "SELECT bookID, returnDate FROM book_loan WHERE loanID = ?");
            check.setString(1, loanID);
            ResultSet rs = check.executeQuery();
            String bookID = null;
            boolean wasActive = false;
            if (rs.next()) {
                bookID = rs.getString("bookID");
                wasActive = (rs.getString("returnDate") == null);
            }
            // 2. Delete related penalties first
            PreparedStatement ps1 = conn.prepareStatement(
                "DELETE FROM penalty WHERE loanID = ?");
            ps1.setString(1, loanID);
            ps1.executeUpdate();
            // 3. Delete the loan
            PreparedStatement ps2 = conn.prepareStatement(
                "DELETE FROM book_loan WHERE loanID = ?");
            ps2.setString(1, loanID);
            boolean ok = ps2.executeUpdate() > 0;
            // 4. If loan was still active, restore book to Available
            if (ok && wasActive && bookID != null) {
                PreparedStatement ps3 = conn.prepareStatement(
                    "UPDATE book SET status = 'Available' WHERE bookID = ?");
                ps3.setString(1, bookID);
                ps3.executeUpdate();
            }
            conn.commit();
            return ok;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateLoan(BookLoan loan) {
    String sql = "UPDATE book_loan SET bookID=?, borrowerID=?, borrowDate=?, dueDate=? WHERE loanID=?";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, loan.getBookID());
        ps.setString(2, loan.getBorrowerID());
        ps.setString(3, loan.getBorrowDate());
        ps.setString(4, loan.getDueDate());
        ps.setString(5, loan.getLoanID());
        return ps.executeUpdate() > 0;
    } catch (SQLException e) { e.printStackTrace(); }
    return false;
}
}  