<%@ page import="java.sql.*" %>
<%@ page import="com.salon.util.DBConnection" %>

<%
    String id = request.getParameter("id");
    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement("SELECT * FROM admin WHERE admin_id=?");
    ps.setString(1, id);
    ResultSet rs = ps.executeQuery();
    rs.next();
%>

<div class="container mt-4">
    <h3>Edit Admin</h3>

    <form action="updateAdmin" method="post" class="p-3 border rounded">

        <input type="hidden" name="admin_id" value="<%= id %>">

        <div class="mb-3">
            <label>Username</label>
            <input type="text" name="username" class="form-control" value="<%= rs.getString("username") %>" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="text" name="password" class="form-control" value="<%= rs.getString("password") %>" required>
        </div>

        <button type="submit" class="btn btn-primary">Update</button>
    </form>
</div>
