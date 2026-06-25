<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% if(session==null||session.getAttribute("admin")==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;} %>
<!DOCTYPE html>
<html>
<head>
    <title>Return Book — Library System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .penalty-section { margin-top: 24px; padding-top: 20px; border-top: 2px dashed #EAEAF2; }
        .penalty-section-title { font-size: 13px; font-weight: 700; color: #6B7088; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 14px; }
        .penalty-checkbox-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
        .penalty-check-card { border: 2px solid #EAEAF2; border-radius: 14px; padding: 14px 16px; cursor: pointer; transition: all 0.2s; display: flex; align-items: center; gap: 12px; background: white; }
        .penalty-check-card:hover { border-color: #4338CA; background: #F8F8FE; }
        .penalty-check-card.checked { border-color: #4338CA; background: #EEF2FF; }
        .penalty-check-card input[type="checkbox"] { width: 18px; height: 18px; accent-color: #4338CA; cursor: pointer; flex-shrink: 0; }
        .penalty-check-info { flex: 1; }
        .penalty-check-info .p-label { font-size: 13.5px; font-weight: 700; color: #15162B; }
        .penalty-check-info .p-desc { font-size: 11.5px; color: #6B7088; margin-top: 2px; }
        .penalty-check-badge { font-size: 12px; font-weight: 700; padding: 4px 10px; border-radius: 20px; background: #FDECEC; color: #DC2626; flex-shrink: 0; }
        .penalty-check-badge.lost { background: #FFF1E6; color: #C2410C; }
        .penalty-summary { margin-top: 16px; padding: 14px 16px; background: #FBFBFE; border: 1px solid #EAEAF2; border-radius: 14px; display: none; }
        .penalty-summary.show { display: block; }
        .penalty-summary-title { font-size: 12px; font-weight: 700; color: #6B7088; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 10px; }
        .penalty-summary-item { display: flex; justify-content: space-between; font-size: 13px; padding: 4px 0; color: #15162B; border-bottom: 1px dashed #EAEAF2; }
        .penalty-summary-item:last-child { border-bottom: none; font-weight: 700; font-size: 14px; color: #DC2626; margin-top: 4px; padding-top: 8px; }
        .late-info { background: #FFF1E6; border: 1px solid #FED7AA; border-radius: 12px; padding: 10px 14px; font-size: 12.5px; color: #C2410C; margin-bottom: 12px; display: none; }
        .late-info.show { display: block; }
    </style>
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
            <div class="page-icon-badge">↩️</div>
            <div>
                <h1>Process Book Return</h1>
                <p>Book Loan Management</p>
            </div>
        </div>
    </div>

    <div class="info-box">
        ℹ️ If return date is after due date, <strong>RM 1.00/day</strong> late penalty auto-generated. Tick extra penalties below if applicable.
    </div>

    <div class="form-card" style="max-width:720px">
        <div class="form-header">
            <div class="form-header-icon">↩️</div>
            <div>
                <h2>Return Book</h2>
                <p>Enter return date and tick any additional penalties.</p>
            </div>
        </div>
        <form method="post" action="${pageContext.request.contextPath}/BookLoanServlet">
            <div class="form-body">
                <div class="form-grid">
                    <input type="hidden" name="action" value="return">
                    <input type="hidden" name="loanID" value="${loan.loanID}">

                    <div class="form-group">
                        <label>Loan ID</label>
                        <input type="text" value="${loan.loanID}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Book</label>
                        <input type="text" value="${loan.bookTitle}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Borrower</label>
                        <input type="text" value="${loan.borrowerName}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Borrow Date</label>
                        <input type="text" value="${loan.borrowDate}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Due Date</label>
                        <input type="text" value="${loan.dueDate}" readonly>
                    </div>
                    <div class="form-group">
                        <label>Return Date <span class="required">*</span></label>
                        <input type="date" name="returnDate" id="returnDate" required>
                        <div class="form-hint">⚠️ Cannot be before borrow date</div>
                    </div>
                </div>

                <div class="penalty-section">
                    <div class="penalty-section-title">⚠️ Additional Penalties — Tick if applicable</div>
                    <div id="lateInfo" class="late-info"></div>

                    <div class="penalty-checkbox-grid">
                        <label class="penalty-check-card">
                            <input type="checkbox" name="extraPenalty" value="Rosak Teruk" data-amount="10" data-label="Buku Rosak Teruk" onchange="updateSummary()">
                            <div class="penalty-check-info">
                                <div class="p-label">📕 Buku Rosak Teruk</div>
                                <div class="p-desc">Kerosakan teruk pada buku</div>
                            </div>
                            <span class="penalty-check-badge">RM 10.00</span>
                        </label>

                        <label class="penalty-check-card">
                            <input type="checkbox" name="extraPenalty" value="Rosak Sederhana" data-amount="5" data-label="Buku Rosak Sederhana" onchange="updateSummary()">
                            <div class="penalty-check-info">
                                <div class="p-label">📙 Buku Rosak Sederhana</div>
                                <div class="p-desc">Kerosakan sederhana pada buku</div>
                            </div>
                            <span class="penalty-check-badge">RM 5.00</span>
                        </label>

                        <label class="penalty-check-card">
                            <input type="checkbox" name="extraPenalty" value="Rosak Sikit" data-amount="3" data-label="Buku Rosak Sikit" onchange="updateSummary()">
                            <div class="penalty-check-info">
                                <div class="p-label">📗 Buku Rosak Sikit</div>
                                <div class="p-desc">Kerosakan kecil pada buku</div>
                            </div>
                            <span class="penalty-check-badge">RM 3.00</span>
                        </label>

                        <label class="penalty-check-card">
                            <input type="checkbox" name="extraPenalty" value="Buku Hilang" data-amount="${loan.bookPrice}" data-label="Buku Hilang" onchange="updateSummary()">
                            <div class="penalty-check-info">
                                <div class="p-label">❓ Buku Hilang</div>
                                <div class="p-desc">Harga buku = RM ${loan.bookPrice}</div>
                            </div>
                            <span class="penalty-check-badge lost">RM ${loan.bookPrice}</span>
                        </label>
                    </div>

                    <div class="penalty-summary" id="penaltySummary">
                        <div class="penalty-summary-title">📋 Penalty Summary</div>
                        <div id="summaryItems"></div>
                    </div>
                </div>
            </div>
            <div class="form-footer">
                <button type="submit" class="btn btn-warning">↩️ Confirm Return</button>
                <a href="${pageContext.request.contextPath}/BookLoanServlet?action=list" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>

<script>
    const dueDateVal = '${loan.dueDate}';
    const borrowDateVal = '${loan.borrowDate}';
    const returnInput = document.getElementById('returnDate');

    returnInput.setAttribute('min', borrowDateVal);
    returnInput.value = new Date().toISOString().split('T')[0];

    returnInput.addEventListener('change', updateSummary);

    function updateSummary() {
        const checkboxes = document.querySelectorAll('input[name="extraPenalty"]');
        const summaryDiv = document.getElementById('penaltySummary');
        const summaryItems = document.getElementById('summaryItems');
        const lateInfo = document.getElementById('lateInfo');

        checkboxes.forEach(cb => {
            cb.closest('.penalty-check-card').classList.toggle('checked', cb.checked);
        });

        let items = [];
        let total = 0;

        if (returnInput.value && dueDateVal) {
            const retDate = new Date(returnInput.value);
            const dueDate = new Date(dueDateVal);
            if (retDate > dueDate) {
                const diff = Math.round((retDate - dueDate) / (1000 * 60 * 60 * 24));
                const lateFee = diff * 1.00;
                lateInfo.innerHTML = '🕐 Lewat <strong>' + diff + ' hari</strong> — Denda lewat <strong>RM ' + lateFee.toFixed(2) + '</strong> akan dijana otomatik.';
                lateInfo.classList.add('show');
                items.push({ label: 'Lewat ' + diff + ' hari (auto)', amount: lateFee });
                total += lateFee;
            } else {
                lateInfo.classList.remove('show');
            }
        }

        checkboxes.forEach(cb => {
            if (cb.checked) {
                const amount = parseFloat(cb.getAttribute('data-amount')) || 0;
                items.push({ label: cb.getAttribute('data-label'), amount: amount });
                total += amount;
            }
        });

        if (items.length > 0) {
            let html = '';
            items.forEach(item => {
                html += '<div class="penalty-summary-item"><span>' + item.label + '</span><span>RM ' + item.amount.toFixed(2) + '</span></div>';
            });
            html += '<div class="penalty-summary-item"><span>💰 Jumlah Denda</span><span>RM ' + total.toFixed(2) + '</span></div>';
            summaryItems.innerHTML = html;
            summaryDiv.classList.add('show');
        } else {
            summaryDiv.classList.remove('show');
        }
    }

    updateSummary();
</script>
</body>
</html>