package com.library.servlet;

import com.library.dao.BorrowerDAO;
import com.library.model.Borrower;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BorrowerServlet")
public class BorrowerServlet extends HttpServlet {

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
                List<Borrower> borrowers = borrowerDAO.getAllBorrowers();
                request.setAttribute("borrowers", borrowers);
                request.getRequestDispatcher("/borrower/borrower-list.jsp").forward(request, response);
                break;
            case "add":
                request.setAttribute("nextID", borrowerDAO.generateNextID());
                request.getRequestDispatcher("/borrower/borrower-form.jsp").forward(request, response);
                break;
            case "edit":
                Borrower b = borrowerDAO.getBorrowerByID(request.getParameter("borrowerID"));
                request.setAttribute("borrower", b);
                request.getRequestDispatcher("/borrower/borrower-form.jsp").forward(request, response);
                break;
            case "delete":
                String delID = request.getParameter("borrowerID");
                boolean deleted = borrowerDAO.deleteBorrower(delID);
                if (!deleted) {
                    request.getSession().setAttribute("errorMsg",
                        "Cannot delete this borrower: they still have a book on loan that has not been returned, or an unpaid penalty.");
                }
                response.sendRedirect(request.getContextPath() + "/BorrowerServlet?action=list");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/BorrowerServlet?action=list");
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

        Borrower b = new Borrower();
        b.setBorrowerID(request.getParameter("borrowerID"));
        b.setBorrowerName(request.getParameter("borrowerName"));
        b.setIc(request.getParameter("ic"));
        b.setPhone(request.getParameter("phone"));
        b.setAddress(request.getParameter("address"));

        if ("add".equals(action)) {
            borrowerDAO.addBorrower(b);
        } else if ("edit".equals(action)) {
            borrowerDAO.updateBorrower(b);
        }
        response.sendRedirect(request.getContextPath() + "/BorrowerServlet?action=list");
    }
}