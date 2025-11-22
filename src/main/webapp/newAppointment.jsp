<%@ page import="java.util.*,com.salon.model.Appointment" %>

<div class="container mt-4">
    <h3>New Appointments</h3>
    <table class="table table-bordered table-hover text-center">
        <thead class="table-dark">
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Service</th>
                <th>Date</th>
                <th>Time</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<Appointment> list = (List<Appointment>) request.getAttribute("appointments");
            int i = 1;
            if (list != null && !list.isEmpty()) {
                for (Appointment a : list) {
        %>
            <tr>
                <td><%= i++ %></td>
                <td><%= a.getName() %></td>
                <td><%= a.getPhone() %></td>
                <td><%= a.getEmail() %></td>
                <td><%= a.getServiceName() %></td>
                <td><%= a.getDate() %></td>
                <td><%= a.getTime() %></td>
                <td>
                    <a href="updateAppointmentStatus?id=<%=a.getId()%>&action=accept" class="btn btn-success btn-sm">Accept</a>
                    <a href="updateAppointmentStatus?id=<%=a.getId()%>&action=reject" class="btn btn-danger btn-sm">Reject</a>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="8">No New Appointments</td></tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
