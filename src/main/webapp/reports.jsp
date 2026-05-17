<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<html>
<head>
<title>Reports</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin:0;
    font-family: 'Segoe UI';
}

/* Sidebar */
.sidebar {
    width: 220px;
    height: 100vh;
    background: #212529;
    color: white;
    position: fixed;
    padding: 20px;
}

.sidebar a {
    display: block;
    padding: 10px;
    margin: 10px 0;
    color: white;
    text-decoration: none;
}

.sidebar a:hover {
    background: #0dcaf0;
}

/* Main */
.main {
    margin-left: 240px;
    padding: 30px;
    background: #f8f9fa;
    min-height: 100vh;
}

.card-hover:hover {
    transform: scale(1.03);
    transition: 0.3s;
}
</style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
<h4>📊 Mark Panel</h4>

<a href="index.jsp">Dashboard</a>
<a href="markadd.jsp">Add</a>
<a href="DisplayMarksServlet">Display</a>
<a href="markupdate.jsp">Update</a>
<a href="markdelete.jsp">Delete</a>
<a href="reports.jsp">Reports</a>
</div>

<!-- Main -->
<div class="main">

<h2 class="mb-4">📊 Reports Dashboard</h2>

<div class="row g-4">

<!-- Marks Above -->
<div class="col-md-4">
<div class="card shadow card-hover p-3">
<h5>Marks Above</h5>
<form action="ReportCriteriaServlet" method="post">
<input type="hidden" name="type" value="marks">
<input type="number" name="value" class="form-control mb-2" placeholder="Enter marks">
<button class="btn btn-primary w-100">Generate</button>
</form>
</div>
</div>

<!-- Subject Wise -->
<div class="col-md-4">
<div class="card shadow card-hover p-3">
<h5>Subject Wise</h5>
<form action="ReportCriteriaServlet" method="post">
<input type="hidden" name="type" value="subject">
<input type="text" name="value" class="form-control mb-2" placeholder="Enter subject">
<button class="btn btn-success w-100">Generate</button>
</form>
</div>
</div>

<!-- Top N -->
<div class="col-md-4">
<div class="card shadow card-hover p-3">
<h5>Top N Students</h5>
<form action="ReportCriteriaServlet" method="post">
<input type="hidden" name="type" value="top">
<input type="number" name="value" class="form-control mb-2" placeholder="Enter number">
<button class="btn btn-warning w-100">Generate</button>
</form>
</div>
</div>

</div>

</div>

</body>
</html>