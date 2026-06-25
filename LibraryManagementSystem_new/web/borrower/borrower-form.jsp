<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Borrower Form — Library System</title>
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
            <div class="page-icon-badge">${empty borrower ? '➕' : '✏️'}</div>
            <div>
                <h1>${empty borrower ? 'Add Borrower' : 'Edit Borrower'}</h1>
                <p>Borrower Management</p>
            </div>
        </div>
    </div>

    <div class="form-card">
        <div class="form-header">
            <div class="form-header-icon">👤</div>
            <div>
                <h2>${empty borrower ? 'Register New Borrower' : 'Edit Borrower'}</h2>
                <p>Complete borrower information required for book loans.</p>
            </div>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/BorrowerServlet">
            <div class="form-body">
                <div class="form-grid">
                    <input type="hidden" name="action" value="${empty borrower ? 'add' : 'edit'}">

                    <div class="form-group">
                        <label>Borrower ID</label>
                        <input type="text" name="borrowerID" value="${empty borrower ? nextID : borrower.borrowerID}" readonly>
                    </div>

                    <div class="form-group">
                        <label>Full Name <span class="required">*</span></label>
                        <input type="text" name="borrowerName" value="${borrower.borrowerName}" required placeholder="As per IC">
                    </div>

                    <div class="form-group">
                        <label>IC Number <span class="required">*</span></label>
                        <input type="text" name="ic" value="${borrower.ic}" required placeholder="e.g. 010101-14-1234" maxlength="14">
                        <div class="form-hint">Format: 123456-78-9012</div>
                    </div>

                    <div class="form-group">
                        <label>Phone Number <span class="required">*</span></label>
                        <input type="text" name="phone" value="${borrower.phone}" required placeholder="e.g. 0123456789">
                    </div>

                    <div class="form-group full">
                        <label>Address <span class="required">*</span></label>
                        <textarea name="address" required placeholder="Full address including postcode and state">${borrower.address}</textarea>
                    </div>
                </div>
            </div>
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">💾 Save Borrower</button>
                <a href="${pageContext.request.contextPath}/BorrowerServlet?action=list" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>