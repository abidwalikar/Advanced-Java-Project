<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
<meta charset="UTF-8">
<title>Reports</title>

<style>
body {
    font-family:Arial;
    background:#F4F6F5;
}

.form-box {
    width:350px;
    margin:80px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align:center;
    color:#004643;
}

select, input {
    width:100%;
    padding:10px;
    margin:10px 0;
}

button {
    width:100%;
    padding:10px;
    background:#004643;
    color:white;
    border:none;
    border-radius:5px;
}
</style>
</head>

<body>

<div class="form-box">
<h2>Generate Report</h2>

<form action="ReportCriteriaServlet" method="post">

<select name="type">
<option value="marks">Marks Above</option>
<option value="subject">By Subject</option>
<option value="top">Top Students</option>
</select>

<input type="text" name="value" placeholder="Enter value" required>

<button>Generate</button>

</form>

</div>

</body>
</html>