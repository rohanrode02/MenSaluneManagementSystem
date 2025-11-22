package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteAdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        try {
            Connection con = com.salon.util.DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM admin WHERE admin_id=?");
            ps.setString(1, id);
            ps.executeUpdate();

            response.sendRedirect("adminPage?page=manageAdmin");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminPage?page=manageAdmin&msg=deleteError");
        }
    }
}
