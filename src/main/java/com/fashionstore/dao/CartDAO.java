package com.fashionstore.dao;

import com.fashionstore.model.Cart;

public interface CartDAO {

    // Create a cart for a new user
    boolean createCart(int userId);

    // Get cart by user id
    Cart getCartByUserId(int userId);

    // Get cart by cart id
    Cart getCartById(int cartId);

}