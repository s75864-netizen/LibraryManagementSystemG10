<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Penalty — Library System</title>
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
            <a href="${pageContext.request.contextPath}/BookLoanServlet?action=list">🔄 Loans</a>
            <a href="${pageContext.request.contextPath}/PenaltyServlet?action=list" class="active">⚠️ Penalties</a>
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
                <h1>Edit Penalty</h1>
                <p>Penalty Management</p>
            </div>
        </div>
    </div>

    <div class="form-card">
        <div class="form-header">
            <div class="form-header-icon">✏️</div>
            <div>
                <h2>Edit Penalty Record</h2>
                <p>Update penalty details below.</p>
            </div>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/PenaltyServlet">
            <div class="form-body">
                <div class="form-grid">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="penaltyID" value="${penalty.penaltyID}">

                    <div class="form-group">
                        <label>Penalty ID</label>
                        <input type="text" value="${penalty.penaltyID}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Loan ID</label>
                        <input type="text" value="${penalty.loanID}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Borrower</label>
                        <input type="text" value="${penalty.borrowerName}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Book</label>
                        <input type="text" value="${penalty.bookTitle}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Penalty Type <span class="required">*</span></label>
                        <select name="penaltyType" required>
                            <option value="Lewat Pulang" ${penalty.penaltyType == 'Lewat Pulang' ? 'selected' : ''}>Lewat Pulang</option>
                            <option value="Buku Rosak" ${penalty.penaltyType == 'Buku Rosak' ? 'selected' : ''}>Buku Rosak</option>
                            <option value="Buku Hilang" ${penalty.penaltyType == 'Buku Hilang' ? 'selected' : ''}>Buku Hilang</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Sub Type</label>
                        <input type="text" name="penaltySubType" value="${penalty.penaltySubType}" placeholder="e.g. Rosak Teruk">
                    </div>
                    <div class="form-group">
                        <label>Amount (RM) <span class="required">*</span></label>
                        <input type="number" step="0.01" min="0" name="amount" value="${penalty.amount}" required>
                    </div>
                    <div class="form-group">
                        <label>Status <span class="required">*</span></label>
                        <select name="status" required>
                            <option value="Pending" ${penalty.status == 'Pending' ? 'selected' : ''}>Pending</option>
                            <option value="Paid" ${penalty.status == 'Paid' ? 'selected' : ''}>Paid</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">💾 Save Changes</button>
                <a href="${pageContext.request.contextPath}/PenaltyServlet?action=list" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>