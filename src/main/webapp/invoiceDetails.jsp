<%@ page import="java.sql.*, com.salon.util.DBConnection" %>

<%
String idParam = (String) request.getAttribute("invoiceId");
if(idParam == null){
    idParam = request.getParameter("invoiceId");
}


int invoiceId = Integer.parseInt(idParam);

Connection con = DBConnection.getConnection();

/* ⭐ Step 1: Get customer_id from invoice */
PreparedStatement ps1 = con.prepareStatement(
    "SELECT customer_id FROM invoices WHERE id = ?"
);
ps1.setInt(1, invoiceId);
ResultSet rs1 = ps1.executeQuery();

int customerId = 0;
if (rs1.next()) {
    customerId = rs1.getInt("customer_id");
}

/* ⭐ Step 2: Fetch Customer Details */
PreparedStatement ps2 = con.prepareStatement(
    "SELECT name, phone, email FROM customers WHERE id = ?"
);
ps2.setInt(1, customerId);
ResultSet cs = ps2.executeQuery();

String cname = "";
String cphone = "";
String cemail = "";

if (cs.next()) {
    cname = cs.getString("name");
    cphone = cs.getString("phone");
    cemail = cs.getString("email");
}
%>


<div class="container mt-2">
                        <h4 class="text-danger mb-4" style="font-weight: 700;">Invoice Details ID: <%= invoiceId %></h4>
                        <div class="card shadow-sm">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-bordered mb-0 align-middle">
                                        <thead >

<h5 class="ms-3" style="font-weight: 700;">Customer Information</h5>


<tr><th>Name</th><td><%= cname %></td></tr>
<tr><th>Phone</th><td><%= cphone %></td></tr>
<tr><th>Email</th><td><%= cemail %></td></tr>

</table>

 
            </div>
          </div>
<br>

<h5 class="ms-3" style="font-weight: 700;">Service Details</h5>



                                    <table class="table table-bordered mb-0 align-middle">
                                        <thead >
<tr>
    <th>Service Name</th>
    <th>Price</th>
</tr>

 

<%
PreparedStatement ps = con.prepareStatement(
    "SELECT s.service_name, ii.price " +
    "FROM invoice_items ii " +
    "JOIN services s ON ii.service_id = s.id " +
    "WHERE ii.invoice_id = ?"
);
ps.setInt(1, invoiceId);

ResultSet rs = ps.executeQuery();
double total = 0;

while (rs.next()) {
    total += rs.getDouble("price");
%>

<tr>
    <td><%= rs.getString("service_name") %></td>
    <td>Rs. <%= rs.getDouble("price") %></td>
</tr>

<% } %>

<tr>
    <td><b>Total</b></td>
    <td><b>Rs. <%= total %></b></td>
</tr>

</table>


            <div class="card-footer text-center small text-muted mt-4">
               Men's Salon Management System
              </div>
            </div>
          </div>


           