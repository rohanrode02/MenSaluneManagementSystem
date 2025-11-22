<div class="container mt-5">
    <h4 class="text-danger mb-4" style="font-weight:700;">Update About</h4>
    <div class="card shadow-sm">
              <div class="card-body">

<%
    // DB मधला डेटा PageController ने सेट केलेला असतो
    com.salon.model.Page pageData = (com.salon.model.Page) request.getAttribute("pageData");

    String title = "";
    String desc = "";

    if (pageData != null) {
        title = pageData.getPageTitle();
        desc = pageData.getPageDescription();
    }

    // Redirect नंतर URL मधून message मिळवायचा
    String msg = request.getParameter("msg");
%>


<form action="updatePage" method="post">
  <div class="mb-3">
    <label for="pageTitle" class="form-label">Page Title</label>
    <input type="text" class="form-control" id="pageTitle" name="pageTitle"
           value="<%= title %>" required>
  </div>

  <div class="mb-3">
    <label for="pageDescription" class="form-label">Page Description</label>
    <textarea class="form-control" id="pageDescription"
              name="pageDescription" rows="5"><%= desc %></textarea>
  </div>

  <button type="submit" class="btn btn-outline-primary btn-sm">Update</button>

</form>

<br>

<% if (msg != null) { %>
    <div class="alert alert-success"><%= msg %></div>
<% } %>

<div class="card-footer text-center small text-muted">
                © Men's Salon Management System
              </div>
            </div>
          </div>