<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Mark Management System</title>

<style>
body {
    margin:0;
    font-family: 'Segoe UI', sans-serif;
    background:#F4F6F5;
}

/* HEADER */
.header {
    background:#004643;
    color:white;
    text-align:center;
    padding:22px;
    font-size:24px;
    font-weight:600;
    letter-spacing:0.5px;
}

/* MAIN */
.main {
    max-width:1100px;
    margin:50px auto;
    padding:20px;
}

/* GRID */
.grid {
    display:grid;
    grid-template-columns: repeat(auto-fit, minmax(240px,1fr));
    gap:25px;
}

/* CARD */
.card {
    background:white;
    padding:35px 25px;
    border-radius:16px;
    text-align:center;
    box-shadow:0 6px 18px rgba(0,0,0,0.08);
    transition:0.25s ease;
    cursor:pointer;
}

/* HOVER */
.card:hover {
    transform:translateY(-6px);
    box-shadow:0 12px 28px rgba(0,0,0,0.12);
}

/* ICON */
.icon {
    font-size:34px;
    margin-bottom:12px;
}

/* TITLE */
.card h3 {
    margin:8px 0;
    color:#004643;
    font-weight:600;
}

/* TEXT */
.card p {
    color:#666;
    font-size:14px;
}

/* LINK */
.card-link {
    text-decoration:none;
}
</style>

</head>

<body>

<!-- HEADER -->
<div class="header">
📊 Mark Management System
</div>

<!-- MAIN -->
<div class="main">

<div class="grid">

<a href="markadd.jsp" class="card-link">
<div class="card">
<div class="icon">➕</div>
<h3>Add Marks</h3>
<p>Insert new student data</p>
</div>
</a>

<a href="markupdate.jsp" class="card-link">
<div class="card">
<div class="icon">✏</div>
<h3>Update</h3>
<p>Edit existing records</p>
</div>
</a>

<a href="markdelete.jsp" class="card-link">
<div class="card">
<div class="icon">🗑</div>
<h3>Delete</h3>
<p>Remove unwanted data</p>
</div>
</a>

<a href="DisplayMarksServlet" class="card-link">
<div class="card">
<div class="icon">📋</div>
<h3>View Records</h3>
<p>See all stored data</p>
</div>
</a>

<a href="report_form.jsp" class="card-link">
<div class="card">
<div class="icon">📊</div>
<h3>Reports</h3>
<p>Analytics & insights</p>
</div>
</a>

</div>

</div>

</body>
</html>