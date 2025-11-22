package com.salon.controller;

import com.salon.dao.ServiceDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;


public class DeleteServiceServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            System.out.println("DeleteServiceServlet received id = " + id);

            ServiceDAO dao = new ServiceDAO();
            boolean deleted = dao.deleteService(id);

            if (deleted) {
                response.sendRedirect(request.getContextPath() + "/adminPage?page=manageServices&msg=deleted");
                System.out.println("🟦 Delete Request Received for ID: " + id);

            } else {
                response.sendRedirect(request.getContextPath() + "/adminPage?page=manageServices&msg=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/adminPage?page=manageServices&msg=error");
        }
    }
}
