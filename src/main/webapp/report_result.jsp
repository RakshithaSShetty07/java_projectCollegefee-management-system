 <%@ page import="java.util.*, com.model.FeePayment" %>

<%
Double total = (request.getAttribute("total") != null)
    ? (Double) request.getAttribute("total")
    : null;

List<FeePayment> list =
(List<FeePayment>) request.getAttribute("list");
%>

<!DOCTYPE html>
<html>
<head>

<title>Report Result</title>

<style>

body{
    font-family:Arial;
    text-align:center;
    background:white;
}

h2{
    color:green;
    margin-top:20px;
}

table{
    margin:auto;
    width:70%;
    border-collapse:collapse;
    box-shadow:0px 0px 10px #ccc;
}

th{
    background:green;
    color:white;
    padding:10px;
}

td{
    padding:10px;
}

.unpaid{
    color:red;
    font-weight:bold;
}

.overdue{
    color:#ff6666;
    font-weight:bold;
}

.back-btn{
    display:block;
    width:120px;
    margin:30px auto;
    padding:10px;
    background:green;
    color:white;
    text-align:center;
    text-decoration:none;
    border-radius:6px;
}

</style>

</head>

<body>

<% if(total != null){ %>

<h2>Total Collection</h2>
<h1><%= total %></h1>

<% } %>

<% if(list != null){ %>

<h2>
<%
String type = request.getParameter("type");

if(type != null && type.equals("unpaid")) {
%>
    Unpaid Students
<%
} else {
%>
    Overdue Students
<%
}
%>
</h2>

<table border="1">

<tr>
    <th>PaymentID</th>
    <th>StudentID</th>
    <th>Name</th>
    <th>Amount</th>
    <th>Status</th>
</tr>

<% for(FeePayment f : list){ %>

<tr>

    <!-- ✅ REAL DATABASE ID -->
    <td><%= f.getPaymentID() %></td>
     <td><%= f.getStudentID() %></td>
    <td><%= f.getStudentName() %></td>

    <td><%= f.getAmount() %></td>

    <td class="<%= "Unpaid".equalsIgnoreCase(f.getStatus()) ? "unpaid" : "overdue" %>">
        <%= f.getStatus() %>
    </td>

</tr>

<% } %>

</table>

<% } %>

<a class="back-btn" href="reports.jsp">Back</a>

</body>
</html>