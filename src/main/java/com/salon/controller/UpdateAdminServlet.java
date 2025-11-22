package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateAdminServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("admin_id");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection con = com.salon.util.DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "UPDATE admin SET username=?, password=? WHERE admin_id=?");

            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, id);

            ps.executeUpdate();

            response.sendRedirect("adminPage?page=manageAdmin");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminPage?page=manageAdmin&msg=error");
        }
    }
}
