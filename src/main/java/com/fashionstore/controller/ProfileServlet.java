package com.fashionstore.controller;

import java.io.IOException;

import com.fashionstore.dao.UserDAO;
import com.fashionstore.daoimpl.UserDAOImpl;
import com.fashionstore.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {

        userDAO = new UserDAOImpl();

    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;

        }

        User sessionUser = (User) session.getAttribute("loggedInUser");

        // Fetch the latest data from the DB (in case it changed
        // since login)
        User user = userDAO.getUserById(sessionUser.getUserId());

        request.setAttribute("user", user);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/profile.jsp");

        dispatcher.forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;

        }

        User sessionUser = (User) session.getAttribute("loggedInUser");

        User user = new User();

        user.setUserId(sessionUser.getUserId());
        user.setFullName(request.getParameter("fullName"));
        user.setEmail(request.getParameter("email"));
        user.setPhoneNumber(request.getParameter("phoneNumber"));
        user.setHouseNo(request.getParameter("houseNo"));
        user.setArea(request.getParameter("area"));
        user.setCity(request.getParameter("city"));
        user.setState(request.getParameter("state"));
        user.setPincode(request.getParameter("pincode"));

        boolean updated = userDAO.updateUser(user);

        if (updated) {

            // Refresh the user stored in the session with the
            // latest details
            User updatedUser = userDAO.getUserById(user.getUserId());
            session.setAttribute("loggedInUser", updatedUser);

            request.setAttribute("success",
                    "Profile updated successfully.");
            request.setAttribute("user", updatedUser);

        } else {

            request.setAttribute("error",
                    "Unable to update profile. Please try again.");
            request.setAttribute("user", user);

        }

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/profile.jsp");

        dispatcher.forward(request, response);

    }

}