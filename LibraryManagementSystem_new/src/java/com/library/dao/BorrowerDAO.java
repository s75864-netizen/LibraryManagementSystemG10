package com.library.dao;

import com.library.model.Borrower;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BorrowerDAO {

    public List<Borrower> getAllBorrowers() {
        List<Borrower> list = new ArrayList<>();
        String sql = "SELECT * FROM borrower ORDER BY borrowerID";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) { list.add(mapBorrower(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Borrower getBorrowerByID(String id) {
        String sql = "SELECT * FROM borrower WHERE borrowerID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapBorrower(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    private Borrower mapBorrower(ResultSet rs) throws SQLException {
        Borrower b = new Borrower();
        b.setBorrowerID(rs.getString("borrowerID"));
        b.setBorrowerName(rs.getString("borrowerName"));
        b.setIc(rs.getString("ic"));
        b.setPhone(rs.getString("phone"));
        b.setAddress(rs.getString("address"));
        return b;
    }

    public String generateNextID() {
        String sql = "SELECT borrowerID FROM borrower ORDER BY borrowerID DESC LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                int num = Integer.parseInt(rs.getString("borrowerID").replace("USR-", "")) + 1;
                return String.format("USR-%04d", num);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return "USR-0001";
    }

    public boolean addBorrower(Borrower b) {
        String sql = "INSERT INTO borrower VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getBorrowerID());
            ps.setString(2, b.getBorrowerName());
            ps.setString(3, b.getIc());
            ps.setString(4, b.getPhone());
            ps.setString(5, b.getAddress());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateBorrower(Borrower b) {
        String sql = "UPDATE borrower SET borrowerName=?, ic=?, phone=?, address=? WHERE borrowerID=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getBorrowerName());
            ps.setString(2, b.getIc());
            ps.setString(3, b.getPhone());
            ps.setString(4, b.getAddress());
            ps.setString(5, b.getBorrowerID());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // Returns true if this borrower has at least one loan not yet returned.
    public boolean hasUnreturnedLoan(String id) {
        String sql = "SELECT COUNT(*) FROM book_loan WHERE borrowerID = ? AND returnDate IS NULL";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    // Returns true if this borrower has at least one unpaid penalty.
    public boolean hasUnpaidPenalty(String id) {
        String sql = "SELECT COUNT(*) FROM penalty WHERE status <> 'Paid' AND loanID IN " +
                     "(SELECT loanID FROM book_loan WHERE borrowerID = ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1) > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteBorrower(String id) {
        // Block delete if borrower still has a book not returned, or an unpaid penalty.
        if (hasUnreturnedLoan(id) || hasUnpaidPenalty(id)) {
            return false;
        }
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            // 1. Delete penalties linked to loans of this borrower (only reaches here if all are already Paid)
            PreparedStatement ps1 = conn.prepareStatement(
                "DELETE FROM penalty WHERE loanID IN (SELECT loanID FROM book_loan WHERE borrowerID = ?)");
            ps1.setString(1, id);
            ps1.executeUpdate();
            // 2. Delete loans of this borrower (only reaches here if all are already returned)
            PreparedStatement ps2 = conn.prepareStatement(
                "DELETE FROM book_loan WHERE borrowerID = ?");
            ps2.setString(1, id);
            ps2.executeUpdate();
            // 3. Delete the borrower
            PreparedStatement ps3 = conn.prepareStatement(
                "DELETE FROM borrower WHERE borrowerID = ?");
            ps3.setString(1, id);
            boolean ok = ps3.executeUpdate() > 0;
            conn.commit();
            return ok;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}