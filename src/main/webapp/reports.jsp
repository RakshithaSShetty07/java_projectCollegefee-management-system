 <%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Reports</title>

<style>

body{
    font-family:Arial;
    background:white;
    color:black;
    margin:0;
}

.container{
    width:350px;
    margin:120px auto;
    background:white;
    padding:25px;
    border-radius:12px;
    text-align:center;
    box-shadow:0px 0px 10px #ccc;
}

h2{
    color:green;
}

a{
    display:block;
    margin:10px 0;
    padding:10px;
    background:green;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

a:hover{
    background:darkgreen;
}

</style>

</head>

<body>

<div class="container">

<h2>Reports</h2>

<a href="ReportServlet?type=overdue">
Overdue Students
</a>

<a href="ReportServlet?type=total">
Total Collection
</a>

<a href="ReportServlet?type=unpaid">
Unpaid Students
</a>

<a href="index.jsp">
Back
</a>

</div>

</body>
</html>