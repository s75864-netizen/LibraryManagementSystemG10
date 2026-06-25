package com.library.servlet;

import com.library.dao.*;
import com.library.model.BookLoan;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookLoanServlet")
public class BookLoanServlet extends HttpServlet {

    BookLoanDAO loanDAO = new BookLoanDAO();
    BookDAO bookDAO = new BookDAO();
    BorrowerDAO borrowerDAO = new BorrowerDAO();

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
                request.setAttribute("loans", loanDAO.getAllLoans());
                request.getRequestDispatcher("/loan/loan-list.jsp").forward(request, response);
                break;
            case "add":
                request.setAttribute("nextID", loanDAO.generateNextID());
                request.setAttribute("books", bookDAO.getAllBooks());
                request.setAttribute("borrowers", borrowerDAO.getAllBorrowers());
                request.getRequestDispatcher("/loan/loan-form.jsp").forward(request, response);
                break;
            case "edit":
                BookLoan editLoan = loanDAO.getLoanByID(request.getParameter("loanID"));
                request.setAttribute("loan", editLoan);
                request.setAttribute("books", bookDAO.getAllBooks());
                request.setAttribute("borrowers", borrowerDAO.getAllBorrowers());
                request.getRequestDispatcher("/loan/loan-edit.jsp").forward(request, response);
                break;
            case "return":
                BookLoan loan = loanDAO.getLoanByID(request.getParameter("loanID"));
                if (loan == null) {
                    response.sendRedirect(request.getContextPath() + "/BookLoanServlet?action=list");
                    return;
                }
                request.setAttribute("loan", loan);
                request.getRequestDispatcher("/loan/loan-return.jsp").forward(request, response);
                break;
            case "delete":
                loanDAO.deleteLoan(request.getParameter("loanID"));
                response.sendRedirect(request.getContextPath() + "/BookLoanServlet?action=list");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/BookLoanServlet?action=list");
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

        if ("add".equals(action)) {
            BookLoan loan = new BookLoan();
            loan.setLoanID(request.getParameter("loanID"));
            loan.setBookID(request.getParameter("bookID"));
            loan.setBorrowerID(request.getParameter("borrowerID"));
            loan.setBorrowDate(request.getParameter("borrowDate"));
            loan.setDueDate(request.getParameter("dueDate"));
            loanDAO.addLoan(loan);

        } else if ("edit".equals(action)) {
            BookLoan loan = new BookLoan();
            loan.setLoanID(request.getParameter("loanID"));
            loan.setBookID(request.getParameter("bookID"));
            loan.setBorrowerID(request.getParameter("borrowerID"));
            loan.setBorrowDate(request.getParameter("borrowDate"));
            loan.setDueDate(request.getParameter("dueDate"));
            loanDAO.updateLoan(loan);

        } else if ("return".equals(action)) {
            String loanID = request.getParameter("loanID");
            String returnDate = request.getParameter("returnDate");
            String[] extraPenalties = request.getParameterValues("extraPenalty");
            loanDAO.returnBook(loanID, returnDate, extraPenalties);
        }

        response.sendRedirect(request.getContextPath() + "/BookLoanServlet?action=list");
    }
}