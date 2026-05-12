 package com.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

import com.dao.FeePaymentDAO;
import com.model.FeePayment;

public class UpdateFeePaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        try{

            int paymentID =
                Integer.parseInt(
                    req.getParameter("paymentID")
                );

            String studentName =
                req.getParameter("studentName");

            double amount =
                Double.parseDouble(
                    req.getParameter("amount")
                );

            String status =
                req.getParameter("status");

            FeePaymentDAO dao =
                new FeePaymentDAO();

            FeePayment old =
                dao.getPaymentByID(paymentID);

            if(old != null){

                FeePayment f =
                    new FeePayment();

                f.setPaymentID(paymentID);

                f.setStudentID(
                    old.getStudentID()
                );

                f.setPaymentDate(
                    old.getPaymentDate()
                );

                f.setStudentName(studentName);

                f.setAmount(amount);

                f.setStatus(status);

                dao.updatePayment(f);
            }

            // SUCCESS MESSAGE
            req.getSession().setAttribute(
                "msg",
                "Updated Successfully"
            );

            // GO TO HOME PAGE
            res.sendRedirect("index.jsp");

        }catch(Exception e){
            e.printStackTrace();
        }
    }
}