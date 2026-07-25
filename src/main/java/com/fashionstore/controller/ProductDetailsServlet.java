package com.fashionstore.controller;

import java.io.IOException;
import java.util.List;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.daoimpl.ProductDAOImpl;
import com.fashionstore.daoimpl.ProductVariantDAOImpl;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/product")
public class ProductDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;
    private ProductVariantDAO productVariantDAO;

    @Override
    public void init() throws ServletException {

        productDAO = new ProductDAOImpl();
        productVariantDAO = new ProductVariantDAOImpl();

    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || id.isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/products");
            return;

        }

        int productId = Integer.parseInt(id);

        Product product = productDAO.getProductById(productId);

        if (product == null) {

            response.sendRedirect(request.getContextPath() + "/products");
            return;

        }

        // Fetch all available variants for this product
        List<ProductVariant> variants =
                productVariantDAO.getVariantsByProductId(productId);

        request.setAttribute("product", product);
        request.setAttribute("variants", variants);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/product-details.jsp");

        dispatcher.forward(request, response);

    }

}