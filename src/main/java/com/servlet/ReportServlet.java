 package com.servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;
import com.dao.FeePaymentDAO;
import com.model.FeePayment;

public class ReportServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {

            String type = req.getParameter("type");
            FeePaymentDAO dao = new FeePaymentDAO();

            if(type != null && type.equals("total")){

                double total = dao.getTotalCollection();
                req.setAttribute("total", total);

            } else if(type != null && type.equals("overdue")){

                List<FeePayment> list = dao.getOverdueStudents();
                req.setAttribute("list", list);

            } else if(type != null && type.equals("unpaid")){

                List<FeePayment> list =
                    dao.getUnpaidStudentsByDate("2000-01-01","2099-12-31");

                req.setAttribute("list", list);
            }

            req.getRequestDispatcher("report_result.jsp").forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}