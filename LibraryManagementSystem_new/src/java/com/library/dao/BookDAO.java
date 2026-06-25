package com.library.dao;

import com.library.model.Book;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {

    public List<Book> getAllBooks() {
        List<Book> books = new ArrayList<>();
        String sql = "SELECT * FROM book ORDER BY bookID";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) { books.add(mapBook(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return books;
    }

    public Book getBookByID(String bookID) {
        String sql = "SELECT * FROM book WHERE bookID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bookID);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapBook(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    private Book mapBook(ResultSet rs) throws SQLException {
        Book b = new Book();
        b.setBookID(rs.getString("bookID"));
        b.setIsbn(rs.getString("isbn"));
        b.setTitle(rs.getString("title"));
        b.setAuthor(rs.getString("author"));
        b.setPublisher(rs.getString("publisher"));
        b.setGenre(rs.getString("genre"));
        b.setPrice(rs.getDouble("price"));
        b.setStatus(rs.getString("status"));
        return b;
    }

    public String generateNextID() {
        String sql = "SELECT bookID FROM book ORDER BY bookID DESC LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                int num = Integer.parseInt(rs.getString("bookID").replace("BK-", "")) + 1;
                return String.format("BK-%04d", num);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return "BK-0001";
    }

    public boolean addBook(Book book) {
        String sql = "INSERT INTO book (bookID, isbn, title, author, publisher, genre, price, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, book.getBookID());
            ps.setString(2, book.getIsbn());
            ps.setString(3, book.getTitle());
            ps.setString(4, book.getAuthor());
            ps.setString(5, book.getPublisher());
            ps.setString(6, book.getGenre());
            ps.setDouble(7, book.getPrice());
            ps.setString(8, "Available");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean updateBook(Book book) {
        String sql = "UPDATE book SET isbn=?, title=?, author=?, publisher=?, genre=?, price=? " +
                     "WHERE bookID=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, book.getIsbn());
            ps.setString(2, book.getTitle());
            ps.setString(3, book.getAuthor());
            ps.setString(4, book.getPublisher());
            ps.setString(5, book.getGenre());
            ps.setDouble(6, book.getPrice());
            ps.setString(7, book.getBookID());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean deleteBook(String bookID) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            // 1. Delete penalties linked to loans of this book
            PreparedStatement ps1 = conn.prepareStatement(
                "DELETE FROM penalty WHERE loanID IN (SELECT loanID FROM book_loan WHERE bookID = ?)");
            ps1.setString(1, bookID);
            ps1.executeUpdate();
            // 2. Delete loans of this book
            PreparedStatement ps2 = conn.prepareStatement(
                "DELETE FROM book_loan WHERE bookID = ?");
            ps2.setString(1, bookID);
            ps2.executeUpdate();
            // 3. Delete the book
            PreparedStatement ps3 = conn.prepareStatement(
                "DELETE FROM book WHERE bookID = ?");
            ps3.setString(1, bookID);
            boolean ok = ps3.executeUpdate() > 0;
            conn.commit();
            return ok;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}