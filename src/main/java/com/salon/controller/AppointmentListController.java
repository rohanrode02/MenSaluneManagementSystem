package com.salon.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;

import com.salon.dao.AppointmentDAO;
import com.salon.model.Appointment;

public class AppointmentListController extends HttpServlet {

    private AppointmentDAO dao = new AppointmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String type = request.getParameter("type");
        if (type == null) type = "all";

        String status;
        switch (type) {
            case "accepted":
                status = "ACCEPTED";
                break;
            case "rejected":
                status = "REJECTED";
                break;
            case "new":
                status = "NEW";
                break;
            default:
                status = "ALL";
                break;
        }

        // Get Appointment List
        List<Appointment> list = dao.getAppointmentsByStatus(status);
        request.setAttribute("appointments", list);

        // Decide which JSP to include inside admin.jsp
        String pageToLoad = switch (type) {
            case "accepted" -> "acceptedAppointment.jsp";
            case "rejected" -> "rejectedAppointment.jsp";
            case "new" -> "newAppointment.jsp";
            default -> "allAppointment.jsp";
        };

        // VERY IMPORTANT → load inside admin.jsp layout
        request.setAttribute("contentPage", pageToLoad);

        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
        rd.forward(request, response);
    }
}

