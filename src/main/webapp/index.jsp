<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>HOME</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
    <!--External Link-->
    <link rel="stylesheet" href="css/home.css">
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
     
    <!--Hero section-->
    <main>
        <section class="hero">
            <div class="hero_section">
                <h1>MEN'S SALON</h1>
                <h1>MANAGEMENT SYSTEM</h1>
                <p><i>Your Types. Your Style. Your Color.</i></p>
                <a href="appointment.jsp" class="btn rounded-pill">MAKE AN APPOINTMENT</a>
            </div>
        </section>

        <div class="aboutUs" style="background-color: #f4f1ec">
            <div class="container">
                <div class="row ">
                    <div class="col-lg-4 col-md-4 sm-12">
                        <img src="images/index/image.png" alt="" class="img-fluid">
                    </div>

                    <div class="aboutPara col-lg-6 col-md-6 sm-12">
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
        </div>
    </main>
    
     <%@ include file="footer.jsp" %>




    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
        crossorigin="anonymous"></script>
</body>

</html>


