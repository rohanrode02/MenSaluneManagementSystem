<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,com.salon.model.Appointment" %>

<div class="container mt-4">
    <h3>All Appointments</h3>
    <table class="table table-bordered table-striped table-hover">
        <thead class="table-dark text-center">
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Service</th>
                <th>Date</th>
                <th>Time</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody class="text-center">
            <%
                List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
                int i = 1;
                if (appointments != null && !appointments.isEmpty()) {
                    for (Appointment a : appointments) {
            %>
            <tr>
                <td><%= i++ %></td>
                <td><%= a.getName() %></td>
                <td><%= a.getPhone() %></td>
                <td><%= a.getEmail() %></td>
                <td><%= a.getServiceName() %></td>
                <td><%= a.getDate() %></td>
                <td><%= a.getTime() %></td>
                <td><%= a.getStatus() %></td>
                
          
            </tr>
            <%
                    }
                } else {
            %>
            <tr><td colspan="8">No Appointments Found</td></tr>
            <% } %>
        </tbody>
    </table>
</div>


