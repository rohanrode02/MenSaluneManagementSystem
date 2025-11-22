package com.salon.dao;

import com.salon.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InvoiceDAO {

    public int createInvoiceForAppointment(int appointmentId) throws SQLException {
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;
        int invoiceId = 0;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // 1) Get appointment's customer_id
            pst = con.prepareStatement("SELECT customer_id FROM invoices WHERE appointment_id = ?");
            // NOTE: if you did NOT create invoices earlier, fetch customer_id from appointments table
            // Let's try appointments table:
            pst = con.prepareStatement("SELECT customer_id FROM appointments WHERE id = ?");
            pst.setInt(1, appointmentId);
            rs = pst.executeQuery();

            Integer customerId = null;
            if (rs.next()) {
                customerId = rs.getInt("customer_id");
                if (rs.wasNull()) customerId = null;
            }

            // if customer_id is null, you might want to leave it NULL or fetch by linking phone/email etc.
            // 2) Read appointment_services
            pst = con.prepareStatement("SELECT service_id, price FROM appointment_services WHERE appointment_id = ?");
            pst.setInt(1, appointmentId);
            rs = pst.executeQuery();

            List<Integer> serviceIds = new ArrayList<>();
            List<Double> prices = new ArrayList<>();
            double total = 0;
            while (rs.next()) {
                serviceIds.add(rs.getInt("service_id"));
                prices.add(rs.getDouble("price"));
                total += rs.getDouble("price");
            }

            if (serviceIds.isEmpty()) {
                throw new SQLException("No services found for appointment " + appointmentId);
            }

            // 3) Insert invoice
            pst = con.prepareStatement(
                "INSERT INTO invoices (customer_id, appointment_id, total_amount, payment_status) VALUES (?, ?, ?, 'Unpaid')",
                Statement.RETURN_GENERATED_KEYS
            );

            if (customerId == null) pst.setNull(1, java.sql.Types.INTEGER);
            else pst.setInt(1, customerId);

            pst.setInt(2, appointmentId);
            pst.setDouble(3, total);
            pst.executeUpdate();

            rs = pst.getGeneratedKeys();
            if (rs.next()) {
                invoiceId = rs.getInt(1);
            } else {
                throw new SQLException("Failed to create invoice (no id returned).");
            }

            // 4) Insert invoice_items
            pst = con.prepareStatement("INSERT INTO invoice_items (invoice_id, service_id, price) VALUES (?, ?, ?)");

            for (int i = 0; i < serviceIds.size(); i++) {
                pst.setInt(1, invoiceId);
                pst.setInt(2, serviceIds.get(i));
                pst.setDouble(3, prices.get(i));
                pst.executeUpdate();
            }

            // 5) Update appointment status = ACCEPTED
            pst = con.prepareStatement("UPDATE appointments SET status='ACCEPTED' WHERE id = ?");
            pst.setInt(1, appointmentId);
            pst.executeUpdate();

            // 6) Optionally delete appointment_services (cleanup)
            pst = con.prepareStatement("DELETE FROM appointment_services WHERE appointment_id = ?");
            pst.setInt(1, appointmentId);
            pst.executeUpdate();

            con.commit();
            return invoiceId;

        } catch (Exception e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            throw new SQLException(e);
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (pst != null) pst.close(); } catch (SQLException e) {}
            try { if (con != null) con.setAutoCommit(true); } catch (SQLException e) {}
        }
    }
}
