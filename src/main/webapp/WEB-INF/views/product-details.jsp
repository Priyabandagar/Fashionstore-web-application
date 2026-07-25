<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.fashionstore.model.Product"%>
<%@ page import="com.fashionstore.model.ProductVariant"%>
<%@ page import="java.util.List"%>

<%
Product product = (Product) request.getAttribute("product");

List<ProductVariant> variants =
        (List<ProductVariant>) request.getAttribute("variants");

if(product == null){
    response.sendRedirect(request.getContextPath() + "/products");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title><%=product.getProductName()%> | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/product-details.css">

</head>

<body>

<jsp:include page="partials/navbar.jsp"/>

<section class="product-details">

    <div class="product-details-container">

        <!-- Left Side -->

        <div class="product-image">

            <img
            src="${pageContext.request.contextPath}/assets/images/<%=product.getProductImage()%>"
            alt="<%=product.getProductName()%>">

        </div>

        <!-- Right Side -->

        <div class="product-info">

            <h1><%=product.getProductName()%></h1>

            <p class="brand">

                Brand :
                <span><%=product.getBrand()%></span>

            </p>

            <h2 class="price">

                ₹ <%=String.format("%.2f", product.getPrice())%>

            </h2>

            <p class="stock">

                ✔ In Stock

            </p>

            <p class="description">

                <%=product.getDescription()%>

            </p>

            <!-- Add To Cart Form -->

            <form action="${pageContext.request.contextPath}/cart"
                  method="post">

                <input
                type="hidden"
                name="productId"
                value="<%=product.getProductId()%>">

                <!-- Size -->

                <div class="size-section">

                    <label>Select Size</label>

                    <select name="size" required>

                        <option value="">Choose Size</option>

                        <%
                        if(variants != null){

                            for(ProductVariant variant : variants){
                        %>

                        <option value="<%=variant.getSize()%>">

                            <%=variant.getSize()%>

                        </option>

                        <%
                            }
                        }
                        %>

                    </select>

                </div>

                <!-- Quantity -->

                <div class="quantity-section">

                    <label>Quantity</label>

                    <div class="quantity-box">

                        <input
                        type="number"
                        name="quantity"
                        value="1"
                        min="1"
                        required>

                    </div>

                </div>

                <!-- Buttons -->

                <div class="action-buttons">

                    <button
                    type="submit"
                    name="action"
                    value="add"
                    class="add-cart-btn">

                        Add To Cart

                    </button>

                    <button
                    type="submit"
                    name="action"
                    value="buyNow"
                    class="buy-btn">

                        Buy Now

                    </button>

                </div>

            </form>

        </div>

    </div>

</section>

<jsp:include page="partials/footer.jsp"/>

</body>

</html>