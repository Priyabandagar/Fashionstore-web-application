package com.fashionstore.model;

import java.math.BigDecimal;

public class ProductVariant {

    private int variantId;
    private int productId;
    private String size;
    private BigDecimal price;
    private int stockQuantity;
    private String sku;

    public ProductVariant() {

    }

    public ProductVariant(int variantId, int productId, String size,
                          BigDecimal price, int stockQuantity, String sku) {

        this.variantId = variantId;
        this.productId = productId;
        this.size = size;
        this.price = price;
        this.stockQuantity = stockQuantity;
        this.sku = sku;
    }

    public int getVariantId() {
        return variantId;
    }

    public void setVariantId(int variantId) {
        this.variantId = variantId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public int getStockQuantity() {
        return stockQuantity;
    }

    public void setStockQuantity(int stockQuantity) {
        this.stockQuantity = stockQuantity;
    }

    public String getSku() {
        return sku;
    }

    public void setSku(String sku) {
        this.sku = sku;
    }
}