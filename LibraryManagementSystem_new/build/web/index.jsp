<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, com.library.dao.DBConnection" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    if (session == null || session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp"); return;
    }
    int totalBooks=0,availableBooks=0,activeLoans=0,pendingPenalties=0,totalBorrowers=0;
    try (Connection conn = DBConnection.getConnection()) {
        ResultSet r;
        r = conn.createStatement().executeQuery("SELECT COUNT(*) FROM book"); if(r.next()) totalBooks=r.getInt(1);
        r = conn.createStatement().executeQuery("SELECT COUNT(*) FROM book WHERE status='Available'"); if(r.next()) availableBooks=r.getInt(1);
        r = conn.createStatement().executeQuery("SELECT COUNT(*) FROM book_loan WHERE returnDate IS NULL"); if(r.next()) activeLoans=r.getInt(1);
        r = conn.createStatement().executeQuery("SELECT COUNT(*) FROM penalty WHERE status='Pending'"); if(r.next()) pendingPenalties=r.getInt(1);
        r = conn.createStatement().executeQuery("SELECT COUNT(*) FROM borrower"); if(r.next()) totalBorrowers=r.getInt(1);
    } catch(Exception e){ e.printStackTrace(); }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard — Library System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="topnav">
    <div class="topnav-left">
        <a href="index.jsp" class="brand">
            <div class="brand-icon">📚</div>
            <div class="brand-text">Library System<small>UMT Admin Panel</small></div>
        </a>
        <div class="topnav-links">
            <a href="index.jsp" class="active">🏠 Dashboard</a>
            <a href="BookServlet?action=list">📖 Books</a>
            <a href="BorrowerServlet?action=list">👤 Borrowers</a>
            <a href="BookLoanServlet?action=list">🔄 Loans</a>
            <a href="PenaltyServlet?action=list">⚠️ Penalties</a>
        </div>
    </div>
    <div class="topnav-right">
        <span class="topnav-date">📅 <%= new java.text.SimpleDateFormat("dd MMM yyyy").format(new java.util.Date()) %></span>
        <div class="profile-pill">
            <div class="profile-avatar">A</div>
            <span>${sessionScope.admin.username}</span>
        </div>
        <a href="LoginServlet?action=logout" class="logout-icon-btn" title="Log out">🚪</a>
    </div>
</nav>

<div class="page-wrap">
    <div class="page-header">
        <div class="page-header-left">
            <div class="page-icon-badge">🏠</div>
            <div>
                <h1>Welcome back, ${sessionScope.admin.username}</h1>
                <p>Here's what's happening in your library today</p>
            </div>
        </div>
    </div>

    <div class="bento-grid">
        <div class="bento-hero">
            <div class="bento-hero-top">
                <div class="label">Total Collection</div>
                <h2><%= totalBooks %> Books</h2>
            </div>
            <div class="bento-hero-bottom">
                <div class="bento-hero-stat">
                    <div class="num"><%= availableBooks %></div>
                    <div class="lbl">Available now</div>
                </div>
                <div class="bento-hero-stat">
                    <div class="num"><%= totalBorrowers %></div>
                    <div class="lbl">Registered borrowers</div>
                </div>
                <div class="bento-hero-stat">
                    <div class="num"><%= activeLoans %></div>
                    <div class="lbl">Active loans</div>
                </div>
            </div>
        </div>

        <div class="bento-small">
            <div class="bento-small-top">
                <div class="bento-icon orange">🔄</div>
            </div>
            <h3><%= activeLoans %></h3>
            <p>Active loans right now</p>
        </div>

        <div class="bento-small">
            <div class="bento-small-top">
                <div class="bento-icon pink">⚠️</div>
            </div>
            <h3><%= pendingPenalties %></h3>
            <p>Pending penalties</p>
        </div>

        <div class="bento-small">
            <div class="bento-small-top">
                <div class="bento-icon green">✅</div>
            </div>
            <h3><%= availableBooks %></h3>
            <p>Books ready to borrow</p>
        </div>

        <div class="bento-small">
            <div class="bento-small-top">
                <div class="bento-icon blue">👤</div>
            </div>
            <h3><%= totalBorrowers %></h3>
            <p>Total registered borrowers</p>
        </div>
    </div>

    <div class="quick-row">
        <a href="BookServlet?action=add" class="quick-pill">
            <div class="quick-pill-icon" style="background:var(--primary)">📗</div>
            <span>Add new book</span>
        </a>
        <a href="BorrowerServlet?action=add" class="quick-pill">
            <div class="quick-pill-icon" style="background:var(--accent-2)">👤</div>
            <span>Register borrower</span>
        </a>
        <a href="BookLoanServlet?action=add" class="quick-pill">
            <div class="quick-pill-icon" style="background:var(--accent-1)">📋</div>
            <span>Create new loan</span>
        </a>
        <a href="PenaltyServlet?action=list" class="quick-pill">
            <div class="quick-pill-icon" style="background:var(--accent-3)">⚠️</div>
            <span>View penalties</span>
        </a>
    </div>
</div>
</body>
</html>