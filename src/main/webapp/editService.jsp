<%@ page import="com.salon.model.Service" %>
<%
    Service s = (Service) request.getAttribute("service");
%>


<div class="container mt-5">
    <h4 class="text-danger mb-4" style="font-weight: 700;">EDIT SERVICE</h4>

    <div class="card shadow-sm">
        <div class="card-body">
            <form action="editService" method="post">
                <input type="hidden" name="id" value="<%= s.getId() %>">

                <div class="mb-3">
                    <label for="serviceName" class="form-label">Service Name :</label>
                    <input type="text" class="form-control" id="serviceName" name="serviceName" 
                           value="<%= s.getServiceName() %>" required>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label">Description :</label>
                    <input type="text" class="form-control" id="description" name="description" 
                           value="<%= s.getDescription() %>">
                </div>

                <div class="mb-3">
                    <label for="cost" class="form-label">Cost :</label>
                    <input type="number" class="form-control" id="cost" name="cost" step="0.01" 
                           value="<%= s.getCost() %>" required>
                </div>

                <button type="submit" class="btn btn-success btn-sm">Update</button>
                <a href="manageServices" class="btn btn-secondary btn-sm">Cancel</a>
            </form>
        </div>
        <div class="card-footer text-center small text-muted">
            © Men's Salon Management System
        </div>
    </div>
</div>


                </main>

            