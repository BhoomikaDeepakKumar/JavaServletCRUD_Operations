package com.user.servlet;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import com.user.dao.UserDAO;
import com.user.model.User;

public class DisplayServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        List<User> list = UserDAO.getAllUsers();
        req.setAttribute("list", list);
        RequestDispatcher rd = req.getRequestDispatcher("display.jsp");
        rd.forward(req, res);
    }
}