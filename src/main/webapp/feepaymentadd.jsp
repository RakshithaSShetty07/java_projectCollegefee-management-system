 <%@ page import="com.dao.FeePaymentDAO" %>

<%
String studentName = "";
String sid = request.getParameter("studentID");

/* ✅ GET NEXT PAYMENT ID */
FeePaymentDAO dao = new FeePaymentDAO();
int nextId = dao.getNextPaymentId();

/* ✅ SUCCESS MESSAGE */
String msg = (String) session.getAttribute("msg");

if(msg != null){
    session.removeAttribute("msg");
}

/* ✅ AUTO FETCH STUDENT NAME */
if(sid != null && !sid.equals("")){
    try{
        studentName = dao.getStudentNameById(Integer.parseInt(sid));
    }catch(Exception e){
        studentName = "";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Add Fee Payment</title>

<style>

body{
    font-family: Arial;
    background:white;
    margin:0;
    color:black;
}

.container{
    width:350px;
    margin:100px auto;
    background:white;
    padding:25px;
    border-radius:12px;
    box-shadow:0px 0px 10px #ccc;
}

h2{
    text-align:center;
    color:green;
}

input,select{
    width:100%;
    padding:10px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:6px;
    box-sizing:border-box;
}

button{
    width:100%;
    padding:10px;
    background:green;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
}

button:hover{
    background:darkgreen;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:15px;
    padding:10px;
    background:green;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

.success{
    color:red;
    text-align:center;
    font-weight:bold;
    margin-top:15px;
}

.error{
    color:red;
    text-align:center;
    font-weight:bold;
    margin-bottom:10px;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Fee Payment</h2>


<%
if(msg != null){
%>

<div class="success">
    <%= msg %>
</div>

<%
}
%>
<%
String error = (String) request.getAttribute("error");

if(error != null){
%>

<div class="error">
    <%= error %>
</div>

<%
}
%>

<form action="AddFeePaymentServlet" method="post">

<!-- ✅ PAYMENT ID -->
<!--  <label>Payment ID:</label>-->

<input type="text"
       name="paymentId"
       value="<%= nextId %>"
       readonly>

<!-- STUDENT ID -->
<input type="number"
       name="studentID"
       placeholder="Enter Student ID"
       required>

<!-- STUDENT NAME -->
<input type="text"
       name="studentName"
       value="<%= studentName %>"
       placeholder="Student Name"
       required>

<!-- PAYMENT DATE -->
<input type="date"
       name="paymentDate"
       required>

<!-- AMOUNT -->
<input type="number"
       name="amount"
       placeholder="Amount"
       required>

<!-- STATUS -->
<select name="status">
    <option>Paid</option>
    <option>Overdue</option>
    <option>Unpaid</option>
</select>

<button type="submit">
    Add Payment
</button>

</form>

<!-- BACK BUTTON -->
<a class="back-btn" href="index.jsp">
    Back
</a>

</div>

</body>
</html>