package com.user.servlet;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import com.user.dao.UserDAO;
import com.user.model.User;

public class UpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        User u = new User();
        u.setId(Integer.parseInt(req.getParameter("id")));
        u.setName(req.getParameter("name"));
        u.setEmail(req.getParameter("email"));
        u.setPassword(req.getParameter("password"));

        UserDAO.update(u);
        res.sendRedirect("DisplayServlet");
    }
}