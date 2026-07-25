package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.CartItemDAO;
import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.daoimpl.CartDAOImpl;
import com.fashionstore.daoimpl.CartItemDAOImpl;
import com.fashionstore.daoimpl.ProductVariantDAOImpl;
import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;
    private CartItemDAO cartItemDAO;
    private ProductVariantDAO productVariantDAO;

    @Override
    public void init() throws ServletException {

        cartDAO = new CartDAOImpl();
        cartItemDAO = new CartItemDAOImpl();
        productVariantDAO = new ProductVariantDAOImpl();

    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "view";
        }

        switch (action) {

        case "view":
            viewCart(request, response);
            break;

        case "remove":
            removeCartItem(request, response);
            break;

        default:
            viewCart(request, response);

        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {

            response.sendRedirect(request.getContextPath() + "/cart");
            return;

        }

        switch (action) {

        case "add":
            addToCart(request, response);
            break;

        case "buyNow":
            buyNow(request, response);
            break;

        case "update":
            updateCart(request, response);
            break;

        default:
            response.sendRedirect(request.getContextPath() + "/cart");

        }

    }

    /**
     * Adds a single variant/quantity to the cart and returns the
     * matching CartItem, or null if the variant doesn't exist.
     * Shared by both "Add To Cart" and "Buy Now".
     */
    private CartItem addVariantToCart(HttpServletRequest request,
            User user) {

        int productId =
                Integer.parseInt(request.getParameter("productId"));

        String size = request.getParameter("size");

        int quantity =
                Integer.parseInt(request.getParameter("quantity"));

        ProductVariant variant =
                productVariantDAO.getVariantByProductAndSize(productId, size);

        if (variant == null) {
            return null;
        }

        Cart cart = cartDAO.getCartByUserId(user.getUserId());

        if (cart == null) {

            cartDAO.createCart(user.getUserId());

            cart = cartDAO.getCartByUserId(user.getUserId());

        }

        CartItem existingItem =
                cartItemDAO.getCartItem(cart.getCartId(),
                        variant.getVariantId());

        if (existingItem != null) {

            int newQuantity =
                    existingItem.getQuantity() + quantity;

            cartItemDAO.updateQuantity(
                    existingItem.getCartItemId(),
                    newQuantity);

        } else {

            CartItem cartItem = new CartItem();

            cartItem.setCartId(cart.getCartId());
            cartItem.setVariantId(variant.getVariantId());
            cartItem.setQuantity(quantity);

            cartItemDAO.addToCart(cartItem);

        }

        return cartItemDAO.getCartItem(cart.getCartId(),
                variant.getVariantId());

    }

    private void viewCart(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;

        }

        User user = (User) session.getAttribute("loggedInUser");

        Cart cart = cartDAO.getCartByUserId(user.getUserId());

        if (cart == null) {

            cartDAO.createCart(user.getUserId());
            cart = cartDAO.getCartByUserId(user.getUserId());

        }

        List<CartItem> cartItems =
                cartItemDAO.getCartItems(cart.getCartId());

        request.setAttribute("cartItems", cartItems);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/cart.jsp");

        dispatcher.forward(request, response);

    }

    private void addToCart(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;

        }

        User user = (User) session.getAttribute("loggedInUser");

        int productId =
                Integer.parseInt(request.getParameter("productId"));

        CartItem item = addVariantToCart(request, user);

        if (item == null) {

            response.sendRedirect(request.getContextPath()
                    + "/product?id=" + productId);

            return;

        }

        response.sendRedirect(request.getContextPath()
                + "/cart?action=view");

    }

    private void buyNow(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;

        }

        User user = (User) session.getAttribute("loggedInUser");

        int productId =
                Integer.parseInt(request.getParameter("productId"));

        CartItem item = addVariantToCart(request, user);

        if (item == null) {

            response.sendRedirect(request.getContextPath()
                    + "/product?id=" + productId);

            return;

        }

        // Skip the cart page and go straight to checkout
        response.sendRedirect(request.getContextPath() + "/checkout");

    }
    private void updateCart(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int cartItemId =
                Integer.parseInt(request.getParameter("cartItemId"));

        int quantity =
                Integer.parseInt(request.getParameter("quantity"));

        if (quantity <= 0) {

            cartItemDAO.removeCartItem(cartItemId);

        } else {

            cartItemDAO.updateQuantity(cartItemId, quantity);

        }

        response.sendRedirect(request.getContextPath()
                + "/cart?action=view");

    }

    private void removeCartItem(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int cartItemId =
                Integer.parseInt(request.getParameter("cartItemId"));

        cartItemDAO.removeCartItem(cartItemId);

        response.sendRedirect(request.getContextPath()
                + "/cart?action=view");

    }

}