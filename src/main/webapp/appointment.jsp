<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>

<%
    List<String> serviceList = (List<String>) request.getAttribute("serviceList");
    String message = (String) request.getAttribute("message");
%>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>appointment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
    <!--External Link-->
    <link rel="stylesheet" href="css/Appointmentservice.css">
    <link rel="stylesheet" href="css/footer.css">
    <!--Font Family Poppine-->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&family=Work+Sans:ital,wght@0,100..900;1,100..900&display=swap"
        rel="stylesheet">
    <!--awsome icon-->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.0/css/all.min.css"
        integrity="sha512-DxV+EoADOkOygM4IR9yXP8Sb2qwgidEmeqAEmDKIOfPRQZOWbXCzLC6vjbZyy0vPisbH2SyW27+ddLVCN+OMzQ=="
        crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>

<body>

    
   <%@ include file="navbar.jsp" %>


<main>
    <section class="hero">
        <div class="hero_section">
            <h1>BOOK APPOINTMENT</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="index.jsp" style="text-decoration: none; color: #aa9144;">HOME</a></li>
                    <li class="breadcrumb-item active" aria-current="page" style="color: #777;">/ BOOK APPOINTMENT</li>
                </ol>
            </nav>
        </div>
    </section>

    <div class="appointmentSection mt-5 mb-5">
        <div class="container">
            <h1>APPOINTMENT FORM</h1>
            <p>Book your appointment to save salon rush.</p>

            <% if (message != null) { %>
                <div class="alert alert-info"><%= message %></div>
            <% } %>

            <div class="col-lg-8">
                <form class="row g-3" method="post" action="appointment">
                    <div class="col-lg-6 col-md-6">
                        <label for="name" class="form-label">NAME</label>
                        <input type="text" class="form-control" id="name" name="name" required>
                    </div>

                    <div class="col-lg-6 col-md-6">
                        <label for="phone" class="form-label">PHONE</label>
                        <input type="number" class="form-control" id="phone" name="phone" required>
                    </div>

                    <div class="col-lg-6 col-md-6">
                        <label for="email" class="form-label">EMAIL</label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>

                    <div class="col-lg-6 col-md-6">
                        <label for="service" class="form-label">SERVICE</label>
                        <select id="service" name="service" class="form-select" required>
                            <option value="">Select Service</option>
                            <% if (serviceList != null) {
                                   for (String s : serviceList) { %>
                                       <option value="<%= s %>"><%= s %></option>
                            <% } } %>
                        </select>
                    </div>

                    <div class="col-12">
                        <label for="appointmentDate" class="form-label">APPOINTMENT DATE</label>
                        <input type="date" class="form-control" id="appointmentDate" name="appointmentDate" required>
                    </div>

                    <div class="col-12">
                        <label for="appointment-time" class="form-label">APPOINTMENT TIME</label>
                        <input type="time" class="form-control" id="appointment-time" name="appointment-time"
                               min="09:00" max="17:00" value="10:00" required>
                    </div>

                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">BOOK</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>


  <%@ include file="footer.jsp" %>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
        crossorigin="anonymous"></script>
</body>

</html>