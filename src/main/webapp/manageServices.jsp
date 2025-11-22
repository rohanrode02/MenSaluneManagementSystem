

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.salon.model.Service" %>


    
                

                    <div class="container mt-5">
                        <h4 class="text-danger mb-4" style="font-weight: 700;">MANAGE SERVICE </h4>
                        <div class="card shadow-sm">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-bordered mb-0 align-middle">
                                        <thead >
                                            <tr>
                                                <th scope="col">ID</th>
                                                <th scope="col">Service Name</th>
                                                <th scope="col">Service Price</th>
                                                <th scope="col">Creation Date</th>
                                                <th scope="col">Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
<%
    @SuppressWarnings("unchecked")
    List<Service> list = (List<Service>) request.getAttribute("servicesList");
    if (list == null || list.isEmpty()) {
%>
<tr><td colspan="5" class="text-center">No services available</td></tr>
<%
    } else {
        for (Service s : list) {
%>
<tr>
    <td><%= s.getId() %></td>
    <td><%= s.getServiceName() %></td>
    <td><%= s.getCost() %></td>
    <td><%= s.getDescription() %></td>
    <td>
        <a href="editService?id=<%=s.getId()%>" class="btn btn-sm btn-primary">Edit</a>
        
<a href="${pageContext.request.contextPath}/DeleteServiceServlet?id=${s.id}" 
   class="btn btn-danger">Delete</a>








    </td>
</tr>
<%
        } // end for
    } // end else
%>
</tbody>


                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                