<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>New Loan — Library System</title>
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
            <div class="page-icon-badge">📋</div>
            <div>
                <h1>Create New Loan</h1>
                <p>Book Loan Management</p>
            </div>
        </div>
    </div>

    <div class="form-card">
        <div class="form-header">
            <div class="form-header-icon">📋</div>
            <div>
                <h2>New Borrow Record</h2>
                <p>Only available books can be selected.</p>
            </div>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/BookLoanServlet">
            <div class="form-body">
                <div class="form-grid">
                    <input type="hidden" name="action" value="add">

                    <div class="form-group">
                        <label>Loan ID</label>
                        <input type="text" name="loanID" value="${nextID}" readonly>
                    </div>

                    <div class="form-group">
                        <label>Select Book <span class="required">*</span></label>
                        <select name="bookID" required>
                            <option value="">-- Available Books --</option>
                            <c:forEach var="book" items="${books}">
                                <c:if test="${book.status == 'Available'}">
                                    <option value="${book.bookID}">${book.bookID} — ${book.title}</option>
                                </c:if>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group full">
                        <label>Select Borrower <span class="required">*</span></label>
                        <select name="borrowerID" required>
                            <option value="">-- Select Borrower --</option>
                            <c:forEach var="b" items="${borrowers}">
                                <option value="${b.borrowerID}">${b.borrowerID} — ${b.borrowerName} (${b.ic})</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Borrow Date <span class="required">*</span></label>
                        <input type="date" name="borrowDate" id="borrowDate" required>
                        <div class="form-hint">⚠️ Cannot select past dates</div>
                    </div>

                    <div class="form-group">
                        <label>Due Date <span class="required">*</span></label>
                        <input type="date" name="dueDate" id="dueDate" required>
                        <div class="form-hint">⚠️ Must be after borrow date</div>
                    </div>
                </div>
            </div>
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">💾 Create Loan</button>
                <a href="${pageContext.request.contextPath}/BookLoanServlet?action=list" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>

<script>
    const today = new Date().toISOString().split('T')[0];
    const borrowDate = document.getElementById('borrowDate');
    const dueDate = document.getElementById('dueDate');

    borrowDate.setAttribute('min', today);
    borrowDate.value = today;

    borrowDate.addEventListener('change', function() {
        dueDate.setAttribute('min', this.value);
        if (dueDate.value && dueDate.value <= this.value) dueDate.value = '';
    });

    dueDate.setAttribute('min', today);
</script>
</body>
</html>