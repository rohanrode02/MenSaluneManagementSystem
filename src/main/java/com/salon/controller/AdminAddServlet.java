package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.dao.AdminDAO;

public class AdminAddServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        try {
            com.salon.util.DBConnection.getConnection()
                .prepareStatement("INSERT INTO admin(username, password) VALUES('" + user + "','" + pass + "')")
                .executeUpdate();

            response.sendRedirect("adminPage?page=manageAdmin");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminPage?page=manageAdmin&msg=error");
        }
    }
}
