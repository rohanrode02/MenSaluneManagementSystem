<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.salon.model.Contact" %>

<%
    Contact contact = (Contact) request.getAttribute("contact");
%>

<div class="container mt-5">
    <h4 class="text-danger mb-4" style="font-weight:700;">Update Contact Us</h4>
    <div class="card shadow-sm">
              <div class="card-body">

    <form action="contactUs" method="post">
        <div class="mb-3">
            <label class="form-label">Address</label>
            <input type="text" name="address" class="form-control" 
                   value="<%= contact != null ? contact.getAddress() : "" %>">
        </div>

        <div class="mb-3">
            <label class="form-label">Mobile Number</label>
            <input type="text" name="mobile" class="form-control"
                   value="<%= contact != null ? contact.getMobile() : "" %>">
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control"
                   value="<%= contact != null ? contact.getEmail() : "" %>">
        </div>

        <div class="mb-3">
            <label class="form-label">Time</label>
            <input type="text" name="time" class="form-control"
                   value="<%= contact != null ? contact.getTime() : "" %>">
        </div>

        <button type="submit" class="btn btn-primary">Update</button>
    </form>

    <% if (request.getAttribute("message") != null) { %>
        <div class="alert alert-success mt-3"><%= request.getAttribute("message") %></div>
    <% } %>
</div>

              <div class="card-footer text-center small text-muted">
                © Men's Salon Management System
              </div>
            </div>
          </div>
       
