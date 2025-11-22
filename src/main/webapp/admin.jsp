<%
    if (session.getAttribute("adminName") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>

<!doctype html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>About Us</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    crossorigin="anonymous">

  <!--awsome icon-->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css"
    integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ=="
    crossorigin="anonymous" referrerpolicy="no-referrer" />
  <link rel="stylesheet" href="css/dashboard.css">
</head>

<body>
  <section>
    <!-- Fixed Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top d-none d-md-block top-navbar">
      <div class="container-fluid">
        <a class="navbar-brand" href="#"><img src="images\index\logo.png" alt=""
            style="height: auto; width: 250px;"></a>

        <div class="d-flex ms-auto">
          <!-- Admin Button -->
          <%
    String adminName = (String) session.getAttribute("adminName");
%>

<button class="btn btn-primary shadow-lg">
    <%= adminName != null ? adminName.toUpperCase() : "ADMIN" %>
</button>

        </div>
      </div>
    </nav>

    <!-- Responsive Offcanvas Navbar (visible on max-width: 768px) -->
    <nav class="navbar bg-body-tertiary fixed-top d-md-none">
      <div class="container-fluid">
        <a class="navbar-brand" href="#"><img src="images\index\logo.png" alt=""
            style="height: auto; width: 210px;"></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasNavbar"
          aria-controls="offcanvasNavbar" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasNavbar" aria-labelledby="offcanvasNavbarLabel">
          <div class="offcanvas-header">
            <h5 class="offcanvas-title" id="offcanvasNavbarLabel"><img src="assets\images\index\logo.png" alt=""
                style="height: auto; width: 210px;"></h5>
            <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
          </div>
          <div class="offcanvas-body mobile-nav">
            <ul class="navbar-nav justify-content-end flex-grow-1 pe-3">
              <li class="nav-item"><a class="nav-link" href="dashboard.jsp"><span><i
                      class="fa-solid fa-house"></i></span> Dashboard</a></li>

              <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown"
                  aria-expanded="false">
                  <span><i class="fa-solid fa-gears"> </i> </span>
                  Services
                </a>
                <ul class="dropdown-menu">
                  <li><a class="dropdown-item" href="addServices.jsp">Add Services</a></li>
                  <li><a class="dropdown-item" href="manageServices.jsp">Manage Services</a></li>
                </ul>
              </li>

              <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="page.jsp" role="button" data-bs-toggle="dropdown"
                  aria-expanded="false">
                  <span><i class="fa-solid fa-book"> </i> </span> Page
                </a>
                <ul class="dropdown-menu">
                  <li><a class="dropdown-item" href="aboutUs.jsp">About Us</a></li>
                  <li><a class="dropdown-item" href="contactUs.jsp">Contact Us</a></li>
                </ul>
              </li>

              <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="appointment.jsp" role="button" data-bs-toggle="dropdown"
                  aria-expanded="false">
                  <span><i class="fa-solid fa-square-check"> </i> </span> Appointment
                </a>
                <ul class="dropdown-menu">
                  <li><a class="dropdown-item" href="allAppointment.jsp">All Appointment</a></li>
                  <li><a href="appointmentList?type=new">New Appointments</a></li>
<li><a href="appointmentList?type=accepted">Accepted Appointments</a></li>
<li><a href="appointmentList?type=rejected">Rejected Appointments</a></li>

                </ul>
              </li>

              <li class="nav-item"><a class="nav-link" href="subcribe.jsp"><span><i class="fa-solid fa-user"> </i>
                  </span> Subcriber</a></li>
              <li class="nav-item"><a class="nav-link" href="addCustomer.jsp"><span><i class="fa-solid fa-user"> </i>
                  </span> Add Customer</a></li>
              <li class="nav-item"><a class="nav-link" href="customerList"><span><i class="fa-solid fa-users"></i>
                  </span> Customer List</a></li>
              <li class="nav-item"><a class="nav-link" href="dateReport.jsp"><span><i
                      class="fa-solid fa-file-lines"></i> </span> B/W Dates Report</a></li>
              <li class="nav-item"><a class="nav-link" href="salesReport.jsp"><span><i
                      class="fa-solid fa-file-lines"></i> </span> Sales Report</a></li>
              <li class="nav-item"><a class="nav-link" href="invoices.jsp"><span><i class="fa-solid fa-file-lines"></i>
                  </span> Invoices</a></li>
              <li class="nav-item"><a class="nav-link" href="searchAppointment.jsp"><span><i
                      class="fa-solid fa-magnifying-glass"></i> </span> Search Appointment</a></li>
              <li class="nav-item"><a class="nav-link" href="searchInvoice.jsp"><span><i
                      class="fa-solid fa-magnifying-glass"></i> </span> Search Invoice</a></li>
               <li class="nav-item">
    <a class="nav-link link-light" href="adminPage?page=manageAdmin">
        <span><i class="fa-solid fa-user-shield"></i></span> Manage Admin
    </a>
</li>
               
            </ul>
            </li>
            </ul>
          </div>
        </div>
      </div>
    </nav>

    <div class="container-fluid pt-3">
      <div class="row" style="margin-top: 19px;">
        <!-- Permanent Sidebar (hidden on max-width: 768px) -->
        <nav class="col-md-2  d-none d-md-block vh-100 pt-5 position-fixed sidebar">
          <ul class="nav flex-column nav-pills mt-3">
          
            <li class="nav-item"><a class="nav-link link-light"  href="adminPage?page=dashboard"><span><i
                    class="fa-solid fa-house"></i> </span> Dashboard</a></li>

            <li class="nav-item">
              <a class="nav-link link-light dropdown-toggle" data-bs-toggle="collapse" href="#servicesMenu"
                role="button" aria-expanded="false">
                <span><i class="fa-solid fa-gears"> </i> </span>
                Services
              </a>
              <ul class="collapse list-unstyled ps-3" id="servicesMenu">
                <li><a class="nav-link link-light" href="adminPage?page=addServices">Add Services</a></li>
                <li><a class="nav-link link-light" href="adminPage?page=manageServices">Manage Services</a></li>
              </ul>
            </li>

            <li class="nav-item">
              <a class="nav-link link-light dropdown-toggle" data-bs-toggle="collapse" href="#pageMenu" role="button"
                aria-expanded="false">
                <span><i class="fa-solid fa-book"> </i> </span>
                Page
              </a>
              <ul class="collapse list-unstyled ps-3" id="pageMenu">
                <li><a class="nav-link link-light" href="adminPage?page=aboutUs">About Us</a></li>
                <li><a class="nav-link link-light" href="adminPage?page=contactUs">Contact Us</a></li>
              </ul>
            </li>

            <li class="nav-item">
              <a class="nav-link link-light dropdown-toggle" data-bs-toggle="collapse" href="#appointmentMenu"
                role="button" aria-expanded="false">
                <span><i class="fa-solid fa-square-check"> </i> </span>
                Appointment
              </a>
              <ul class="collapse list-unstyled ps-3" id="appointmentMenu">
              
                <li><a class="nav-link link-light" href="appointmentList?type=new">New Appointments</a></li>
				<li><a class="nav-link link-light" href="appointmentList?type=accepted">Accepted Appointments</a></li>
				<li><a class="nav-link link-light" href="appointmentList?type=rejected">Rejected Appointments</a></li>
              </ul>
            </li>


           
            <li class="nav-item">
    <a class="nav-link link-light" href="adminPage?page=addCustomer">
        <span><i class="fa-solid fa-user"></i></span> Add Customer
    </a>
</li>

            <li class="nav-item">
    <a class="nav-link link-light" href="adminPage?page=customerList">
        <span><i class="fa-solid fa-users"></i></span> Customer List
    </a>
</li>

            <li class="nav-item"><a class="nav-link link-light" href="adminPage?page=reportForm"><span><i
                    class="fa-solid fa-file-lines"></i> </span> B/W Dates Report</a></li>
            <li class="nav-item"><a class="nav-link link-light" href="adminPage?page=reportFilter"><span><i
                    class="fa-solid fa-file-lines"></i> </span> Sales Report</a></li>
         <li class="nav-item">
    <a class="nav-link link-light" href="adminPage?page=invoiceList">
        <span><i class="fa-solid fa-file-lines"></i></span> Invoices
    </a>
</li>

       
            
                    
             <li class="nav-item">
    <a class="nav-link link-light" href="adminPage?page=manageAdmin">
        <span><i class="fa-solid fa-user-shield"></i></span> Manage Admin
    </a>
</li>

<li class="nav-item"><a class="nav-link link-light" href="admin-login.jsp"><span><i
                    class="fa-solid fa-right-from-bracket"></i></span> Logout</a></li>
             
          </ul>
          
        </nav>

        <!-- Main Content -->
        <main class="col-12 col-md-10 offset-md-2" style="padding-top: 40px;">
         	 <%
    String contentPage = (String) request.getAttribute("contentPage");
    if (contentPage == null || contentPage.isEmpty()) {
        contentPage = "dashboard.jsp";
    }
%>

<jsp:include page="<%= contentPage %>" />

        </main>

      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
      crossorigin="anonymous"></script>
  </section>
</body>

</html>