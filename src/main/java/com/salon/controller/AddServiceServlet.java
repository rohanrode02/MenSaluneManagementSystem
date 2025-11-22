package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.dao.ServiceDAO;
import com.salon.model.Service;

public class AddServiceServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ form मधून values घेणे
        String serviceName = request.getParameter("serviceName");
        String description = request.getParameter("description");
        String costStr = request.getParameter("cost");

        double cost = 0;
        try {
            cost = Double.parseDouble(costStr);
        } catch (NumberFormatException e) {
            cost = 0;
        }

        // ✅ model object तयार करणे
        Service service = new Service();
        service.setServiceName(serviceName);
        service.setDescription(description);
        service.setCost(cost);

        // ✅ DAO call करणे
        ServiceDAO dao = new ServiceDAO();
        boolean success = dao.addService(service);

        // ✅ message तयार करणे
        String message = success ? "Service added successfully!" : "Failed to add service.";

        // ✅ attribute set करणे
        request.setAttribute("message", message);
        request.setAttribute("contentPage", "addServices.jsp");

        // ✅ forward करणे admin.jsp ला (layout मध्ये दाखवण्यासाठी)
        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
        rd.forward(request, response);
    }

    // optional: जर कुणी GET ने hit केलं तर error नको म्हणून
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("adminPage?page=addServices");
    }
}
