package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.dao.PageDAO;
import com.salon.model.Page;

public class UpdatePageServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("pageTitle");
        String description = request.getParameter("pageDescription");

        Page page = new Page();
        page.setPageTitle(title);
        page.setPageDescription(description);

        PageDAO dao = new PageDAO();
        boolean result = dao.updatePage(page);

        if (result) {
            response.sendRedirect("adminPage?page=aboutUs&msg=Page+Updated+Successfully");
        } else {
            response.sendRedirect("adminPage?page=aboutUs&msg=Error+Updating+Page");
        }
    }
}
