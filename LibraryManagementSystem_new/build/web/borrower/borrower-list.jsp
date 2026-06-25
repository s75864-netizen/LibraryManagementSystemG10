<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Borrowers — Library System</title>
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
            <a href="${pageContext.request.contextPath}/BorrowerServlet?action=list" class="active">👤 Borrowers</a>
            <a href="${pageContext.request.contextPath}/BookLoanServlet?action=list">🔄 Loans</a>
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
            <div class="page-icon-badge">👤</div>
            <div>
                <h1>Borrower Management</h1>
                <p>${borrowers.size()} registered borrowers</p>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/BorrowerServlet?action=add" class="btn btn-primary">➕ Add Borrower</a>
    </div>

    <c:if test="${not empty sessionScope.errorMsg}">
        <div class="alert-error">⚠️ ${sessionScope.errorMsg}</div>
        <c:remove var="errorMsg" scope="session" />
    </c:if>

    <div class="section-card">
        <c:choose>
            <c:when test="${empty borrowers}">
                <div class="empty-state">
                    <div class="empty-icon">👤</div>
                    <h3>No borrowers yet</h3>
                    <p>Add your first borrower to get started.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="record-list">
                    <c:forEach var="b" items="${borrowers}">
                        <div class="record-row">
                            <div class="record-avatar person">${b.borrowerName.substring(0,1)}</div>
                            <div class="record-main">
                                <div class="record-title">${b.borrowerName}</div>
                                <div class="record-subtitle">${b.ic} • ${b.phone}</div>
                            </div>
                            <div class="record-meta">
                                <div class="record-meta-item" style="min-width:180px;text-align:left">
                                    <div class="meta-label">Address</div>
                                    <div class="meta-value" style="font-weight:500;font-size:11.5px">${b.address}</div>
                                </div>
                                <span class="record-id">${b.borrowerID}</span>
                            </div>
                            <div class="record-actions">
                                <a href="${pageContext.request.contextPath}/BorrowerServlet?action=edit&borrowerID=${b.borrowerID}" class="btn btn-secondary btn-icon" title="Edit">✏️</a>
                                <a href="${pageContext.request.contextPath}/BorrowerServlet?action=delete&borrowerID=${b.borrowerID}" class="btn btn-danger btn-icon" title="Delete" onclick="return confirm('Delete this borrower?')">🗑️</a>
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