
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

    <title>PetalCart Admin Dashboard</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f5f5;
            margin: 0;
            padding: 0;
        }

        .header {
            background-color: #8b3a62;
            color: white;
            padding: 25px;
            text-align: center;
        }

        .header h1 {
            margin: 0;
            font-size: 28px;
        }

        .container {
            width: 85%;
            max-width: 1000px;
            margin: 45px auto;
            text-align: center;
        }

        h2 {
            color: #8b3a62;
            margin-bottom: 30px;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .card {
            background-color: white;
            padding: 35px 20px;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 18px rgba(0, 0, 0, 0.12);
        }

        .card h3 {
            color: #8b3a62;
            margin-bottom: 12px;
        }

        .card p {
            color: #777;
            font-size: 14px;
            margin-bottom: 22px;
        }

        .btn {
            display: inline-block;
            background-color: #8b3a62;
            color: white;
            padding: 11px 25px;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #702d4e;
        }

        .logout {
            display: inline-block;
            margin-top: 35px;
            background-color: #555;
            color: white;
            padding: 11px 28px;
            border-radius: 6px;
            text-decoration: none;
        }

        .logout:hover {
            background-color: #333;
        }

        @media (max-width: 600px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
            }

            .container {
                width: 92%;
            }
        }
    </style>

</head>

<body>

    <div class="header">
        <h1>Welcome to PetalCart Admin Panel</h1>
    </div>

    <div class="container">

        <h2>Dashboard - Flower Management</h2>

        <div class="dashboard-grid">

            <div class="card">
                <h3>Add New Flower</h3>
                <p>Add a new flower with its price and initial stock.</p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/admin/addFlower">
                    Add Flower
                </a>
            </div>

            <div class="card">
                <h3>View Flowers</h3>
                <p>View all flowers available in PetalCart.</p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/admin/viewFlowers">
                    View Flowers
                </a>
            </div>

            <div class="card">
                <h3>Update Flower Price</h3>
                <p>Change the price of an existing flower.</p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/admin/updatePrice">
                    Update Price
                </a>
            </div>

            <div class="card">
                <h3>Manage Flower Stock</h3>
                <p>Add additional stock for existing flowers.</p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/admin/updateStock">
                    Add Stock
                </a>
            </div>

        </div>

        <a class="logout"
           href="${pageContext.request.contextPath}/admin/logout">
            Logout
        </a>

    </div>

</body>
</html>
