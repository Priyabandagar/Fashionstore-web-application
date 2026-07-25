package com.fashionstore.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.CartItemDAO;
import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.OrderItemDAO;
import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.daoimpl.CartDAOImpl;
import com.fashionstore.daoimpl.CartItemDAOImpl;
import com.fashionstore.daoimpl.OrderDAOImpl;
import com.fashionstore.daoimpl.OrderItemDAOImpl;
import com.fashionstore.daoimpl.ProductVariantDAOImpl;
import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private CartItemDAO cartItemDAO;
    private OrderDAO orderDAO;
    private OrderItemDAO orderItemDAO;
    private ProductVariantDAO variantDAO;

    @Override
    public void init() throws ServletException {

        cartDAO = new CartDAOImpl();
        cartItemDAO = new CartItemDAOImpl();
        orderDAO = new OrderDAOImpl();
        orderItemDAO = new OrderItemDAOImpl();
        variantDAO = new ProductVariantDAOImpl();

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

        User user = (User) session.getAttribute("loggedInUser");

        Cart cart = cartDAO.getCartByUserId(user.getUserId());

        if (cart == null) {

            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> cartItems =
                cartItemDAO.getCartItems(cart.getCartId());

        if (cartItems.isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        BigDecimal totalAmount = BigDecimal.ZERO;

        for (CartItem item : cartItems) {

            BigDecimal itemTotal =
                    BigDecimal.valueOf(item.getPrice())
                    .multiply(BigDecimal.valueOf(item.getQuantity()));

            totalAmount = totalAmount.add(itemTotal);

        }

        Order order = new Order();

        order.setUserId(user.getUserId());

        order.setTotalAmount(totalAmount);

        // Recipient details (editable - lets the buyer order for someone else)
        String recipientName = request.getParameter("fullName");
        String recipientPhone = request.getParameter("phone");
        String recipientEmail = request.getParameter("email");

        order.setRecipientName(recipientName);
        order.setRecipientPhone(recipientPhone);
        order.setRecipientEmail(recipientEmail);

        // Structured address fields
        String houseNo = request.getParameter("houseNo");
        String area = request.getParameter("area");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pinCode = request.getParameter("pinCode");

        order.setHouseNo(houseNo);
        order.setArea(area);
        order.setCity(city);
        order.setState(state);
        order.setPincode(pinCode);

        String paymentMethod =
                request.getParameter("paymentMethod");

        order.setPaymentMethod(paymentMethod);

        order.setOrderStatus("Processing");

        boolean orderPlaced = orderDAO.placeOrder(order);

        if (!orderPlaced) {

            session.setAttribute("checkoutError",
                    "We couldn't place your order. Please check your "
                    + "details and try again, or contact support if "
                    + "this keeps happening.");

            response.sendRedirect(request.getContextPath() + "/checkout");
            return;

        }

        Order latestOrder =
                orderDAO.getLatestOrderByUserId(user.getUserId());

        int orderId = latestOrder.getOrderId();
        // Save Order Items

        for (CartItem item : cartItems) {

            OrderItem orderItem = new OrderItem();

            orderItem.setOrderId(orderId);
            orderItem.setVariantId(item.getVariantId());
            orderItem.setQuantity(item.getQuantity());

            orderItem.setPrice(
                    BigDecimal.valueOf(item.getPrice()));

            orderItemDAO.addOrderItem(orderItem);

            // Update Stock

            ProductVariant variant =
                    variantDAO.getVariantById(item.getVariantId());

            if (variant != null) {

                variantDAO.updateStock(
                        item.getVariantId(),
                        item.getQuantity());

            }

        }

        // Clear Cart

        cartItemDAO.clearCart(cart.getCartId());

        // Redirect to Success Page

        response.sendRedirect(
                request.getContextPath()
                + "/order-success");

    }

}