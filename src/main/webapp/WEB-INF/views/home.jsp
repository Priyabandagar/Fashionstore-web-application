<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.fashionstore.model.Category"%>
<%@ page import="com.fashionstore.model.Product"%>

<%
List<Category> categories = (List<Category>) request.getAttribute("categories");
List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/home.css">

</head>

<body>

    <!-- Navbar -->
    <jsp:include page="partials/navbar.jsp"/>

    <!-- Hero Section -->

    <section class="hero">

        <div class="hero-content">

            <span class="hero-badge">New Season Collection</span>

            <h1>Discover Your Perfect Style</h1>

            <p>
                Premium Fashion for Men, Women and Kids.
            </p>

            <a href="${pageContext.request.contextPath}/products"
               class="shop-btn">

                Shop Now

            </a>

        </div>

        <div class="hero-image">

            <img
            src="${pageContext.request.contextPath}/assets/images/long-dress.jpg"
            alt="Trendy Fashion Collection">

            <div class="hero-image-caption">

                Trendy Dress Collection

            </div>

        </div>

    </section>


    <!-- Category Section -->

    <section class="categories">

        <h2>Shop by Category</h2>

        <div class="category-container">

        <%
        if(categories != null){

            for(Category category : categories){
        %>

            <a
            href="${pageContext.request.contextPath}/products?categoryId=<%=category.getCategoryId()%>"
            class="category-card">

                <img
                src="${pageContext.request.contextPath}/assets/images/<%=category.getCategoryImage()%>"
                alt="<%=category.getCategoryName()%>">

                <h3><%=category.getCategoryName()%></h3>

            </a>

        <%
            }
        }
        %>

        </div>

    </section>


    <!-- Products Section -->

    <section class="products">

        <h2>Latest Products</h2>

        <div class="product-container">

        <%
        if(products != null){

            for(Product product : products){
        %>

            <div class="product-card">

                <img
                src="${pageContext.request.contextPath}/assets/images/<%=product.getProductImage()%>"
                alt="<%=product.getProductName()%>">

                <div class="product-info">

                    <h3><%=product.getProductName()%></h3>

                    <p><%=product.getBrand()%></p>

                    <a href="${pageContext.request.contextPath}/product?id=<%=product.getProductId()%>">

                        View Details

                    </a>

                </div>

            </div>

        <%
            }
        }
        %>

        </div>

    </section>


    <!-- Footer -->

    <jsp:include page="partials/footer.jsp"/>

</body>

</html>