<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.fashionstore.model.CartItem"%>
<%@ page import="com.fashionstore.model.User"%>

<%
User user = (User)session.getAttribute("loggedInUser");

if(user == null){

    response.sendRedirect(request.getContextPath()+"/login");
    return;
}

List<CartItem> cartItems =
(List<CartItem>)request.getAttribute("cartItems");

Object grandTotalObj = request.getAttribute("grandTotal");
double grandTotal = (grandTotalObj != null) ? (Double) grandTotalObj : 0.0;

String checkoutError = (String) session.getAttribute("checkoutError");
session.removeAttribute("checkoutError");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Checkout | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/checkout.css">

</head>

<body>

<jsp:include page="partials/navbar.jsp"/>

<section class="checkout-page">

<div class="checkout-wrapper">

<h1 class="checkout-title">
Confirm Your Order
</h1>

<%
if(checkoutError != null){
%>
<div class="checkout-error">
<%=checkoutError%>
</div>
<%
}
%>

<form
action="${pageContext.request.contextPath}/place-order"
method="post">

<!-- ===========================
     SHIPPING DETAILS CARD
=========================== -->

<div class="checkout-card">

<h2>Shipping Details</h2>

<div class="form-group">
<label>Full Name</label>
<input
type="text"
name="fullName"
value="<%=user.getFullName()%>"
placeholder="Recipient's full name"
required>
</div>

<div class="form-group">
<label>Email</label>
<input
type="email"
name="email"
value="<%=user.getEmail()%>"
placeholder="Recipient's email"
required>
</div>

<div class="form-group">
<label>Phone Number</label>
<input
type="text"
name="phone"
value="<%=user.getPhoneNumber()%>"
placeholder="Recipient's phone number"
required>
</div>

<label class="address-label">Shipping Address</label>

<div class="form-group">
<label>House No.</label>
<input type="text" name="houseNo" value="<%=user.getHouseNo()!=null?user.getHouseNo():""%>" placeholder="e.g. 12-A" required>
</div>

<div class="form-group">
<label>Area</label>
<input type="text" name="area" value="<%=user.getArea()!=null?user.getArea():""%>" placeholder="e.g. New Diggewadi" required>
</div>

<div class="form-group">
<label>City</label>
<input type="text" name="city" value="<%=user.getCity()!=null?user.getCity():""%>" placeholder="e.g. Raibag" required>
</div>

<div class="form-group">
<label>State</label>
<input type="text" name="state" value="<%=user.getState()!=null?user.getState():""%>" placeholder="e.g. Karnataka" required>
</div>

<div class="form-group">
<label>PIN Code</label>
<input type="text" name="pinCode" value="<%=user.getPincode()!=null?user.getPincode():""%>" placeholder="e.g. 591317" pattern="[0-9]{6}" maxlength="6" required>
</div>

<div class="section-divider"></div>

<h2>Payment Method</h2>

<div class="payment-options">

<label class="payment-option">
<input type="radio" name="paymentMethod" value="Cash On Delivery" checked>
<span>Cash on Delivery</span>
</label>

<label class="payment-option">
<input type="radio" name="paymentMethod" value="PhonePe">
<span>PhonePe</span>
</label>

<label class="payment-option">
<input type="radio" name="paymentMethod" value="Google Pay">
<span>Google Pay</span>
</label>

<label class="payment-option">
<input type="radio" name="paymentMethod" value="UPI">
<span>UPI</span>
</label>

<label class="payment-option">
<input type="radio" name="paymentMethod" value="Debit / Credit Card">
<span>Debit / Credit Card</span>
</label>

</div>

</div>

<!-- ===========================
     ORDER SUMMARY CARD
=========================== -->

<div class="checkout-card summary-card">

<h2>Order Summary</h2>

<div class="summary-list">

<%
for(CartItem item : cartItems){
%>

<div class="summary-row">

<span class="summary-item-name">
<%=item.getProductName()%> (<%=item.getSize()%>)
<small>x<%=item.getQuantity()%></small>
</span>

<span class="summary-item-price">
₹<%=String.format("%.2f", item.getPrice()*item.getQuantity())%>
</span>

</div>

<%
}
%>

</div>

<div class="grand-total-row">
<span>Grand Total</span>
<span>₹<%=String.format("%.2f", grandTotal)%></span>
</div>

<button type="submit" class="place-order-btn">
Place Order
</button>

</div>

</form>

</div>

</section>

<jsp:include page="partials/footer.jsp"/>

</body>

</html>
