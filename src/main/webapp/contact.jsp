
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>contact</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
    <!--External Link-->
    <link rel="stylesheet" href="./css/contactwithadmin.css">
    <link rel="stylesheet" href="./css/footer.css">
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
    <main class="contactMatin">
        <section class="hero">
            <div class="hero_section">
                <h1>SALON SERVICE</h1>
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="index.jsp"
                                style="text-decoration: none; color: #aa9144;">HOME </a>
                        </li>
                        <li class="breadcrumb-item active" aria-current="page" style="color: #777;">/ CONTACT US</li>
                    </ol>
                </nav>
            </div>
        </section>

        <div class="contact-section container mt-5 mb-5">
            <div class="row">
                <div class="col-lg-4 col-md-6 col-sm-12">
                    <div class="contact p-4 rounded" style="background-color: #f4f1ec">
                        <h5 style="font-size: 18px; line-height: 28px;">CONTACT INFO</h5>
                       <%@ page import="com.salon.model.Contact" %>

<%
    Contact c = (Contact) request.getAttribute("contact");
%>
						<h6>Address</h6>
						<p><%= c.getAddress() %></p>
                        <h6>Phone</h6>
                        <p><%= c.getMobile() %></p>
                        <h6>Email</h6>
                       <p><%= c.getEmail() %></p>
                        <h6>Timing</h6>
                        <p><%= c.getEmail() %></p>


                        
                        
                    </div>

                    <div class="contact p-4 rounded mt-2" style="background-color: #f4f1ec;">
                        <i class="fa-brands fa-facebook-f"></i>
                        <i class="fa-brands fa-twitter"></i>
                        <i class="fa-brands fa-google-plus-g"></i>
                        <i class="fa-brands fa-linkedin-in"></i>
                        <i class="fa-brands fa-youtube"></i>
                    </div>
                </div>
                <div class="col-lg-7 col-md-6 col-sm-12">
                    <div class="about mt-4 ms-4">
                                               <%@ page import="com.salon.model.Page" %>
<%
    Page about = (Page) request.getAttribute("about");
%>

<h1>About us</h1>
    <p style="text-transform: uppercase;"><%= (about != null && about.getPageTitle() != null) ? about.getPageTitle() : "ABOUT US" %></p>
    
    <p>
        <%= (about != null && about.getPageDescription() != null) 
            ? about.getPageDescription() 
            : "Our main focus is on quality and hygiene. Our Parlour is well equipped with advanced technology equipments..." %>
    </p>
                    </div>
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