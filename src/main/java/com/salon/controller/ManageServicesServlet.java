package com.salon.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.dao.ServiceDAO;
import com.salon.model.Service;

public class ManageServicesServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ServiceDAO dao = new ServiceDAO();
        List<Service> servicesList = dao.getAllServices(); // ✅ DB मधून सर्व data घ्या

        // ✅ Data request मध्ये ठेवा
        request.setAttribute("servicesList", servicesList);

        // ✅ admin.jsp ला forward करा layout सहित
        request.setAttribute("contentPage", "manageServices.jsp");
        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
        rd.forward(request, response);
    }
}
