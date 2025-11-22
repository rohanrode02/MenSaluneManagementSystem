package com.salon.controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import com.salon.dao.PageDAO;
import com.salon.model.Page;

public class AboutDisplayServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PageDAO dao = new PageDAO();
        Page about = dao.getPage(); // about table मधला data घेते

        request.setAttribute("about", about);

        // index.jsp ला forward करा
        RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
        rd.forward(request, response);
    }
}
