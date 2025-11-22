package com.salon.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import com.salon.util.DBConnection;

public class AssignMultipleServicesServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int customerId = Integer.parseInt(req.getParameter("customerId"));
        String[] serviceIds = req.getParameterValues("serviceIds");

        if (serviceIds == null || serviceIds.length == 0) {
            req.setAttribute("msg", "Please select at least one service!");
            req.getRequestDispatcher("assignService.jsp?customerId=" + customerId).forward(req, resp);
            return;
        }

        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();

            double totalAmount = 0;
            int appointmentId = 0;

            pst = con.prepareStatement(
                "INSERT INTO appointments (name, phone, email, service_name, date, time, status) "
                + "SELECT name, phone, email, 'MULTIPLE', CURDATE(), CURTIME(), 'NEW' FROM customers WHERE id=?",
                Statement.RETURN_GENERATED_KEYS
            );
            pst.setInt(1, customerId);
            pst.executeUpdate();

            rs = pst.getGeneratedKeys();
            if (rs.next()) appointmentId = rs.getInt(1);

            pst = con.prepareStatement(
                "INSERT INTO invoices (customer_id, appointment_id, total_amount, payment_status) "
                + "VALUES (?, ?, 0, 'Unpaid')",
                Statement.RETURN_GENERATED_KEYS
            );
            pst.setInt(1, customerId);
            pst.setInt(2, appointmentId);
            pst.executeUpdate();

            rs = pst.getGeneratedKeys();
            int invoiceId = 0;
            if (rs.next()) invoiceId = rs.getInt(1);

            pst = con.prepareStatement("SELECT cost FROM services WHERE id=?");
            PreparedStatement itemInsert = con.prepareStatement(
                "INSERT INTO invoice_items (invoice_id, service_id, price) VALUES (?, ?, ?)"
            );

            for (String sid : serviceIds) {

                int serviceId = Integer.parseInt(sid);
                pst.setInt(1, serviceId);
                rs = pst.executeQuery();

                if (rs.next()) {
                    double price = rs.getDouble("cost");
                    totalAmount += price;

                    itemInsert.setInt(1, invoiceId);
                    itemInsert.setInt(2, serviceId);
                    itemInsert.setDouble(3, price);
                    itemInsert.executeUpdate();
                }
            }

            pst = con.prepareStatement("UPDATE invoices SET total_amount=? WHERE id=?");
            pst.setDouble(1, totalAmount);
            pst.setInt(2, invoiceId);
            pst.executeUpdate();

            // ⭐ admin layout मध्ये invoiceList.jsp उघडण्यासाठी
            resp.sendRedirect("adminPage?page=invoiceList");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Error: " + e.getMessage());
        }
    }
}
