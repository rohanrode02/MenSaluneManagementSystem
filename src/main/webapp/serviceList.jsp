<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.salon.model.Service" %>

<%
    List<Service> serviceList = (List<Service>) request.getAttribute("serviceList");
%>

<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Salon Service List</title>
    
    <link rel="stylesheet" href="./css/service.css">
    <link rel="stylesheet" href="css/footer.css">
   
     
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
        crossorigin="anonymous">
    
</head>

<body>
<%@ include file="navbar.jsp" %>

    <main class="service-page">
        <section class="hero">
            <div class="hero_section text-center py-4">
                <h1>SALON SERVICE</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb justify-content-center">
                        <li class="breadcrumb-item"><a href="index.jsp"
                                style="text-decoration: none; color: #aa9144;">HOME</a></li>
                        <li class="breadcrumb-item active" aria-current="page" style="color: #777;">/ SERVICE LIST</li>
                    </ol>
                </nav>
            </div>
        </section>

        <div class="container pt-5 pb-5">
            <div class="text-center mb-4">
                <h3>OUR SERVICE PRICES</h3>
                <p>Far far away, behind the word mountains, far from the countries Vokalia and Consonantia</p>
            </div>

            <div class="table-responsive">
                <table class="table table-bordered table-striped table-hover align-middle text-center">
                    <thead class="table-dark">
                        <tr>
                            <th>No.</th>
                            <th>Service Name</th>
                            <th>Service Price</th>
                            <th>Description</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (serviceList == null || serviceList.isEmpty()) {
                        %>
                            <tr>
                                <td colspan="4" class="text-center text-muted">No Services Available</td>
                            </tr>
                        <%
                            } else {
                                int count = 1;
                                for (Service s : serviceList) {
                        %>
                            <tr>
                                <td><%= count++ %></td>
                                <td><%= s.getServiceName() %></td>
                                <td>₹ <%= s.getCost() %></td>
                                <td><%= s.getDescription() %></td>
                            </tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="appointmentSection  py-4">
            <div class="container text-center">
                <div class="row align-items-center">
                    <div class="col-lg-8 col-md-7 col-sm-12">
                        <h3>BOOK YOUR ONLINE APPOINTMENT</h3>
                        <p>Call to action button for booking appointment.</p>
                    </div>
                    <div class="col-lg-4 col-md-5 col-sm-12">
                        <a href="appointment" class="btn btn-primary rounded-pill px-4">BOOK APPOINTMENT</a>
                    </div>
                </div>
            </div>
        </div>
    </main>
    
    <div class="rohan">
    <%@ include file="footer.jsp" %>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
        crossorigin="anonymous"></script>
</body>
</html>
