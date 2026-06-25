<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Loan — Library System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<nav class="topnav">
    <div class="topnav-left">
        <a href="${pageContext.request.contextPath}/index.jsp" class="brand">
            <div class="brand-icon">📚</div>
            <div class="brand-text">Library System<small>UMT Admin Panel</small></div>
        </a>
        <div class="topnav-links">
            <a href="${pageContext.request.contextPath}/index.jsp">🏠 Dashboard</a>
            <a href="${pageContext.request.contextPath}/BookServlet?action=list">📖 Books</a>
            <a href="${pageContext.request.contextPath}/BorrowerServlet?action=list">👤 Borrowers</a>
            <a href="${pageContext.request.contextPath}/BookLoanServlet?action=list" class="active">🔄 Loans</a>
            <a href="${pageContext.request.contextPath}/PenaltyServlet?action=list">⚠️ Penalties</a>
        </div>
    </div>
    <div class="topnav-right">
        <div class="profile-pill">
            <div class="profile-avatar">A</div>
            <span>${sessionScope.admin.username}</span>
        </div>
        <a href="${pageContext.request.contextPath}/LoginServlet?action=logout" class="logout-icon-btn">🚪</a>
    </div>
</nav>

<div class="page-wrap">
    <div class="page-header">
        <div class="page-header-left">
            <div class="page-icon-badge">✏️</div>
            <div>
                <h1>Edit Loan Record</h1>
                <p>Book Loan Management</p>
            </div>
        </div>
    </div>

    <div class="form-card">
        <div class="form-header">
            <div class="form-header-icon">✏️</div>
            <div>
                <h2>Edit Loan Details</h2>
                <p>Update the loan record information below.</p>
            </div>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/BookLoanServlet">
            <div class="form-body">
                <div class="form-grid">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="loanID" value="${loan.loanID}">

                    <div class="form-group">
                        <label>Loan ID</label>
                        <input type="text" value="${loan.loanID}" readonly>
                    </div>

                    <div class="form-group">
                        <label>Select Book <span class="required">*</span></label>
                        <select name="bookID" required>
                            <option value="">-- Select Book --</option>
                            <c:forEach var="book" items="${books}">
                                <option value="${book.bookID}" ${book.bookID == loan.bookID ? 'selected' : ''}>
                                    ${book.bookID} — ${book.title}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group full">
                        <label>Select Borrower <span class="required">*</span></label>
                        <select name="borrowerID" required>
                            <option value="">-- Select Borrower --</option>
                            <c:forEach var="b" items="${borrowers}">
                                <option value="${b.borrowerID}" ${b.borrowerID == loan.borrowerID ? 'selected' : ''}>
                                    ${b.borrowerID} — ${b.borrowerName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Borrow Date <span class="required">*</span></label>
                        <input type="date" name="borrowDate" value="${loan.borrowDate}" required>
                    </div>

                    <div class="form-group">
                        <label>Due Date <span class="required">*</span></label>
                        <input type="date" name="dueDate" value="${loan.dueDate}" required>
                    </div>
                </div>
            </div>
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">💾 Save Changes</button>
                <a href="${pageContext.request.contextPath}/BookLoanServlet?action=list" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>