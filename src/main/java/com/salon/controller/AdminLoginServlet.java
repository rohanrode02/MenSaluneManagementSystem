package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.service.AdminService;

public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AdminService adminService;

    public void init() {
        adminService = new AdminService();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        boolean isValid = adminService.login(username, password);

        if (isValid) {
            // ✅ Session create and store admin name
            HttpSession session = request.getSession();
            session.setAttribute("adminName", username);

            response.sendRedirect("admin.jsp");
        } else {
            request.setAttribute("errorMessage", "Invalid Username or Password!");
            RequestDispatcher rd = request.getRequestDispatcher("admin-login.jsp");
            rd.forward(request, response);
        }
    }
}
