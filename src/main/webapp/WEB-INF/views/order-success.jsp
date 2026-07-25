<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Order Placed | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/order-success.css">

</head>

<body>

<!-- Navbar -->

<jsp:include page="partials/navbar.jsp"/>

<!-- Success Section -->

<section class="success-section">

    <div class="success-card">

        <!-- Success Icon -->

        <div class="success-icon">

            ✓

        </div>

        <!-- Heading -->

        <h1>Order Placed Successfully!</h1>

        <p>

            Thank you for shopping with <strong>Fashion Store</strong>.
            <br>
            Your order has been placed successfully and is now being processed.

        </p>

        <!-- Order Summary -->

        <div class="order-summary">

            <div class="order-summary-row">

                <span>Payment Method</span>

                <strong>Cash on Delivery</strong>

            </div>

            <div class="order-summary-row">

                <span>Order Status</span>

                <span class="status-badge">

                    Processing

                </span>

            </div>

        </div>

        <!-- Buttons -->

        <div class="success-buttons">

            <a
            href="${pageContext.request.contextPath}/products"
            class="continue-btn">

                Continue Shopping

            </a>

            <a
            href="${pageContext.request.contextPath}/my-orders"
            class="orders-btn">

                View My Orders

            </a>

        </div>

    </div>

</section>

<!-- Footer -->

<jsp:include page="partials/footer.jsp"/>

</body>

</html>