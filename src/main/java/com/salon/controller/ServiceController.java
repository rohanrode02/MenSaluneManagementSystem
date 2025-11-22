package com.salon.controller;

import com.salon.dao.ServiceDAO;
import com.salon.model.Service;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ServiceController extends HttpServlet {

    private ServiceDAO dao = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Service> services = dao.getAllServices();
        request.setAttribute("serviceList", services);

        RequestDispatcher rd = request.getRequestDispatcher("serviceList.jsp");
        rd.forward(request, response);
    }
}
