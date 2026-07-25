<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="java.time.format.DateTimeFormatter"%>
<%@ page import="com.fashionstore.model.Order"%>

<%
List<Order> orders = (List<Order>) request.getAttribute("orders");

DateTimeFormatter dateFormatter =
        DateTimeFormatter.ofPattern("dd MMM yyyy");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Orders | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/my-orders.css">

</head>

<body>

<jsp:include page="partials/navbar.jsp"/>

<section class="orders-section">

    <div class="orders-container">

        <h1>My Orders</h1>

<%
if (orders == null || orders.isEmpty()) {
%>

        <div class="empty-orders">

            <h2>No Orders Found</h2>

            <p>You haven't placed any order yet.</p>

            <a href="${pageContext.request.contextPath}/products"
               class="shop-btn">

                Shop Now

            </a>

        </div>

<%
} else {
%>

<table>

    <thead>

        <tr>

            <th>Order ID</th>

            <th>Total Amount</th>

            <th>Payment</th>

            <th>Status</th>

            <th>Expected Delivery</th>

            <th>Action</th>

        </tr>

    </thead>

    <tbody>

<%
for(Order order : orders){
%>

<tr>

    <td>#<%=order.getOrderId()%></td>

    <td>₹ <%=order.getTotalAmount()%></td>

    <td><%=order.getPaymentMethod()%></td>

    <td>

        <span class="status-badge status-<%=order.getOrderStatus().toLowerCase().replace(" ", "-")%>">

            <%=order.getOrderStatus()%>

        </span>

    </td>

    <td>

        <%
        if(order.getEstimatedDeliveryDate() != null){
        %>

            <%=order.getEstimatedDeliveryDate().format(dateFormatter)%>

        <%
        } else {
        %>

            N/A

        <%
        }
        %>

    </td>

    <td>

        <a href="${pageContext.request.contextPath}/order-details?id=<%=order.getOrderId()%>"
           class="view-btn">

            View Details

        </a>

    </td>

</tr>

<%
}
%>

    </tbody>

</table>

<%
}
%>

    </div>

</section>

<jsp:include page="partials/footer.jsp"/>

</body>

</html>