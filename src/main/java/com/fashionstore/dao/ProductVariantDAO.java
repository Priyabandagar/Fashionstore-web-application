package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.ProductVariant;

public interface ProductVariantDAO {

    // Get all available sizes of a product
    List<ProductVariant> getVariantsByProductId(int productId);

    // Get a particular variant
    ProductVariant getVariantById(int variantId);

    // Get a variant by Product and Size
    ProductVariant getVariantByProductAndSize(int productId, String size);

    // Update stock after placing an order
    boolean updateStock(int variantId, int quantity);

}