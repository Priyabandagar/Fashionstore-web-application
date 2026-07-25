<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Register | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/auth.css">

</head>

<body>

<!-- Navbar -->

<jsp:include page="partials/navbar.jsp"/>

<section class="auth-section">

    <div class="auth-container">

        <h2>Create Account</h2>

        <p>Join Fashion Store and start shopping today.</p>

        <%
        String error = (String) request.getAttribute("error");

        if(error != null){
        %>

            <div class="error-message">

                <%=error%>

            </div>

        <%
        }
        %>

        <form
        action="${pageContext.request.contextPath}/register"
        method="post">

            <div class="input-group">

                <label>Full Name</label>

                <input
                type="text"
                name="fullName"
                placeholder="Enter your full name"
                required>

            </div>

            <div class="input-group">

                <label>Email</label>

                <input
                type="email"
                name="email"
                placeholder="Enter your email"
                required>

            </div>

            <div class="input-group">

                <label>Phone Number</label>

                <input
                type="text"
                name="phoneNumber"
                placeholder="Enter your phone number"
                required>

            </div>

            <div class="input-group">

                <label>House No.</label>

                <input
                type="text"
                name="houseNo"
                placeholder="e.g. 12-A"
                required>

            </div>

            <div class="input-group">

                <label>Area</label>

                <input
                type="text"
                name="area"
                placeholder="e.g. New Diggewadi"
                required>

            </div>

            <div class="input-group">

                <label>City</label>

                <input
                type="text"
                name="city"
                placeholder="e.g. Raibag"
                required>

            </div>

            <div class="input-group">

                <label>State</label>

                <input
                type="text"
                name="state"
                placeholder="e.g. Karnataka"
                required>

            </div>

            <div class="input-group">

                <label>PIN Code</label>

                <input
                type="text"
                name="pincode"
                placeholder="e.g. 591317"
                pattern="[0-9]{6}"
                maxlength="6"
                required>

            </div>

            <div class="input-group">

                <label>Password</label>

                <input
                type="password"
                name="password"
                placeholder="Create password"
                required>

            </div>

            <button
            type="submit"
            class="auth-btn">

                Register

            </button>

        </form>

        <div class="auth-footer">

            Already have an account?

            <a href="${pageContext.request.contextPath}/login">

                Login

            </a>

        </div>

    </div>

</section>

<!-- Footer -->

<jsp:include page="partials/footer.jsp"/>

</body>

</html>