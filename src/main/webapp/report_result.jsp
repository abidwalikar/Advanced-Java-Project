<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.StudentMark" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Report Results</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI';
    background:#F0EDE5;
}

/* Header */
.header{
    background:#004643;
    color:white;
    text-align:center;
    padding:20px;
}

/* Container */
.container{
    padding:40px;
    display:flex;
    justify-content:center;
}

/* Card */
.card{
    width:90%;
    max-width:900px;
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,0.15);
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th{
    background:#004643;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f9f9f9;
}

/* Button */
.btn{
    display:inline-block;
    margin-top:20px;
    padding:10px 15px;
    background:#004643;
    color:white;
    text-decoration:none;
    border-radius:8px;
}
</style>

</head>

<body>

<!-- Header -->
<div class="header">
    <h2>📊 Report Results</h2>
</div>

<!-- Main -->
<div class="container">
<div class="card">

<%
List<StudentMark> list = (List<StudentMark>) request.getAttribute("data");

if(list != null && !list.isEmpty()){
%>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Subject</th>
<th>Marks</th>
<th>Date</th>
</tr>

<%
for(StudentMark s : list){
%>

<tr>
<td><%= s.getStudentID() %></td>
<td><%= s.getStudentName() %></td>
<td><%= s.getSubject() %></td>
<td><%= s.getMarks() %></td>
<td><%= s.getExamDate() %></td>
</tr>

<%
}
%>

</table>

<%
}else{
%>

<h3 style="text-align:center; color:red;">No Records Found</h3>

<%
}
%>

<div style="text-align:center;">
<a href="report_form.jsp" class="btn">⬅ Back</a>
</div>

</div>
</div>

</body>
</html>