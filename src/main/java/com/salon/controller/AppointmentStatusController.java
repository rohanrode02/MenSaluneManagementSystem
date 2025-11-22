package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

import com.salon.dao.AppointmentDAO;

public class AppointmentStatusController extends HttpServlet {

    private AppointmentDAO dao = new AppointmentDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action"); // accept or reject

        String status = "NEW";
        if ("accept".equalsIgnoreCase(action)) status = "ACCEPTED";
        else if ("reject".equalsIgnoreCase(action)) status = "REJECTED";

        boolean updated = dao.updateStatus(id, status);

        if (updated) {
            System.out.println("✅ Appointment " + id + " updated to " + status);
        } else {
            System.out.println("❌ Failed to update appointment");
        }

        response.sendRedirect("appointmentList?type=new");
    }
}
