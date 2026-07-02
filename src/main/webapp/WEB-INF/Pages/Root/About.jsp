<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.model.Customer" %>
<%@ page isELIgnored="false" %>
<%-- About Us page --%>
<!doctype html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/Root/Aboutus.css">
  <title>RentAll - About Us</title>

</head>

<c:set var="activePage" value="about" scope="request" />

<body>
  <%-- Navigation bar --%>
  <jsp:include page="/WEB-INF/Pages/Includes/Navbar.jsp" />

  <%-- Page header section --%>
  <section class="page_header">
    <h1>About RentAll</h1>
    <p>
      Discover our story, our mission, and the passionate team dedicated to making your journey unforgettable.
    </p>
  </section>

  <%-- Company story section --%>
  <section class="section_container">
    <div class="story_wrapper">
      <%-- Story text and statistics --%>
      <div class="story_content">
        <h2>Driven by a Passion for Seamless Travel</h2>
        <p>
          Founded in Kathmandu, RentAll started with a simple vision: to eliminate the hassle from car rentals.
          We realized that exploring our beautiful country, or just getting around the city, shouldn't involve
          complex paperwork or hidden fees.
        </p>
        <p>
          Today, we pride ourselves on offering a modern, diverse fleet of vehicles paired with top-tier
          customer service. Whether you're navigating the bustling streets of Thamel or heading out for a rugged
          mountain adventure, we ensure you have the perfect ride.
        </p>

        <%-- Company statistics --%>
        <div class="story_stats">
          <div class="stat_item">
            <h4>${not empty totalVehicles ? totalVehicles : '0'}+</h4>
            <span>Vehicles Available</span>
          </div>
          <div class="stat_item">
            <h4>24/7</h4>
            <span>Customer Support</span>
          </div>
          <div class="stat_item">
            <h4>${not empty totalCustomers ? totalCustomers : '0'}+</h4>
            <span>Happy Clients</span>
          </div>
        </div>
      </div>
      <%-- Story image --%>
      <div class="story_image">
        <img
          src="https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&q=80&w=800&h=600"
          alt="RentAll Fleet" />
      </div>
    </div>
  </section>




  <%-- Footer include --%>
  <jsp:include page="/WEB-INF/Pages/Includes/Footer.jsp" />
  <script>
    document.addEventListener("DOMContentLoaded", function () {
      const menuBtn = document.getElementById('menu-btn');
      const navLinks = document.getElementById('nav-links');
      if (menuBtn && navLinks) {
        menuBtn.addEventListener('click', () => navLinks.classList.toggle('active'));
      }
    });
  </script>
</body>

</html>