<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Login | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/auth.css">

</head>

<body>

<jsp:include page="partials/navbar.jsp"/>

<section class="auth-section">

    <div class="auth-container">

        <h2>Welcome Back</h2>

        <p>Login to continue shopping.</p>

        <%
        String success = request.getParameter("success");

        if(success != null){
        %>

        <div style="
            background:#d4edda;
            color:#155724;
            padding:12px;
            border-radius:8px;
            margin-bottom:20px;
            text-align:center;">

            Registration Successful.
            Please Login.

        </div>

        <%
        }

        String error = (String)request.getAttribute("error");

        if(error != null){
        %>

        <div class="error-message">

            <%=error%>

        </div>

        <%
        }
        %>

        <form
        action="${pageContext.request.contextPath}/login"
        method="post">

            <div class="input-group">

                <label>Email</label>

                <input
                type="email"
                name="email"
                placeholder="Enter your email"
                required>

            </div>

            <div class="input-group">

                <label>Password</label>

                <input
                type="password"
                name="password"
                placeholder="Enter your password"
                required>

            </div>

            <button
            type="submit"
            class="auth-btn">

                Login

            </button>

        </form>

        <div class="auth-footer">

            Don't have an account?

            <a href="${pageContext.request.contextPath}/register">

                Register

            </a>

        </div>

    </div>

</section>

<jsp:include page="partials/footer.jsp"/>

</body>

</html>