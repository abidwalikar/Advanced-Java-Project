<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Marks</title>

<style>
body {
    font-family:Arial;
    background:#F4F6F5;
}

.form-box {
    width:350px;
    margin:100px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align:center;
    color:#004643;
}

input {
    width:100%;
    padding:10px;
    margin:10px 0;
}

button {
    width:100%;
    padding:10px;
    background:#dc3545;
    color:white;
    border:none;
    border-radius:5px;
}
</style>
</head>

<body>

<div class="form-box">
<h2>Delete Record</h2>

<form action="DeleteMarkServlet" method="get">
<input type="number" name="id" placeholder="Enter Student ID" required>

<button>Delete</button>
</form>

</div>

</body>
</html>