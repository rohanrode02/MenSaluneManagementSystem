
    <header>
        <!--Nav Bar for Laptop Screen-->
        <nav class="navbar navbar-expand-lg fixed-top d-none d-lg-flex bg-light">
            <div class="container">
                <a class="navbar-brand" href="#">
                    <img src="./images/index/logo.png" alt="logoImage" class="logo img-fluid">
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                    aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link active" aria-current="page" href="index.jsp">HOME</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="serviceList">SERVICE LIST</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="contact">CONTACT</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="appointment">BOOK APPOINTMENT</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="admin-login.jsp">ADMIN</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        <!--Nav bar for mobile screen-->
        <nav class="navbar fixed-top d-lg-none" style="background-color: #fff;">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">
                    <img src="./assets/images/index/logo.png" alt="logoImage" class="logo img-fluid">
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="offcanvas"
                    data-bs-target="#offcanvasNavbar" aria-controls="offcanvasNavbar" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasNavbar"
                    aria-labelledby="offcanvasNavbarLabel">
                    <div class="offcanvas-header">
                        <a class="navbar-brand" href="#">
                            <img src="./assets/images/index/logo.png" alt="logoImage" class="logo img-fluid">
                        </a>
                        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
                    </div>
                    <div class="offcanvas-body">
                        <ul class="navbar-nav justify-content-end flex-grow-1 pe-3">
                            <li class="nav-item">
                                <a class="nav-link active" aria-current="page" href="index.jsp">HOME</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="serviceList">SERVICE LIST</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="contact">CONTACT</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="appointment">BOOK APPOINTMENT</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="#">ADMIN</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </nav>
    </header>

