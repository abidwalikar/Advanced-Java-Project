<%@ page import="java.util.*,model.StudentMark" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
<style>
body { background:#F0EDE5; font-family:Arial; }

table {
    width:80%;
    margin:50px auto;
    border-collapse:collapse;
    background:white;
}

th {
    background:#004643;
    color:white;
    padding:10px;
}

td {
    padding:10px;
    text-align:center;
}

tr:nth-child(even){ background:#f2f2f2; }
</style>
</head>

<body>

<table border="1">
<tr>
<th>ID</th><th>Name</th><th>Subject</th><th>Marks</th><th>Date</th>
</tr>

<%
List<StudentMark> list = (List<StudentMark>) request.getAttribute("data");

if(list != null){
for(StudentMark s : list){
%>

<tr>
<td><%=s.getStudentID()%></td>
<td><%=s.getStudentName()%></td>
<td><%=s.getSubject()%></td>
<td><%=s.getMarks()%></td>
<td><%=s.getExamDate()%></td>
</tr>

<%
}
}
%>

</table>

</body>
</html>