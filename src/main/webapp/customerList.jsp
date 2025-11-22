<%@ page import="java.sql.*, com.salon.util.DBConnection" %>


<div class="container mt-2">
                        <h4 class="text-danger mb-4" style="font-weight: 700;">Customer List</h4>
                        <div class="card shadow-sm">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-bordered mb-0 align-middle">
                                        <thead >
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Phone</th>
    <th>Email</th>
    <th>Action</th>
</tr>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM customers");

while (rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("phone") %></td>
    <td><%= rs.getString("email") %></td>
    <td>
      <a href="adminPage?page=assignService&customerId=<%= rs.getInt("id") %>" class="btn btn-sm btn-primary">
    Assign Service
</a>


       

        
    </td>
</tr>

<%
}
%>
</table>

 <div class="card-footer text-center small text-muted mt-4">
                © Men's Salon Management System
              </div>
            </div>
          </div>
