package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class PageController extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String page = request.getParameter("page");

        if (page == null || page.isEmpty()) {
            page = "dashboard";
        }

        // ✅ जर manageServices page असेल तर ManageServicesServlet ला forward करा
     // REMOVE THIS BLOCK
        if (page.equals("manageServices")) {
            RequestDispatcher rd = request.getRequestDispatcher("/manageServices");
            rd.forward(request, response);
            return;
        }



        // ✅ जर about page असेल तर AboutDisplayServlet ला forward करा
        else if (page.equals("aboutUs")) {

            // DB मधून page data load करा
            com.salon.dao.PageDAO dao = new com.salon.dao.PageDAO();
            com.salon.model.Page pageData = dao.getPage();

            request.setAttribute("pageData", pageData);

            request.setAttribute("contentPage", "aboutUs.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }



        // ✅ जर contact page असेल तर ContactUsController ला forward करा
        else if (page.equals("contactUs")) {
            RequestDispatcher rd = request.getRequestDispatcher("/contactUs");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("addCustomer")) {
            request.setAttribute("contentPage", "addCustomer.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("customerList")) {
            request.setAttribute("contentPage", "customerList.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("invoiceList")) {
            request.setAttribute("contentPage", "invoiceList.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("assignService")) {
            String customerId = request.getParameter("customerId");

            request.setAttribute("customerId", customerId);  // ⭐ Pass to JSP
            request.setAttribute("contentPage", "assignService.jsp");

            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("invoiceDetails")) {

            String invoiceId = request.getParameter("invoiceId");
            request.setAttribute("invoiceId", invoiceId);

            request.setAttribute("contentPage", "invoiceDetails.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("reportFilter")) {
            request.setAttribute("contentPage", "reportFilter.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }

        else if (page.equals("reportResult")) {
            String from = request.getParameter("from");
            String to = request.getParameter("to");

            request.setAttribute("from", from);
            request.setAttribute("to", to);

            request.setAttribute("contentPage", "reportResult.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }

     
        else if (page.equals("reportForm")) {
            request.setAttribute("contentPage", "reportForm.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }


        else if (page.equals("invoiceReport")) {

            String from = request.getParameter("from");
            String to = request.getParameter("to");

            request.setAttribute("from", from);
            request.setAttribute("to", to);

            request.setAttribute("contentPage", "invoiceReport.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }
        
        else if (page.equals("manageAdmin")) {
            request.setAttribute("contentPage", "manageAdmin.jsp");
            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }

        else if (page.equals("editAdmin")) {

            String id = request.getParameter("id");  // ⭐ JSP ला पाठवण्यासाठी मिळवले

            request.setAttribute("id", id);          // ⭐ editAdmin.jsp ला forward

            request.setAttribute("contentPage", "editAdmin.jsp");

            RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
            rd.forward(request, response);
            return;
        }


        
        



        // ✅ बाकी सर्व पेजेससाठी JSP directly दाखवा
        request.setAttribute("contentPage", page + ".jsp");
        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
        rd.forward(request, response);
    }
}
