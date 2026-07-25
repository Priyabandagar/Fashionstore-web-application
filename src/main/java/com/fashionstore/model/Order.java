package com.fashionstore.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

public class Order {

    // Number of days after the order date that delivery is expected
    public static final int ESTIMATED_DELIVERY_DAYS = 5;

    private int orderId;
    private int userId;
    private String recipientName;
    private String recipientPhone;
    private String recipientEmail;
    private BigDecimal totalAmount;
    private String houseNo;
    private String area;
    private String city;
    private String state;
    private String pincode;
    private String paymentMethod;
    private String orderStatus;
    private Timestamp orderDate;

    public Order() {

    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getRecipientName() {
        return recipientName;
    }

    public void setRecipientName(String recipientName) {
        this.recipientName = recipientName;
    }

    public String getRecipientPhone() {
        return recipientPhone;
    }

    public void setRecipientPhone(String recipientPhone) {
        this.recipientPhone = recipientPhone;
    }

    public String getRecipientEmail() {
        return recipientEmail;
    }

    public void setRecipientEmail(String recipientEmail) {
        this.recipientEmail = recipientEmail;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getHouseNo() {
        return houseNo;
    }

    public void setHouseNo(String houseNo) {
        this.houseNo = houseNo;
    }

    public String getArea() {
        return area;
    }

    public void setArea(String area) {
        this.area = area;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getPincode() {
        return pincode;
    }

    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    /**
     * Convenience method for JSPs - the order date plus a fixed
     * number of days, used as a simple estimated delivery date.
     */
    public LocalDate getEstimatedDeliveryDate() {

        if (orderDate == null) {
            return null;
        }

        return orderDate.toLocalDateTime()
                         .toLocalDate()
                         .plusDays(ESTIMATED_DELIVERY_DAYS);
    }

    /**
     * Convenience method for JSPs - combines the structured address
     * columns into a single display string.
     */
    public String getFullAddress() {
        return houseNo + ", " + area + ", " + city
                + ", " + state + " - " + pincode;
    }
}