package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.OrderItem;

public interface OrderItemDAO {

    // Add a single item to an order
    boolean addOrderItem(OrderItem orderItem);

    // Get all items of an order
    List<OrderItem> getOrderItems(int orderId);

    // Delete all items of an order (optional for future use)
    boolean deleteOrderItems(int orderId);

}