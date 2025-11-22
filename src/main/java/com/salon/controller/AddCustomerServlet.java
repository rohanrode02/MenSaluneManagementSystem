package com.salon.controller;

import com.salon.dao.CustomerDAO;
import com.salon.model.Customer;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class AddCustomerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {

        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");

        Customer customer = new Customer(name, phone, email);
        CustomerDAO dao = new CustomerDAO();

        boolean isAdded = dao.addCustomer(customer);

        if (isAdded) {
            req.getSession().setAttribute("msg", "Customer added successfully!");
        } else {
            req.getSession().setAttribute("msg", "Failed to add customer!");
        }

        // Redirect back to admin layout
        resp.sendRedirect("adminPage?page=addCustomer");
    }
}
