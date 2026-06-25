package com.library.dao;

import com.library.model.Penalty;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PenaltyDAO {

    public List<Penalty> getAllPenalties() {
        List<Penalty> list = new ArrayList<>();
        String sql = "SELECT p.*, br.borrowerName, bl.borrowerID, bk.title AS bookTitle " +
                     "FROM penalty p " +
                     "JOIN book_loan bl ON p.loanID = bl.loanID " +
                     "JOIN borrower br ON bl.borrowerID = br.borrowerID " +
                     "JOIN book bk ON bl.bookID = bk.bookID " +
                     "ORDER BY p.penaltyID";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) { list.add(mapPenalty(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Penalty getPenaltyByID(String penaltyID) {
        String sql = "SELECT p.*, br.borrowerName, bl.borrowerID, bk.title AS bookTitle " +
                     "FROM penalty p " +
                     "JOIN book_loan bl ON p.loanID = bl.loanID " +
                     "JOIN borrower br ON bl.borrowerID = br.borrowerID " +
                     "JOIN book bk ON bl.bookID = bk.bookID " +
                     "WHERE p.penaltyID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, penaltyID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapPenalty(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    private Penalty mapPenalty(ResultSet rs) throws SQLException {
        Penalty p = new Penalty();
        p.setPenaltyID(rs.getString("penaltyID"));
        p.setLoanID(rs.getString("loanID"));
        p.setPenaltyType(rs.getString("penaltyType"));
        p.setPenaltySubType(rs.getString("penaltySubType"));
        p.setDaysLate(rs.getInt("daysLate"));
        p.setAmount(rs.getDouble("amount"));
        p.setStatus(rs.getString("status"));
        p.setBorrowerName(rs.getString("borrowerName"));
        p.setBorrowerID(rs.getString("borrowerID"));
        p.setBookTitle(rs.getString("bookTitle"));
        return p;
    }

    public String generateNextID(Connection conn) throws SQLException {
        String sql = "SELECT penaltyID FROM penalty ORDER BY penaltyID DESC LIMIT 1";
        ResultSet rs = conn.createStatement().executeQuery(sql);
        if (rs.next()) {
            int num = Integer.parseInt(rs.getString("penaltyID").replace("PN-", "")) + 1;
            return String.format("PN-%04d", num);
        }
        return "PN-0001";
    }

    public void autoGenerateLateReturnPenalty(String loanID, int daysLate,
            double amount, Connection conn) throws SQLException {
        String penaltyID = generateNextID(conn);
        String sql = "INSERT INTO penalty VALUES (?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, penaltyID);
        ps.setString(2, loanID);
        ps.setString(3, "Lewat Pulang");
        ps.setString(4, daysLate + " hari lewat");
        ps.setInt(5, daysLate);
        ps.setDouble(6, amount);
        ps.setString(7, "Pending");
        ps.executeUpdate();
    }

    public void addExtraPenalty(String loanID, String penaltyType,
            String subType, double amount, Connection conn) throws SQLException {
        String penaltyID = generateNextID(conn);
        String sql = "INSERT INTO penalty VALUES (?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, penaltyID);
        ps.setString(2, loanID);
        ps.setString(3, penaltyType);
        ps.setString(4, subType);
        ps.setInt(5, 0);
        ps.setDouble(6, amount);
        ps.setString(7, "Pending");
        ps.executeUpdate();
    }

    public boolean addManualPenalty(Penalty penalty) {
        String sql = "INSERT INTO penalty (penaltyID, loanID, penaltyType, " +
                     "penaltySubType, daysLate, amount, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, generateNextID(conn));
            ps.setString(2, penalty.getLoanID());
            ps.setString(3, penalty.getPenaltyType());
            ps.setString(4, penalty.getPenaltySubType());
            ps.setInt(5, 0);
            ps.setDouble(6, penalty.getAmount());
            ps.setString(7, "Pending");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updatePenaltyStatus(String penaltyID, String status) {
        String sql = "UPDATE penalty SET status = ? WHERE penaltyID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, penaltyID);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deletePenalty(String penaltyID) {
        String sql = "DELETE FROM penalty WHERE penaltyID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, penaltyID);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
 
    public boolean updatePenalty(Penalty penalty) {
    String sql = "UPDATE penalty SET penaltyType=?, penaltySubType=?, amount=?, status=? WHERE penaltyID=?";
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, penalty.getPenaltyType());
        ps.setString(2, penalty.getPenaltySubType());
        ps.setDouble(3, penalty.getAmount());
        ps.setString(4, penalty.getStatus());
        ps.setString(5, penalty.getPenaltyID());
        return ps.executeUpdate() > 0;
    } catch (SQLException e) { e.printStackTrace(); }
    return false;
}

}  

