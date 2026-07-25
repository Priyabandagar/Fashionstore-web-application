package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.OrderItemDAO;
import com.fashionstore.daoimpl.OrderDAOImpl;
import com.fashionstore.daoimpl.OrderItemDAOImpl;
import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;
import com.fashionstore.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/order-details")
public class OrderDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDAO orderDAO;
    private OrderItemDAO orderItemDAO;

    @Override
    public void init() throws ServletException {

        orderDAO = new OrderDAOImpl();
        orderItemDAO = new OrderItemDAOImpl();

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

        User user = (User) session.getAttribute("loggedInUser");

        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/my-orders");
            return;

        }

        int orderId = Integer.parseInt(id);

        Order order = orderDAO.getOrderById(orderId);

        if (order == null ||
                order.getUserId() != user.getUserId()) {

            response.sendRedirect(request.getContextPath() + "/my-orders");
            return;

        }

        List<OrderItem> orderItems =
                orderItemDAO.getOrderItems(orderId);

        request.setAttribute("order", order);
        request.setAttribute("orderItems", orderItems);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/order-details.jsp");

        dispatcher.forward(request, response);

    }

}