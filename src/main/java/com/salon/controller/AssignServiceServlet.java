package com.salon.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.util.DBConnection;

public class AssignServiceServlet extends HttpServlet {

    // ⭐ GET METHOD → customerList.jsp मधून यासाठी आवश्यक
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int customerId = Integer.parseInt(request.getParameter("customerId"));
        request.setAttribute("customerId", customerId);

        request.getRequestDispatcher("assignService.jsp").forward(request, response);
    }

    // ⭐ POST METHOD → Service Assign Logic
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int customerId = Integer.parseInt(request.getParameter("customerId"));
        int serviceId = Integer.parseInt(request.getParameter("serviceId"));

        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs;

        try {
            con = DBConnection.getConnection();

            // Step 1: Service take
            pst = con.prepareStatement("SELECT service_name, cost FROM services WHERE id=?");
            pst.setInt(1, serviceId);
            rs = pst.executeQuery();

            String serviceName = "";
            double cost = 0;

            if (rs.next()) {
                serviceName = rs.getString("service_name");
                cost = rs.getDouble("cost");
            }

            // Step 2: Create Appointment
            pst = con.prepareStatement(
                "INSERT INTO appointments (name, phone, email, service_name, date, time, status) "
                + "SELECT name, phone, email, ?, CURDATE(), CURTIME(), 'NEW' FROM customers WHERE id=?",
                Statement.RETURN_GENERATED_KEYS
            );
            pst.setString(1, serviceName);
            pst.setInt(2, customerId);
            pst.executeUpdate();

            rs = pst.getGeneratedKeys();
            int appointmentId = 0;
            if (rs.next()) {
                appointmentId = rs.getInt(1);
            }

            // Step 3: Create Invoice
         // Step 3: Create Invoice
            pst = con.prepareStatement(
                "INSERT INTO invoices (customer_id, appointment_id, total_amount, payment_status) " +
                "VALUES (?, ?, ?, 'Unpaid')",
                Statement.RETURN_GENERATED_KEYS
            );
            pst.setInt(1, customerId);  // ⭐ FIX
            pst.setInt(2, appointmentId);
            pst.setDouble(3, cost);
            pst.executeUpdate();

            rs = pst.getGeneratedKeys();
            int invoiceId = 0;
            if (rs.next()) {
                invoiceId = rs.getInt(1);
            }


            // Step 4: Insert into invoice_items
            pst = con.prepareStatement(
                "INSERT INTO invoice_items (invoice_id, service_id, price) VALUES (?, ?, ?)"
            );
            pst.setInt(1, invoiceId);
            pst.setInt(2, serviceId);
            pst.setDouble(3, cost);
            pst.executeUpdate();

            // ⭐ Step 5 → Redirect directly to invoice
            response.sendRedirect("adminPage?page=invoiceList");

            


        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
