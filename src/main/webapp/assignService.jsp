<%@ page import="java.sql.*, com.salon.util.DBConnection" %>

<%
    int customerId = Integer.parseInt(request.getParameter("customerId"));
%>


<div class="container mt-2">
                        <h4 class="text-danger mb-2" style="font-weight: 700;">Assign Services to Customer</h4>
                        <div class="card shadow-sm">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                 

<form action="assignMultipleServices" method="post">
    <input type="hidden" name="customerId" value="<%= customerId %>">

<table class="table table-bordered mb-0 align-middle">
                                        <thead >
    <tr>
        <th>Select</th>
        <th>Service Name</th>
        <th>Description</th>
        <th>Cost</th>
        
    </tr>

<%
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM services");

    while (rs.next()) {
        int serviceId = rs.getInt("id");
%>

    <tr>
        <!-- MULTIPLE SELECT CHECKBOX -->
        <td><input type="checkbox" name="serviceIds" value="<%= serviceId %>"></td>

        <td><%= rs.getString("service_name") %></td>
        <td><%= rs.getString("description") %></td>
        <td>Rs. <%= rs.getDouble("cost") %></td>

        <!-- SINGLE SERVICE ASSIGN BUTTON -->
       
    </tr>

<%
    }
%>

</table>

<br>
<button type="submit" class="btn btn-sm btn-primary ms-2">Assign Selected Services (Multiple)</button>

</form>

<% if(request.getAttribute("msg") != null) { %>
    <p style="color:green;"><%= request.getAttribute("msg") %></p>
<% } %>

 <div class="card-footer text-center small text-muted mt-4">
                © Men's Salon Management System
              </div>
            </div>
          </div>
