package com.salon.controller;

import com.salon.dao.ContactDAO;
import com.salon.model.Contact;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ContactServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ContactDAO dao = new ContactDAO();
        Contact contact = dao.getContact();  // contact_us मधून डेटा मिळेल

        request.setAttribute("contact", contact);

        RequestDispatcher rd = request.getRequestDispatcher("contact.jsp");
        rd.forward(request, response);
    }
}
