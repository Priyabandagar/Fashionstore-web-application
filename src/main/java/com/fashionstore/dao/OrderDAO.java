package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Order;

public interface OrderDAO {

    // Place a new order
    boolean placeOrder(Order order);

    // Get order by Order ID
    Order getOrderById(int orderId);

    // Get all orders of a user
    List<Order> getOrdersByUserId(int userId);

    // Update order status
    boolean updateOrderStatus(int orderId, String orderStatus);

    // Get latest order of a user (used after placing order)
    Order getLatestOrderByUserId(int userId);

}