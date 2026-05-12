 <%@ page import="java.util.*,com.dao.FeePaymentDAO,com.model.FeePayment" %>

<%
FeePayment f = null;

String pid = request.getParameter("paymentID");

if(pid != null && !pid.trim().equals("")){

    try{

        int displayId =
            Integer.parseInt(pid);

        FeePaymentDAO dao =
            new FeePaymentDAO();

        List<FeePayment> list =
            dao.getAllPayments();

        int count = 1;

        for(FeePayment temp : list){

            if(temp.getStudentName() != null &&
               temp.getStatus() != null){

                if(count == displayId){

                    f = temp;
                    break;
                }

                count++;
            }
        }

    }catch(Exception e){
        e.printStackTrace();
    }
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Update Fee Payment</title>

<style>

body{
    font-family:Arial;
    background:white;
    margin:0;
}

.container{
    width:360px;
    margin:80px auto;
    padding:25px;
    background:white;
    border-radius:12px;
    box-shadow:0px 0px 10px #ccc;
    text-align:center;
}

h2{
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
    margin-top:15px;
    padding:10px;
    background:green;
    color:white;
    text-decoration:none;
    border-radius:6px;
}

.error{
    color:red;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="container">

<h2>Update Fee Payment</h2>

<form action="feepaymentupdate.jsp"
      method="get">

<input type="number"
       name="paymentID"
       placeholder="Enter Payment ID"
       required>

<button type="submit">

Fetch Details

</button>

</form>

<br>

<%
if(pid != null && f == null){
%>

<div class="error">

No Record Found

</div>

<%
}
%>

<%
if(f != null){
%>

<form action="UpdateFeePaymentServlet"
      method="post">

<!-- REAL DATABASE PAYMENT ID -->
<input type="hidden"
       name="paymentID"
       value="<%= f.getPaymentID() %>">

<!-- DISPLAY ID -->
<input type="text"
       value="<%= pid %>"
       readonly>

<input type="number"
       name="studentID"
       value="<%= f.getStudentID() %>"
       readonly>

<input type="text"
       name="studentName"
       value="<%= f.getStudentName() %>"
       required>

<input type="number"
       name="amount"
       value="<%= f.getAmount() %>"
       required>

<select name="status">

<option value="Paid"
<%= "Paid".equalsIgnoreCase(f.getStatus()) ? "selected" : "" %>>
Paid
</option>

<option value="Overdue"
<%= "Overdue".equalsIgnoreCase(f.getStatus()) ? "selected" : "" %>>
Overdue
</option>

<option value="Unpaid"
<%= "Unpaid".equalsIgnoreCase(f.getStatus()) ? "selected" : "" %>>
Unpaid
</option>

</select>

<button type="submit">

Update Payment

</button>

</form>

<%
}
%>

<a class="back-btn"
href="DisplayFeePaymentsServlet">

Back

</a>

</div>

</body>
</html>