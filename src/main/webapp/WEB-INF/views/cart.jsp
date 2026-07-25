<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.fashionstore.model.CartItem"%>

<%
List<CartItem> cartItems =
        (List<CartItem>) request.getAttribute("cartItems");

double grandTotal = 0;
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Cart | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/cart.css">

</head>

<body>

<jsp:include page="partials/navbar.jsp"/>

<section class="cart-section">

    <h1>Shopping Cart</h1>

    <%
    if(cartItems != null && !cartItems.isEmpty()){
    %>

    <table class="cart-table">

        <thead>

            <tr>

                <th>Product</th>

                <th>Price</th>

                <th>Quantity</th>

                <th>Total</th>

                <th>Action</th>

            </tr>

        </thead>

        <tbody>

        <%
        for(CartItem item : cartItems){

            double total = item.getPrice() * item.getQuantity();

            grandTotal += total;
        %>

            <tr>

                <td>

                    <div class="product-box">

                        <img
                        src="${pageContext.request.contextPath}/assets/images/<%=item.getProductImage()%>"
                        alt="<%=item.getProductName()%>">

                        <div>

                            <h3>

                                <%=item.getProductName()%>

                            </h3>

                            <p>

                                Size :
                                <%=item.getSize()%>

                            </p>

                        </div>

                    </div>

                </td>

                <td>

                    ₹ <%=String.format("%.2f", item.getPrice())%>

                </td>

                <td>

                    <form
                    action="${pageContext.request.contextPath}/cart"
                    method="post">

                        <input
                        type="hidden"
                        name="action"
                        value="update">

                        <input
                        type="hidden"
                        name="cartItemId"
                        value="<%=item.getCartItemId()%>">

                        <input
                        type="number"
                        name="quantity"
                        value="<%=item.getQuantity()%>"
                        min="1"
                        class="qty">

                        <button
                        type="submit"
                        class="update-btn">

                            Update

                        </button>

                    </form>

                </td>

                <td>

                    ₹ <%=String.format("%.2f", total)%>

                </td>

                <td>

                    <a
                    href="${pageContext.request.contextPath}/cart?action=remove&cartItemId=<%=item.getCartItemId()%>"
                    class="remove-btn">

                        Remove

                    </a>

                </td>

            </tr>

        <%
        }
        %>

        </tbody>

    </table>

    <div class="cart-summary">

        <h2>

            Grand Total :
            ₹ <%=String.format("%.2f", grandTotal)%>

        </h2>

        <a
        href="${pageContext.request.contextPath}/checkout"
        class="checkout-btn">

            Proceed to Checkout

        </a>

    </div>

    <%
    }else{
    %>

        <div class="empty-cart">

            <h2>

                Your Cart is Empty

            </h2>

            <a
            href="${pageContext.request.contextPath}/products"
            class="shop-btn">

                Continue Shopping

            </a>

        </div>

    <%
    }
    %>

</section>

<jsp:include page="partials/footer.jsp"/>

</body>

</html>