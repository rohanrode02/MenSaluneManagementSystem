package com.salon.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;      // ResultSet सुद्धा import करणे गरजेचे आहे
import java.util.List;
import java.util.ArrayList;

import com.salon.model.Service;
import com.salon.util.DBConnection;




public class ServiceDAO {

    public boolean addService(Service service) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO services(service_name, description, cost) VALUES(?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, service.getServiceName());
            ps.setString(2, service.getDescription());
            ps.setDouble(3, service.getCost());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
                System.out.println("✅ Service added successfully!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
    
    public List<Service> getAllServices() {
        List<Service> list = new ArrayList<>();
        String sql = "SELECT * FROM services";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Service s = new Service();
                s.setId(rs.getInt("id"));
                s.setServiceName(rs.getString("service_name"));
                s.setDescription(rs.getString("description"));
                s.setCost(rs.getDouble("cost"));
                list.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Delete service by ID
    public boolean deleteService(int id) {
        String sql = "DELETE FROM services WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get single service (for edit)
    public Service getServiceById(int id) {
        Service s = null;
        String sql = "SELECT * FROM services WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                s = new Service();
                s.setId(rs.getInt("id"));
                s.setServiceName(rs.getString("service_name"));
                s.setDescription(rs.getString("description"));
                s.setCost(rs.getDouble("cost"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return s;
    }

    // Update service
    public boolean updateService(Service s) {
        String sql = "UPDATE services SET service_name=?, description=?, cost=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getServiceName());
            ps.setString(2, s.getDescription());
            ps.setDouble(3, s.getCost());
            ps.setInt(4, s.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
