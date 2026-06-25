<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Books — Library System</title>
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
            <a href="${pageContext.request.contextPath}/BookServlet?action=list" class="active">📖 Books</a>
            <a href="${pageContext.request.contextPath}/BorrowerServlet?action=list">👤 Borrowers</a>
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
            <div class="page-icon-badge">📖</div>
            <div>
                <h1>Book Management</h1>
                <p>${books.size()} books in your collection</p>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/BookServlet?action=add" class="btn btn-primary">➕ Add Book</a>
    </div>

    <div class="section-card">
        <c:choose>
            <c:when test="${empty books}">
                <div class="empty-state">
                    <div class="empty-icon">📚</div>
                    <h3>No books yet</h3>
                    <p>Add your first book to get started.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="record-list">
                    <c:forEach var="book" items="${books}">
                        <div class="record-row">
                            <div class="record-avatar book">📘</div>
                            <div class="record-main">
                                <div class="record-title">${book.title}</div>
                                <div class="record-subtitle">${book.author} • ${book.publisher}</div>
                            </div>
                            <div class="record-meta">
                                <div class="record-meta-item">
                                    <div class="meta-label">Genre</div>
                                    <div class="meta-value">${book.genre}</div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Price</div>
                                    <div class="meta-value">RM ${book.price}</div>
                                </div>
                                <div class="record-meta-item">
                                    <div class="meta-label">Status</div>
                                    <span class="badge ${book.status == 'Available' ? 'badge-available' : 'badge-borrowed'}">${book.status}</span>
                                </div>
                                <span class="record-id">${book.bookID}</span>
                            </div>
                            <div class="record-actions">
                                <a href="${pageContext.request.contextPath}/BookServlet?action=edit&bookID=${book.bookID}" class="btn btn-secondary btn-icon" title="Edit">✏️</a>
                                <a href="${pageContext.request.contextPath}/BookServlet?action=delete&bookID=${book.bookID}" class="btn btn-danger btn-icon" title="Delete" onclick="return confirm('Delete this book?')">🗑️</a>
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