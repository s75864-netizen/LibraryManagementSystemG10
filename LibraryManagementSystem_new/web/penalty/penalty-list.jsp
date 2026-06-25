<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Penalties — Library System</title>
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
            <div class="page-icon-badge">⚠️</div>
            <div>
                <h1>Penalty Management</h1>
                <p>${penalties.size()} penalty records • RM 1.00/day late fee</p>
            </div>
        </div>
           </div>

    <div class="section-card">
        <c:choose>
            <c:when test="${empty penalties}">
                <div class="empty-state">
                    <div class="empty-icon">✅</div>
                    <h3>No penalties!</h3>
                    <p>All books returned on time. Great job!</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="record-list">
                    <c:forEach var="pen" items="${penalties}">
                        <div class="record-row">
                            <div class="record-avatar penalty">⚠️</div>
                            <div class="record-main">
                                <div class="record-title">${pen.bookTitle}</div>
                                <div class="record-subtitle">${pen.borrowerName} • ${pen.penaltySubType}</div>
                            </div>
                            <div class="record-meta">
                                <div class="record-meta-item">
                                    <div class="meta-label">Type</div>
                                    <span class="badge ${pen.penaltyType == 'Lewat Pulang' ? 'badge-borrowed' : pen.penaltyType == 'Buku Rosak' ? 'badge-active' : 'badge-pending'}">
                                        ${pen.penaltyType}
                                    </span>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Days Late</div>
                                    <div class="meta-value">
                                        <c:if test="${pen.daysLate > 0}">${pen.daysLate} hari</c:if>
                                        <c:if test="${pen.daysLate == 0}">—</c:if>
                                    </div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Amount</div>
                                    <div class="meta-value">RM ${pen.amount}</div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Status</div>
                                    <span class="badge ${pen.status == 'Paid' ? 'badge-paid' : 'badge-pending'}">${pen.status}</span>
                                </div>
                                <span class="record-id">${pen.penaltyID}</span>
                            </div>
                            <div class="record-actions">
                                <c:if test="${pen.status == 'Pending'}">
                                    <a href="${pageContext.request.contextPath}/PenaltyServlet?action=markPaid&penaltyID=${pen.penaltyID}" class="btn btn-success btn-icon" title="Mark Paid" onclick="return confirm('Mark as Paid?')">✅</a>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/PenaltyServlet?action=edit&penaltyID=${pen.penaltyID}" class="btn btn-secondary btn-icon" title="Edit">✏️</a>
                                <a href="${pageContext.request.contextPath}/PenaltyServlet?action=delete&penaltyID=${pen.penaltyID}" class="btn btn-danger btn-icon" title="Delete" onclick="return confirm('Delete penalty?')">🗑️</a>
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