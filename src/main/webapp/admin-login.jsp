<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card shadow-lg">
                <div class="card-header text-center bg-primary text-white">
                    <h4>Admin Login</h4>
                </div>
                <div class="card-body">
                    <form action="AdminLoginServlet" method="post">
                        <div class="mb-3">
                            <label for="username" class="form-label">Admin Name</label>
                            <!-- Corrected name attribute to match servlet -->
                            <input type="text" class="form-control" name="username" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" class="form-control" name="password" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Login</button>
                    </form>

                    <%-- Display error message if login fails --%>
                    <%
                        String error = (String) request.getAttribute("errorMessage");
                        if (error != null) {
                    %>
                        <div class="alert alert-danger mt-3"><%= error %></div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
