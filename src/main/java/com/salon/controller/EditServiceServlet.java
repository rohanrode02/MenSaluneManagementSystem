package com.salon.controller;

import com.salon.dao.ServiceDAO;
import com.salon.model.Service;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class EditServiceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        ServiceDAO dao = new ServiceDAO();
        Service s = dao.getServiceById(id);

        request.setAttribute("service", s);

        // ⭐ IMPORTANT: Load inside admin.jsp
        request.setAttribute("contentPage", "editService.jsp");

        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Service s = new Service();
        s.setId(Integer.parseInt(request.getParameter("id")));
        s.setServiceName(request.getParameter("serviceName"));
        s.setDescription(request.getParameter("description"));
        s.setCost(Double.parseDouble(request.getParameter("cost")));

        ServiceDAO dao = new ServiceDAO();
        dao.updateService(s);

        response.sendRedirect("manageServices");
    }
}
