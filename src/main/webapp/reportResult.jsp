<%@ page import="java.sql.*, com.salon.util.DBConnection" %>

<%
String from = (String) request.getAttribute("from");
String to = (String) request.getAttribute("to");

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT SUM(total_amount) AS totalSale " +
    "FROM invoices " +
    "WHERE DATE(generated_at) BETWEEN ? AND ?"
);

ps.setString(1, from);
ps.setString(2, to);

ResultSet rs = ps.executeQuery();

double totalSale = 0;
if (rs.next()) {
    totalSale = rs.getDouble("totalSale");
}
%>

<div class="container mt-5">
    <h4 class="text-danger mb-4" style="font-weight:700;">
        Sale Report From <%= from %> To <%= to %>
    </h4>

    <div class="card shadow-sm">
        <div class="card-body table-responsive">
            <table class="table table-bordered text-center">
                <thead class="table-light">
                    <tr>
                        <th>Total sale</th>
                        
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td style="font-weight:700; color:green;">Rs. <%= String.format("%.2f", totalSale) %></td>
                    </tr>
                </tbody>
            </table>
        </div>
        <div class="card-footer text-center small text-muted mt-4">
            Men's Salon Management System
        </div>
    </div>
</div>
