<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Form — Library System</title>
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
            <div class="page-icon-badge">${empty book ? '➕' : '✏️'}</div>
            <div>
                <h1>${empty book ? 'Add New Book' : 'Edit Book'}</h1>
                <p>Book Management</p>
            </div>
        </div>
    </div>

    <div class="form-card">
        <div class="form-header">
            <div class="form-header-icon">📗</div>
            <div>
                <h2>${empty book ? 'Register New Book' : 'Edit Book Details'}</h2>
                <p>${empty book ? 'Fill in all details to add a new book.' : 'Update the book information below.'}</p>
            </div>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/BookServlet">
            <div class="form-body">
                <div class="form-grid">
                    <input type="hidden" name="action" value="${empty book ? 'add' : 'edit'}">

                    <div class="form-group">
                        <label>Book ID</label>
                        <input type="text" name="bookID" value="${empty book ? nextID : book.bookID}" readonly>
                    </div>

                    <div class="form-group">
                        <label>ISBN <span class="required">*</span></label>
                        <input type="text" name="isbn" value="${book.isbn}" required placeholder="e.g. 978-0-13-110362-7">
                    </div>

                    <div class="form-group full">
                        <label>Book Title <span class="required">*</span></label>
                        <input type="text" name="title" value="${book.title}" required placeholder="Enter full book title">
                    </div>

                    <div class="form-group">
                        <label>Author <span class="required">*</span></label>
                        <input type="text" name="author" value="${book.author}" required placeholder="Author name">
                    </div>

                    <div class="form-group">
                        <label>Publisher <span class="required">*</span></label>
                        <input type="text" name="publisher" value="${book.publisher}" required placeholder="Publisher name">
                    </div>

                    <div class="form-group">
                        <label>Genre <span class="required">*</span></label>
                        <select name="genre" required>
                            <option value="">-- Select Genre --</option>
                            <c:forEach var="g" items="${'Technology,Fiction,Non-Fiction,Science,History,Biography,Education,Reference,Other'.split(',')}">
                                <option value="${g}" ${book.genre == g ? 'selected' : ''}>${g}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Book Price (RM) <span class="required">*</span></label>
                        <input type="number" step="0.01" min="0" name="price"
                               value="${book.price > 0 ? book.price : ''}" required placeholder="e.g. 45.90">
                        <div class="form-hint">💡 Used to calculate fine if book is lost</div>
                    </div>
                </div>
            </div>
            <div class="form-footer">
                <button type="submit" class="btn btn-primary">💾 Save Book</button>
                <a href="${pageContext.request.contextPath}/BookServlet?action=list" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>