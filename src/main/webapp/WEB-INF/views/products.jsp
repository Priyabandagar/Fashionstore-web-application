<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.fashionstore.model.Product"%>
<%@ page import="com.fashionstore.model.Category"%>

<%
List<Product> products = (List<Product>) request.getAttribute("products");
List<Category> categories = (List<Category>) request.getAttribute("categories");

Integer selectedCategoryId = (Integer) request.getAttribute("selectedCategoryId");
String keyword = (String) request.getAttribute("keyword");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>All Products | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/product.css">

</head>

<body>

    <!-- Navbar -->

    <jsp:include page="partials/navbar.jsp"/>

    <!-- Page Header -->

    <section class="page-header">

        <h1>Our Collection</h1>

        <p>Discover the latest fashion trends for every occasion.</p>

    </section>

    <!-- Category Buttons -->

    <section class="category-filter">

        <a
        href="${pageContext.request.contextPath}/products"
        class="<%=(selectedCategoryId == null && keyword == null) ? "active" : ""%>">

            All

        </a>

        <%
        if (categories != null) {

            for (Category category : categories) {

                boolean isActive = (selectedCategoryId != null
                        && selectedCategoryId == category.getCategoryId());
        %>

            <a
            href="${pageContext.request.contextPath}/products?categoryId=<%=category.getCategoryId()%>"
            class="<%=isActive ? "active" : ""%>">

                <%=category.getCategoryName()%>

            </a>

        <%
            }
        }
        %>

    </section>

    <!-- Search Results Heading -->

    <%
    if(keyword != null){
    %>

    <section class="search-info">

        <p>Showing results for "<%=keyword%>"</p>

    </section>

    <%
    }
    %>

    <!-- Product Grid -->

    <section class="products">

        <div class="product-container">

            <%
            if (products != null && !products.isEmpty()) {

                for (Product product : products) {
            %>

            <div class="product-card">

                <img
                src="${pageContext.request.contextPath}/assets/images/<%=product.getProductImage()%>"
                alt="<%=product.getProductName()%>">

                <div class="product-info">

                    <h3>
                        <%=product.getProductName()%>
                    </h3>

                    <p class="brand">
                        Brand : <%=product.getBrand()%>
                    </p>

                    <h2 class="price">
                        ₹ <%=String.format("%.2f", product.getPrice())%>
                    </h2>

                    <a
                    href="${pageContext.request.contextPath}/product?id=<%=product.getProductId()%>"
                    class="view-btn">

                        View Details

                    </a>

                </div>

            </div>

            <%
                }
            } else {
            %>

            <h2 style="text-align:center;width:100%;padding:40px;">

                No Products Available

            </h2>

            <%
            }
            %>

        </div>

    </section>

    <!-- Footer -->

    <jsp:include page="partials/footer.jsp"/>

</body>

</html>