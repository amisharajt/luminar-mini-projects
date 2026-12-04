
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>Flower Details - PetalCart</title>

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
            padding: 22px;
            text-align: center;
        }

        .container {
            width: 85%;
            max-width: 900px;
            margin: 50px auto;
            padding: 30px;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            color: #8b3a62;
            margin-bottom: 25px;
        }

        .success-message {
            color: green;
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background-color: #8b3a62;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 13px;
            border-bottom: 1px solid #eee;
            color: #555;
        }

        tr:hover {
            background-color: #fdf7fa;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            padding: 10px 20px;
            background-color: #8b3a62;
            color: white;
            border-radius: 6px;
            text-decoration: none;
        }

        .back-link:hover {
            background-color: #702d4e;
        }

    </style>

</head>

<body>

    <div class="header">
        <h1>PetalCart Admin Panel</h1>
    </div>

    <div class="container">

        <h2>Flower Details</h2>

        <c:if test="${not empty message}">
            <p class="success-message">${message}</p>
        </c:if>

        <table>

            <tr>
                <th>Flower ID</th>
                <th>Flower Name</th>
            </tr>

            <c:forEach var="flower" items="${flowers}">

                <tr>
                    <td>${flower.flowerId}</td>
                    <td>${flower.flowerName}</td>
                </tr>

            </c:forEach>

        </table>

        <a class="back-link"
           href="${pageContext.request.contextPath}/admin/dashboard">
            Back to Dashboard
        </a>

    </div>

</body>
</html>
