
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add New Flower - PetalCart</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 450px;
            margin: 60px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #8b3a62;
            margin-bottom: 30px;
        }

        label {
            display: block;
            color: #555;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 11px;
            margin-bottom: 22px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }

        input:focus {
            outline: none;
            border-color: #8b3a62;
        }

        button {
            width: 100%;
            padding: 12px;
            background-color: #8b3a62;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            cursor: pointer;
        }

        button:hover {
            background-color: #702d4e;
        }

        .error {
            color: #d32f2f;
            text-align: center;
            margin-bottom: 20px;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 22px;
            color: #8b3a62;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

    <div class="container">

        <h2>Add New Flower</h2>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/saveFlower"
              method="post">

            <label>Flower Name</label>
            <input type="text" name="flowerName" required>

            <label>Price per 100g</label>
            <input type="number" name="price"
                   min="0.01" step="0.01" required>

            <label>Initial Stock (grams)</label>
            <input type="number" name="initialStock"
                   min="0" required>

            <button type="submit">Add Flower</button>

        </form>

        <a class="back-link"
           href="${pageContext.request.contextPath}/admin/dashboard">
            Back to Dashboard
        </a>

    </div>

</body>
</html>
