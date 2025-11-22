package com.salon.dao;

import java.sql.*;
import com.salon.model.Contact;
import com.salon.util.DBConnection;

public class ContactDAO {

    public Contact getContact() {
        Contact contact = null;
        String sql = "SELECT * FROM contact_us WHERE id = 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                contact = new Contact();
                contact.setId(rs.getInt("id"));
                contact.setAddress(rs.getString("address"));
                contact.setMobile(rs.getString("mobile"));
                contact.setEmail(rs.getString("email"));
                contact.setTime(rs.getString("timing"));  // 👈 corrected
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contact;
    }
    

    public boolean updateContact(Contact contact) {
        boolean status = false;
        String sql = "UPDATE contact_us SET address=?, mobile=?, email=?, timing=? WHERE id=1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, contact.getAddress());
            ps.setString(2, contact.getMobile());
            ps.setString(3, contact.getEmail());
            ps.setString(4, contact.getTime());

            int updated = ps.executeUpdate();
            if (updated > 0) status = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    
    public Contact getContactInfo() {
        Contact c = null;

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM contact_info LIMIT 1");
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                c = new Contact();
                c.setAddress(rs.getString("address"));
                c.setMobile(rs.getString("mobile"));
                c.setEmail(rs.getString("email"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return c;
    }
    


}
