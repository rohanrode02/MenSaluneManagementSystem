<%@ page import="java.sql.*, com.salon.util.DBConnection" %>

<%
String from = request.getParameter("from");
String to = request.getParameter("to");

if (from == null || to == null) {
%>
<h3 style="color:red;">Please select date range!</h3>
<%
    return;
}
%>

<div class="container mt-2">
                        <h4 class="text-danger mb-4" style="font-weight: 700;">Invoices From <%= from %> To <%= to %></h4>
                        <div class="card shadow-sm">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-bordered mb-0 align-middle">
                                        <thead >
<tr>
    <th>Invoice ID</th>
    <th>Customer Name</th>
    <th>Total Amount</th>
    <th>Date</th>
    <th>View</th>
</tr>

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT i.id AS invoice_id, c.name AS customer_name, i.total_amount, i.generated_at " +
    "FROM invoices i " +
    "JOIN customers c ON i.customer_id = c.id " +
    "WHERE DATE(i.generated_at) BETWEEN ? AND ? " +
    "ORDER BY i.id DESC"
);

ps.setString(1, from);
ps.setString(2, to);

ResultSet rs = ps.executeQuery();
boolean found = false;

while (rs.next()) {
    found = true;
%>

<tr>
    <td><%= rs.getInt("invoice_id") %></td>
    <td><%= rs.getString("customer_name") %></td>
    <td>Rs. <%= rs.getDouble("total_amount") %></td>
    <td><%= rs.getTimestamp("generated_at") %></td>
    <td>
        <a href="adminPage?page=invoiceDetails&invoiceId=<%= rs.getInt("invoice_id") %>" class="btn btn-primary">View Details</a>
    </td>
</tr>

<%
}

if (!found) {
%>
<tr><td colspan="5" style="text-align:center;">No invoices found.</td></tr>
<%
}
%>
</table>

<div class="card-footer text-center small text-muted mt-4">
               Men's Salon Management System
              </div>
            </div>
          </div>
