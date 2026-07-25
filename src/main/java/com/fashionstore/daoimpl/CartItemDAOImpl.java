package com.fashionstore.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.fashionstore.dao.CartItemDAO;
import com.fashionstore.model.CartItem;
import com.fashionstore.util.DBConnection;

public class CartItemDAOImpl implements CartItemDAO {

    private Connection connection;

    public CartItemDAOImpl() {
        connection = DBConnection.getConnection();
    }

    @Override
    public boolean addToCart(CartItem cartItem) {

        String sql = "INSERT INTO cart_items(cart_id, variant_id, quantity) VALUES (?, ?, ?)";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, cartItem.getCartId());
            ps.setInt(2, cartItem.getVariantId());
            ps.setInt(3, cartItem.getQuantity());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public List<CartItem> getCartItems(int cartId) {

        List<CartItem> cartItems = new ArrayList<>();

        String sql =
                "SELECT ci.cart_item_id, ci.cart_id, ci.variant_id, ci.quantity, " +
                "pv.size, pv.price, " +
                "p.product_name, p.product_image " +
                "FROM cart_items ci " +
                "JOIN product_variants pv ON ci.variant_id = pv.variant_id " +
                "JOIN products p ON pv.product_id = p.product_id " +
                "WHERE ci.cart_id = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, cartId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                CartItem item = new CartItem();

                item.setCartItemId(rs.getInt("cart_item_id"));
                item.setCartId(rs.getInt("cart_id"));
                item.setVariantId(rs.getInt("variant_id"));
                item.setQuantity(rs.getInt("quantity"));

                item.setProductName(rs.getString("product_name"));
                item.setProductImage(rs.getString("product_image"));
                item.setSize(rs.getString("size"));
                item.setPrice(rs.getDouble("price"));

                cartItems.add(item);

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return cartItems;

    }

    @Override
    public CartItem getCartItem(int cartId, int variantId) {

        String sql =
                "SELECT ci.cart_item_id, ci.cart_id, ci.variant_id, ci.quantity, " +
                "pv.size, pv.price, " +
                "p.product_name, p.product_image " +
                "FROM cart_items ci " +
                "JOIN product_variants pv ON ci.variant_id = pv.variant_id " +
                "JOIN products p ON pv.product_id = p.product_id " +
                "WHERE ci.cart_id = ? AND ci.variant_id = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, cartId);
            ps.setInt(2, variantId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                CartItem item = new CartItem();

                item.setCartItemId(rs.getInt("cart_item_id"));
                item.setCartId(rs.getInt("cart_id"));
                item.setVariantId(rs.getInt("variant_id"));
                item.setQuantity(rs.getInt("quantity"));

                item.setProductName(rs.getString("product_name"));
                item.setProductImage(rs.getString("product_image"));
                item.setSize(rs.getString("size"));
                item.setPrice(rs.getDouble("price"));

                return item;

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;

    }

    @Override
    public boolean updateQuantity(int cartItemId, int quantity) {

        String sql = "UPDATE cart_items SET quantity=? WHERE cart_item_id=?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, quantity);
            ps.setInt(2, cartItemId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;

    }

    @Override
    public boolean removeCartItem(int cartItemId) {

        String sql = "DELETE FROM cart_items WHERE cart_item_id=?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, cartItemId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;

    }

    @Override
    public boolean clearCart(int cartId) {

        String sql = "DELETE FROM cart_items WHERE cart_id=?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setInt(1, cartId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;

    }

}