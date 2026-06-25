package com.library.servlet;

import com.library.dao.*;
import com.library.model.*;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PenaltyServlet")
public class PenaltyServlet extends HttpServlet {

    PenaltyDAO penaltyDAO = new PenaltyDAO();
    BookLoanDAO loanDAO = new BookLoanDAO();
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
                request.setAttribute("penalties", penaltyDAO.getAllPenalties());
                request.getRequestDispatcher("/penalty/penalty-list.jsp").forward(request, response);
                break;
            case "add":
                request.setAttribute("loans", loanDAO.getAllLoans());
                request.setAttribute("books", bookDAO.getAllBooks());
                request.getRequestDispatcher("/penalty/penalty-form.jsp").forward(request, response);
                break;
            case "edit":
                Penalty penalty = penaltyDAO.getPenaltyByID(request.getParameter("penaltyID"));
                request.setAttribute("penalty", penalty);
                request.getRequestDispatcher("/penalty/penalty-edit.jsp").forward(request, response);
                break;
            case "markPaid":
                penaltyDAO.updatePenaltyStatus(request.getParameter("penaltyID"), "Paid");
                response.sendRedirect(request.getContextPath() + "/PenaltyServlet?action=list");
                break;
            case "delete":
                penaltyDAO.deletePenalty(request.getParameter("penaltyID"));
                response.sendRedirect(request.getContextPath() + "/PenaltyServlet?action=list");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/PenaltyServlet?action=list");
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
            Penalty p = new Penalty();
            p.setLoanID(request.getParameter("loanID"));
            p.setPenaltyType(request.getParameter("penaltyType"));
            p.setPenaltySubType(request.getParameter("penaltySubType"));
            String amountStr = request.getParameter("amount");
            p.setAmount(amountStr != null && !amountStr.isEmpty() ? Double.parseDouble(amountStr) : 0);
            penaltyDAO.addManualPenalty(p);

        } else if ("edit".equals(action)) {
            Penalty p = new Penalty();
            p.setPenaltyID(request.getParameter("penaltyID"));
            p.setPenaltyType(request.getParameter("penaltyType"));
            p.setPenaltySubType(request.getParameter("penaltySubType"));
            p.setAmount(Double.parseDouble(request.getParameter("amount")));
            p.setStatus(request.getParameter("status"));
            penaltyDAO.updatePenalty(p);
        }

        response.sendRedirect(request.getContextPath() + "/PenaltyServlet?action=list");
    }
}