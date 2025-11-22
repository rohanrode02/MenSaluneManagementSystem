package com.salon.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.salon.util.DBConnection;

public class AdminDAO {

    public boolean validateAdmin(String username, String password) {
        boolean status = false;
        String sql = "SELECT * FROM admin WHERE username=? AND password=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                status = rs.next();  // login success if at least one row
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}
