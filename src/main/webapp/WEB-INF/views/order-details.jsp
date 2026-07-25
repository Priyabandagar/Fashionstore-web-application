<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="java.time.format.DateTimeFormatter"%>
<%@ page import="com.fashionstore.model.Order"%>
<%@ page import="com.fashionstore.model.OrderItem"%>

<%
Order order = (Order) request.getAttribute("order");
List<OrderItem> orderItems =
        (List<OrderItem>) request.getAttribute("orderItems");

DateTimeFormatter dateFormatter =
        DateTimeFormatter.ofPattern("dd MMM yyyy");

String orderDateStr = (order.getOrderDate() != null)
        ? order.getOrderDate().toLocalDateTime().toLocalDate().format(dateFormatter)
        : "N/A";

String deliveryDateStr = (order.getEstimatedDeliveryDate() != null)
        ? order.getEstimatedDeliveryDate().format(dateFormatter)
        : "N/A";
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Order Details | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/order-details.css">

</head>

<body>

<jsp:include page="partials/navbar.jsp"/>

<section class="order-details-section">

    <div class="order-details-container">

        <h1>Order Details</h1>

        <div class="order-summary">

            <p>

                <strong>Order ID :</strong>

                #<%=order.getOrderId()%>

            </p>

            <p>

                <strong>Total Amount :</strong>

                ₹ <%=order.getTotalAmount()%>

            </p>

            <p>

                <strong>Payment Method :</strong>

                <%=order.getPaymentMethod()%>

            </p>

            <p>

                <strong>Order Date :</strong>

                <%=orderDateStr%>

            </p>

            <p>

                <strong>Expected Delivery :</strong>

                <span class="delivery-date"><%=deliveryDateStr%></span>

            </p>

            <p>

                <strong>Status :</strong>

                <%=order.getOrderStatus()%>

            </p>

            <p>

                <strong>Shipping Address :</strong>

                <%=order.getFullAddress()%>

            </p>

        </div>

        <h2>Ordered Items</h2>

        <table>

            <thead>

                <tr>

                    <th>Product</th>

                    <th>Size</th>

                    <th>Quantity</th>

                    <th>Price</th>

                    <th>Total</th>

                </tr>

            </thead>

            <tbody>

<%
for(OrderItem item : orderItems){
%>

<tr>

    <td class="order-item-product">

        <img
        src="${pageContext.request.contextPath}/assets/images/<%=item.getProductImage()%>"
        alt="<%=item.getProductName()%>">

        <span><%=item.getProductName()%></span>

    </td>

    <td>

        <%=item.getSize()%>

    </td>

    <td>

        <%=item.getQuantity()%>

    </td>

    <td>

        ₹ <%=item.getPrice()%>

    </td>

    <td>

        ₹ <%=item.getPrice().multiply(
            java.math.BigDecimal.valueOf(item.getQuantity())
        )%>

    </td>

</tr>

<%
}
%>

            </tbody>

        </table>

        <br>

        <a href="${pageContext.request.contextPath}/my-orders"
           class="back-btn">

            Back to My Orders

        </a>

    </div>

</section>

<jsp:include page="partials/footer.jsp"/>

</body>

</html>