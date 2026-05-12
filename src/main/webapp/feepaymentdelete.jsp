 <%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Delete Payment</title>

<style>

body{
    font-family: Arial;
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
    box-shadow:0px 0px 10px #ccc;
}

h2{
    text-align:center;
}

input{
    width:100%;
    padding:10px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:6px;
}

button{
    width:100%;
    padding:10px;
    background:red;
    color:white;
    border:none;
    border-radius:6px;
}

button:hover{
    background:darkred;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:15px;
    padding:10px;
    background:#2196F3;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

</style>

</head>
<body>

<div class="container">

<h2>Delete Fee Payment</h2>
 <%
String msg = (String) session.getAttribute("msg");

if(msg != null){
%>

<div style="
    color:red;
    text-align:center;
    font-weight:bold;
    margin-bottom:15px;
">
    <%= msg %>
</div>

<%
    session.removeAttribute("msg");
}
%>
 
<form action="DeleteFeePaymentServlet"
      method="get"
      onsubmit="return confirm('Are you sure to delete?')">

<input type="number"
       name="paymentID"
       placeholder="Payment ID"
       required>

<button type="submit">
Delete
</button>

</form>

<a class="back-btn" href="index.jsp">← Back</a>

</div>

</body>
</html>