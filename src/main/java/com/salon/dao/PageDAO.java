package com.salon.dao;

import java.sql.*;
import com.salon.model.Page;
import com.salon.util.DBConnection;

public class PageDAO {

    public boolean updatePage(Page page) {
        boolean status = false;
        String sql = "UPDATE about SET page_title=?, page_description=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, page.getPageTitle());
            ps.setString(2, page.getPageDescription());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public Page getPage() {
        Page p = null;
        String sql = "SELECT * FROM about LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                p = new Page();
                p.setPageTitle(rs.getString("page_title"));
                p.setPageDescription(rs.getString("page_description"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }
}
