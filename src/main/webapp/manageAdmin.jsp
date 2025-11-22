<%@ page import="com.salon.dao.AdminDAO" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.salon.util.DBConnection" %>

<div class="container mt-4">

    <h3 class="text-center mb-4">Manage Admin</h3>

    <!-- Add Admin Form -->
    <form action="${pageContext.request.contextPath}/adminAdd" method="post">

        <h5>Add New Admin</h5>

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="text" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary">Add Admin</button>
    </form>

    <hr>

    <!-- Admin Table -->
    <h5>All Admins</h5>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Password</th>
                <th>Edit</th>
            </tr>
        </thead>
        <tbody>

            <%
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM admin");
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
            %>

            <tr>
                <td><%= rs.getInt("admin_id") %></td>
                <td><%= rs.getString("username") %></td>
                <td><%= rs.getString("password") %></td>
                <td>
                    <a href="adminPage?page=editAdmin&id=<%= rs.getInt("admin_id") %>" 
                       class="btn btn-warning btn-sm">Edit</a>
                       
                      <a href="deleteAdmin?id=<%= rs.getInt("admin_id") %>" 
   onclick="return confirm('Are you sure you want to delete this admin?')" 
   class="btn btn-danger btn-sm">
    Delete
</a>
                      
                </td>
                
            </tr>

            <% } %>

        </tbody>
    </table>

</div>
