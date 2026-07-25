<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.fashionstore.model.User"%>

<%
User loggedInUser = (User) session.getAttribute("loggedInUser");
%>

<nav class="navbar">

    <!-- Logo -->

    <div class="logo">

        <a href="${pageContext.request.contextPath}/home">

            Fashion<span>Store</span>

        </a>

    </div>

    <!-- Search -->

    <div class="search-box">

        <form action="${pageContext.request.contextPath}/products"
              method="get">

            <input
                type="text"
                name="keyword"
                placeholder="Search for products...">

            <button type="submit">

                Search

            </button>

        </form>

    </div>

    <!-- Navigation -->

    <ul class="nav-menu">

        <li>

            <a href="${pageContext.request.contextPath}/home">

                Home

            </a>

        </li>

        <li>

            <a href="${pageContext.request.contextPath}/products">

                Products

            </a>

        </li>

        <%
        if(loggedInUser != null){
        %>

        <li>

            <a href="${pageContext.request.contextPath}/profile">

                Profile

            </a>

        </li>

        <li>

            <a href="${pageContext.request.contextPath}/cart">

                Cart

            </a>

        </li>

        <li>

            <a href="${pageContext.request.contextPath}/my-orders">

                My Orders

            </a>

        </li>

        <li>

            <a href="${pageContext.request.contextPath}/logout">

                Logout

            </a>

        </li>

        <%
        }else{
        %>

        <li>

            <a href="${pageContext.request.contextPath}/login">

                Login

            </a>

        </li>

        <li>

            <a href="${pageContext.request.contextPath}/register">

                Register

            </a>

        </li>

        <%
        }
        %>

    </ul>

</nav>