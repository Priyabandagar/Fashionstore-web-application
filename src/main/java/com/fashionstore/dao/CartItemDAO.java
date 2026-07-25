package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.CartItem;

public interface CartItemDAO {

    // Add a product to the cart
    boolean addToCart(CartItem cartItem);

    // Get all items in a cart
    List<CartItem> getCartItems(int cartId);

    // Get a specific cart item
    CartItem getCartItem(int cartId, int variantId);

    // Update quantity of a cart item
    boolean updateQuantity(int cartItemId, int quantity);

    // Remove a single item from the cart
    boolean removeCartItem(int cartItemId);

    // Remove all items from the cart
    boolean clearCart(int cartId);

}