 <%@ page import="java.util.*,com.model.FeePayment" %>

<%
List<FeePayment> list =
(List<FeePayment>) request.getAttribute("data");
%>

<!DOCTYPE html>
<html>
<head>

<title>View Payments</title>

<style>

body{
    font-family: Arial;
    background: white;
    margin: 0;
    text-align: center;
}

h2{
    color: green;
    margin-top: 20px;
}

/* ✅ TABLE ALIGNMENT FIX */
table{
    width: 85%;
    margin: 20px auto;
    border-collapse: collapse;
    table-layout: fixed;   /* IMPORTANT */
    box-shadow: 0px 0px 10px #ccc;
}

/* CELLS */
th, td{
    border: 1px solid #ddd;
    padding: 10px;
    text-align: center;
    vertical-align: middle;

    white-space: nowrap;     /* prevents shifting */
    overflow: hidden;
    text-overflow: ellipsis;
}

/* HEADER */
th{
    background: green;
    color: white;
}

/* COLUMN WIDTH FIX (VERY IMPORTANT) */
th:nth-child(1), td:nth-child(1){ width: 10%; }
th:nth-child(2), td:nth-child(2){ width: 12%; }
th:nth-child(3), td:nth-child(3){ width: 20%; }
th:nth-child(4), td:nth-child(4){ width: 15%; }
th:nth-child(5), td:nth-child(5){ width: 15%; }
th:nth-child(6), td:nth-child(6){ width: 28%; }

/* STATUS COLORS */
.paid{
    color: green;
    font-weight: bold;
}

.unpaid{
    color: red;
    font-weight: bold;
}

.overdue{
    color: darkred;
    font-weight: bold;
}

/* BUTTONS */
a{
    padding: 6px 10px;
    margin: 2px;
    text-decoration: none;
    border-radius: 5px;
    color: white;
    display: inline-block;
}

.edit{
    background: blue;
}

.delete{
    background: red;
}

/* ROW HOVER */
tr:hover{
    background-color: #f5f5f5;
}

/* BACK BUTTON */
.back-btn{
    display: inline-block;
    margin-top: 20px;
    padding: 10px;
    background: green;
    color: white;
    text-decoration: none;
    border-radius: 5px;
}

</style>

</head>

<body>

<h2>View Payments</h2>

<table>

<tr>
<th>Payment ID</th>
<th>Student ID</th>
<th>Name</th>
<th>Amount</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
if(list != null){

    for(FeePayment f : list){
%>

<tr>

<td><%= f.getPaymentID() %></td>
<td><%= f.getStudentID() %></td>
<td><%= f.getStudentName() %></td>
<td><%= f.getAmount() %></td>

<td>
    <span class="
    <%= "Unpaid".equalsIgnoreCase(f.getStatus()) ? "unpaid"
     : "Overdue".equalsIgnoreCase(f.getStatus()) ? "overdue"
     : "paid" %>
    ">
        <%= f.getStatus() %>
    </span>
</td>

<td>

<a class="edit"
href="feepaymentupdate.jsp?paymentID=<%= f.getPaymentID() %>">
Edit
</a>

<a class="delete"
href="DeleteFeePaymentServlet?paymentID=<%= f.getPaymentID() %>"
onclick="return confirm('Are you sure?')">
Delete
</a>

</td>

</tr>

<%
    }
}
%>

</table>

<a class="back-btn" href="index.jsp">Back</a>

</body>
</html>