package com.fashionstore.util;

import java.util.List;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.daoimpl.ProductDAOImpl;
import com.fashionstore.model.Product;

public class TestProductDAO {

    public static void main(String[] args) {

        ProductDAO productDAO = new ProductDAOImpl();

        List<Product> products = productDAO.getAllProducts();

        if (products.isEmpty()) {

            System.out.println("No Products Found");

        } else {

            System.out.println("========= PRODUCT LIST =========");

            for (Product product : products) {

                System.out.println("Product ID      : " + product.getProductId());
                System.out.println("Category ID     : " + product.getCategoryId());
                System.out.println("Product Name    : " + product.getProductName());
                System.out.println("Brand           : " + product.getBrand());
                System.out.println("Description     : " + product.getDescription());
                System.out.println("Product Image   : " + product.getProductImage());

                System.out.println("---------------------------------------");
            }
        }
    }
}