<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Loans — Library System</title>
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
            <div class="page-icon-badge">🔄</div>
            <div>
                <h1>Book Loan Management</h1>
                <p>${loans.size()} loan records total</p>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/BookLoanServlet?action=add" class="btn btn-primary">➕ New Loan</a>
    </div>

    <div class="section-card">
        <c:choose>
            <c:when test="${empty loans}">
                <div class="empty-state">
                    <div class="empty-icon">🔄</div>
                    <h3>No loan records yet</h3>
                    <p>Create a new loan to get started.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="record-list">
                    <c:forEach var="loan" items="${loans}">
                        <div class="record-row">
                            <div class="record-avatar loan">📋</div>
                            <div class="record-main">
                                <div class="record-title">${loan.bookTitle}</div>
                                <div class="record-subtitle">${loan.borrowerName} • ${loan.bookID}</div>
                            </div>
                            <div class="record-meta">
                                <div class="record-meta-item">
                                    <div class="meta-label">Borrowed</div>
                                    <div class="meta-value">${loan.borrowDate}</div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Due</div>
                                    <div class="meta-value">${loan.dueDate}</div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Returned</div>
                                    <div class="meta-value">${empty loan.returnDate ? '—' : loan.returnDate}</div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Status</div>
                                    <span class="badge ${empty loan.returnDate ? 'badge-borrowed' : 'badge-returned'}">
                                        ${empty loan.returnDate ? 'Active' : 'Returned'}
                                    </span>
                                </div>
                                <span class="record-id">${loan.loanID}</span>
                            </div>
                            <div class="record-actions">
                                <c:if test="${empty loan.returnDate}">
                                    <a href="${pageContext.request.contextPath}/BookLoanServlet?action=return&loanID=${loan.loanID}" class="btn btn-warning btn-icon" title="Return">↩️</a>
                                    <a href="${pageContext.request.contextPath}/BookLoanServlet?action=edit&loanID=${loan.loanID}" class="btn btn-secondary btn-icon" title="Edit">✏️</a>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/BookLoanServlet?action=delete&loanID=${loan.loanID}" class="btn btn-danger btn-icon" title="Delete" onclick="return confirm('Delete this loan record?')">🗑️</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>