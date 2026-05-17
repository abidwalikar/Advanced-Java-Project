<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
<meta charset="UTF-8">
<title>Update Marks</title>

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

input {
    width:100%;
    padding:10px;
    margin:8px 0;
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
<h2>Update Marks</h2>

<form action="UpdateMarkServlet" method="post">
<input type="number" name="id" placeholder="Student ID" required>
<input type="text" name="name" placeholder="Name" required>
<input type="text" name="subject" placeholder="Subject" required>
<input type="number" name="marks" placeholder="Marks" required>
<input type="date" name="date" required>

<button>Update</button>
</form>

</div>

</body>
</html>