package com.salon.dao;

import com.salon.model.Appointment;
import com.salon.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {

    public List<String> getAllServiceNames() {
        List<String> services = new ArrayList<>();
        String query = "SELECT service_name FROM services";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                services.add(rs.getString("service_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return services;
    }

    public boolean saveAppointment(Appointment appt) {
        String query = "INSERT INTO appointments(name, phone, email, service_name, date, time) VALUES (?, ?, ?, ?, ?, ?)";
        boolean result = false;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, appt.getName());
            ps.setString(2, appt.getPhone());
            ps.setString(3, appt.getEmail());
            ps.setString(4, appt.getServiceName());
            ps.setString(5, appt.getDate());
            ps.setString(6, appt.getTime());

            int rows = ps.executeUpdate();
            result = rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
    
    public List<Appointment> getAppointmentsByStatus(String status) {
        List<Appointment> list = new ArrayList<>();
        String sql = "SELECT * FROM appointments";

        // जर status filter वापरायचा असेल (आणि column असेल)
        if (!status.equalsIgnoreCase("ALL")) {
            sql = "SELECT * FROM appointments WHERE status=?";
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (!status.equalsIgnoreCase("ALL")) {
                ps.setString(1, status);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Appointment ap = new Appointment();
                ap.setId(rs.getInt("id"));
                ap.setName(rs.getString("name"));
                ap.setPhone(rs.getString("phone"));
                ap.setEmail(rs.getString("email"));
                ap.setServiceName(rs.getString("service_name"));
                ap.setDate(rs.getString("date"));
                ap.setTime(rs.getString("time"));
                
                try {
                    ap.setStatus(rs.getString("status"));
                } catch (SQLException e) {
                    ap.setStatus("N/A");
                }

                list.add(ap);
            }

            System.out.println("✅ Total appointments fetched: " + list.size());

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE appointments SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

}
