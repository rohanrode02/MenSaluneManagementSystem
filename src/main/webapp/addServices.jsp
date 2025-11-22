
          <div class="container mt-5">
            <h4 class="text-danger mb-4" style="font-weight: 700;">ADD SERVICES </h4>

            <div class="card shadow-sm">
              <div class="card-body">
         <form action="addService" method="post">
         
  <!-- Service Name -->
  <div class="mb-3">
    <label for="serviceName" class="form-label">Service Name :</label>
    <input type="text" class="form-control" id="serviceName" name="serviceName" placeholder="Enter service name" required>
  </div>

  <!-- Description -->
  <div class="mb-3">
    <label for="description" class="form-label">Description :</label>
    <textarea type="text" class="form-control" id="description" name="description" placeholder="Enter description"></textarea>
  </div>

  <!-- Cost -->
  <div class="mb-3">
    <label for="cost" class="form-label">Cost :</label>
    <input type="number" class="form-control" id="cost" name="cost" placeholder="Cost" min="0" required>
  </div>

  <!-- Add Button -->
  <button type="submit" class="btn btn-outline-primary btn-sm">Add Service</button>
</form>



<% 
    String msg = (String) request.getAttribute("message");
    if (msg != null) { 
%>
    <div class="alert alert-info mt-3 text-center fw-bold"><%= msg %></div>
<% 
    } 
%>

         
              </div>
              <div class="card-footer text-center small text-muted">
                © Men's Salon Management System
              </div>
            </div>
          </div>
       