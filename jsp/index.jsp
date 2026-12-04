 
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>PetalCart | Flower Shop</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-color: #fff9f8;
            color: #333;
        }

        /* Navigation bar */
        nav {
            background-color: #fff;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .logo {
            color: #d45d79;
            font-size: 27px;
            font-weight: bold;
        }

        nav a {
            text-decoration: none;
            color: #444;
            margin-left: 25px;
            font-size: 15px;
        }

        nav a:hover {
            color: #d45d79;
        }

        /* Welcome banner */
        .hero {
            text-align: center;
            padding: 65px 20px;
            background-color: #fce4ec;
        }

        .hero h1 {
            color: #ad4564;
            font-size: 38px;
            margin-bottom: 15px;
        }

        .hero p {
            font-size: 17px;
            color: #694b55;
        }

        /* Flower section */
        .container {
            padding: 45px 7%;
        }

        .section-title {
            text-align: center;
            font-size: 30px;
            color: #ad4564;
            margin-bottom: 35px;
        }

        .flower-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 25px;
        }

        .flower-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
            transition: transform 0.3s;
        }

        .flower-card:hover {
            transform: translateY(-5px);
        }

        .flower-card h3 {
            color: #ad4564;
            font-size: 21px;
            margin-bottom: 15px;
        }

        .price {
            color: #333;
            font-size: 19px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .stock {
            color: #666;
            font-size: 14px;
            margin-bottom: 18px;
        }

        .available {
            color: green;
        }

        .out-stock {
            color: red;
        }

        .btn {
            display: inline-block;
            padding: 10px 22px;
            background-color: #d45d79;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            border: none;
            cursor: pointer;
        }

        .btn:hover {
            background-color: #ad4564;
        }

        .empty-message {
            text-align: center;
            color: #777;
            grid-column: 1 / -1;
            padding: 30px;
        }

        footer {
            background-color: #ad4564;
            color: white;
            text-align: center;
            padding: 18px;
            margin-top: 40px;
        }

        @media(max-width: 600px) {
            nav {
                flex-direction: column;
                gap: 15px;
            }

            nav a {
                margin: 0 8px;
            }

            .hero h1 {
                font-size: 28px;
            }
        }
    </style>
</head>

<body>

    <!-- Navigation bar -->
    <nav>
        <div class="logo">🌸 PetalCart</div>

        <div>
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="#flowers">Flowers</a>
            <a href="${pageContext.request.contextPath}/admin/login">Admin Login</a>
        </div>
    </nav>

    <!-- Welcome banner -->
    <section class="hero">
        <h1>Welcome to PetalCart</h1>
        <p>Fresh Flowers, Beautiful Moments!</p>
        <p>Find your favourite flowers at the best prices.</p>
    </section>

    <!-- Flower catalogue -->
    <section class="container" id="flowers">

        <h2 class="section-title">Our Flowers</h2>

        <div class="flower-grid">

            <c:forEach var="flower" items="${flowers}">

                <div class="flower-card">

                    <h3>${flower.flowerName}</h3>

                    <p class="price">
                        ₹ ${flower.pricePerG} / 100g
                    </p>

                    <p class="stock">
                        Available Stock: ${flower.stockAvail} g
                    </p>

                    <c:choose>
                        <c:when test="${flower.stockAvail > 0}">
                            <span class="available">In Stock</span>
                            <br><br>

                            <a href="${pageContext.request.contextPath}/addToCart?flowerId=${flower.flowerId}"
                               class="btn">
                                Buy Now
                            </a>
                        </c:when>

                        <c:otherwise>
                            <span class="out-stock">Out of Stock</span>
                        </c:otherwise>
                    </c:choose>

                </div>

            </c:forEach>

            <c:if test="${empty flowers}">
                <p class="empty-message">
                    No flowers are currently available.
                    Please visit again later!
                </p>
            </c:if>

        </div>

    </section>

    <!-- Footer -->
    <footer>
        <p>© 2026 PetalCart. All Rights Reserved.</p>
    </footer>

</body>
</html>