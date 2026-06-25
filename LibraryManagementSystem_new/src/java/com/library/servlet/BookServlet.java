package com.library.servlet;

import com.library.dao.BookDAO;
import com.library.model.Book;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {

    BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "list":
                List<Book> books = bookDAO.getAllBooks();
                request.setAttribute("books", books);
                request.getRequestDispatcher("/book/book-list.jsp").forward(request, response);
                break;
            case "add":
                request.setAttribute("nextID", bookDAO.generateNextID());
                request.getRequestDispatcher("/book/book-form.jsp").forward(request, response);
                break;
            case "edit":
                Book book = bookDAO.getBookByID(request.getParameter("bookID"));
                request.setAttribute("book", book);
                request.getRequestDispatcher("/book/book-form.jsp").forward(request, response);
                break;
            case "delete":
                bookDAO.deleteBook(request.getParameter("bookID"));
                response.sendRedirect(request.getContextPath() + "/BookServlet?action=list");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/BookServlet?action=list");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        Book book = new Book();
        book.setBookID(request.getParameter("bookID"));
        book.setIsbn(request.getParameter("isbn"));
        book.setTitle(request.getParameter("title"));
        book.setAuthor(request.getParameter("author"));
        book.setPublisher(request.getParameter("publisher"));
        book.setGenre(request.getParameter("genre"));

        // Read price safely
        String priceStr = request.getParameter("price");
        if (priceStr != null && !priceStr.trim().isEmpty()) {
            try {
                book.setPrice(Double.parseDouble(priceStr));
            } catch (NumberFormatException e) {
                book.setPrice(0.00);
            }
        } else {
            book.setPrice(0.00);
        }

        if ("add".equals(action)) {
            bookDAO.addBook(book);
        } else if ("edit".equals(action)) {
            bookDAO.updateBook(book);
        }
        response.sendRedirect(request.getContextPath() + "/BookServlet?action=list");
    }
}