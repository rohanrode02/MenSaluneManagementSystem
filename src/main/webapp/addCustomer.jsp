<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Customer</title>
</head>
<body>



<div class="container mt-5">
    <h4 class="text-danger mb-4" style="font-weight:700;">Add New Customer</h4>
    <div class="card shadow-sm">
              <div class="card-body">




<form action="addCustomer" method="post">
    Name: <input type="text" name="name" required class="form-control"><br>
    Phone: <input type="text" name="phone" required class="form-control"><br>
    Email: <input type="text" name="email" class="form-control"><br>

    <button type="submit" class="btn btn-primary">Save Customer</button>
</form>

<!-- Success / Error Message -->
<%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
%>
        <p style="color: green;"><%= msg %></p>
<%
        session.removeAttribute("msg");
    }
%>

 <div class="card-footer text-center small text-muted mt-4">
                © Men's Salon Management System
              </div>
            </div>
          </div>

</body>
</html>
