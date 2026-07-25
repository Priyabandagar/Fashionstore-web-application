<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.fashionstore.model.User"%>

<%
User user = (User) request.getAttribute("user");

String initials = "";

if(user != null && user.getFullName() != null
        && !user.getFullName().trim().isEmpty()){

    String[] parts = user.getFullName().trim().split("\\s+");

    initials = parts[0].substring(0,1).toUpperCase();

    if(parts.length > 1){
        initials += parts[parts.length - 1].substring(0,1).toUpperCase();
    }
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Profile | Fashion Store</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/assets/css/profile.css">

</head>

<body>

<!-- Navbar -->

<jsp:include page="partials/navbar.jsp"/>

<section class="profile-section">

    <div class="profile-container">

        <!-- Profile Header -->

        <div class="profile-header">

            <div class="profile-avatar">

                <%=initials%>

            </div>

            <div class="profile-header-text">

                <h2><%=user.getFullName()%></h2>

                <p><%=user.getEmail()%></p>

            </div>

        </div>

        <%
        String success = (String) request.getAttribute("success");

        if(success != null){
        %>

            <div class="success-message">

                <%=success%>

            </div>

        <%
        }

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
        action="${pageContext.request.contextPath}/profile"
        method="post">

            <!-- Personal Information -->

            <div class="form-section">

                <h3 class="form-section-title">Personal Information</h3>

                <div class="form-grid">

                    <div class="input-group">

                        <label>Full Name</label>

                        <input
                        type="text"
                        name="fullName"
                        value="<%=user.getFullName()%>"
                        required>

                    </div>

                    <div class="input-group">

                        <label>Email</label>

                        <input
                        type="email"
                        name="email"
                        value="<%=user.getEmail()%>"
                        required>

                    </div>

                    <div class="input-group">

                        <label>Phone Number</label>

                        <input
                        type="text"
                        name="phoneNumber"
                        value="<%=user.getPhoneNumber()%>"
                        required>

                    </div>

                </div>

            </div>

            <!-- Address Details -->

            <div class="form-section">

                <h3 class="form-section-title">Address Details</h3>

                <div class="form-grid">

                    <div class="input-group">

                        <label>House No.</label>

                        <input
                        type="text"
                        name="houseNo"
                        value="<%=user.getHouseNo()%>"
                        required>

                    </div>

                    <div class="input-group">

                        <label>Area</label>

                        <input
                        type="text"
                        name="area"
                        value="<%=user.getArea()%>"
                        required>

                    </div>

                    <div class="input-group">

                        <label>City</label>

                        <input
                        type="text"
                        name="city"
                        value="<%=user.getCity()%>"
                        required>

                    </div>

                    <div class="input-group">

                        <label>State</label>

                        <input
                        type="text"
                        name="state"
                        value="<%=user.getState()%>"
                        required>

                    </div>

                    <div class="input-group">

                        <label>PIN Code</label>

                        <input
                        type="text"
                        name="pincode"
                        value="<%=user.getPincode()%>"
                        pattern="[0-9]{6}"
                        maxlength="6"
                        required>

                    </div>

                </div>

            </div>

            <div class="form-actions">

                <button
                type="submit"
                class="profile-btn">

                    Save Changes

                </button>

            </div>

        </form>

    </div>

</section>

<!-- Footer -->

<jsp:include page="partials/footer.jsp"/>

</body>

</html>
