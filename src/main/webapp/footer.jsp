<%@ page import="com.salon.dao.ContactDAO, com.salon.model.Contact" %>

<%
    ContactDAO dao = new ContactDAO();
    Contact fc = dao.getContact();   // Footer contact info
%>


<footer class="site-footer">

        <div class="row w-100">
            <div class="col-lg-4 col-md-4 log-sm-12">
                <h4 style="margin-left: 35px;">SALON ADDRESS SALON</h4>
                <ul>
                <% if (fc != null) { %>
                    <li class="d-flex align-items-center ">
                        <i class="fa-solid fa-location-dot"></i>
                        <span><%= fc.getAddress() %></span>
                    </li>

                    <li><i class="fa-solid fa-phone"></i> <%= fc.getMobile() %></li>
                    <li><i class="fa-regular fa-envelope"></i> <%= fc.getEmail() %></li>
                    <li><i class="fa fa-clock"></i> <%= fc.getTime() %></li>
                    <% } else { %>
    <p style="color: red;">Contact information not available!</p>
<% } %>
                </ul>
     
                
            </div>
            <div class="col-lg-4 col-md-4 log-sm-12">
                <h4 style="margin-left: 34px;">SOCIAL FEED</h4>
                <ul>
                    <li><i class="fa-brands fa-facebook-f"></i> Facebook</li>
                    <li><i class="fa-brands fa-twitter"></i> Twitter</li>
                    <li><i class="fa-brands fa-google-plus-g"></i> Google Plus</li>
                    <li><i class="fa-brands fa-linkedin-in"></i> Linked In</li>
                    <li><i class="fa-brands fa-youtube"></i> Youtube</li>
                </ul>
            </div>
             <div class="col-lg-4 col-md-4 log-sm-12">
                <h4 style="margin-left: 34px;">Page</h4>
                <ul>
                   
                     <li class="nav-item">
                            <a class="nav-link active" aria-current="page" href="index.jsp">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="serviceList">Service List</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="contact.jsp">Contact</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="appointment">Book Appointment</a>
                        </li>
                        
                </ul>
                
                
            </div>
            
             <p style="text-align: center;  background-color: #282725; ">© Men's Salon Management System</p>

        </div>

    </footer>
    