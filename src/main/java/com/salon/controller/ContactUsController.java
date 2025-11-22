package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.model.Contact;
import com.salon.service.ContactService;

public class ContactUsController extends HttpServlet {

    private ContactService contactService = new ContactService();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Contact contact = contactService.getContactDetails();
        request.setAttribute("contact", contact);

        // ⭐ IMPORTANT: this loads updateContact.jsp inside admin.jsp
        request.setAttribute("contentPage", "updateContact.jsp");

        RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Contact contact = new Contact();
        contact.setAddress(request.getParameter("address"));
        contact.setMobile(request.getParameter("mobile"));
        contact.setEmail(request.getParameter("email"));
        contact.setTime(request.getParameter("time"));

        boolean isUpdated = contactService.updateContact(contact);

        if (isUpdated) {
            request.setAttribute("message", "Contact Info Updated Successfully!");
        } else {
            request.setAttribute("message", "Failed to Update Contact Info!");
        }

        doGet(request, response);  // reload page with updated content
    }
}
