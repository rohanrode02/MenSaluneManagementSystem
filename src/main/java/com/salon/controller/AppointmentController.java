package com.salon.controller;

import com.salon.model.Appointment;
import com.salon.service.AppointmentService;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AppointmentController extends HttpServlet {

    private AppointmentService service = new AppointmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Dropdown साठी services list मिळवा
        List<String> serviceNames = service.getAllServiceNames();
        request.setAttribute("serviceList", serviceNames);

        RequestDispatcher rd = request.getRequestDispatcher("appointment.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Appointment appt = new Appointment();
        appt.setName(request.getParameter("name"));
        appt.setPhone(request.getParameter("phone"));
        appt.setEmail(request.getParameter("email"));
        appt.setServiceName(request.getParameter("service"));
        appt.setDate(request.getParameter("appointmentDate"));
        appt.setTime(request.getParameter("appointment-time"));

        boolean saved = service.bookAppointment(appt);

        if (saved) {
            request.setAttribute("message", "Appointment booked successfully!");
        } else {
            request.setAttribute("message", "Failed to book appointment!");
        }

        doGet(request, response); // refresh with dropdown + message
    }
}
