
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>Update Flower Price - PetalCart</title>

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
            width: 450px;
            max-width: calc(100% - 30px);
            margin: 60px auto;
            padding: 35px;
            background-color: white;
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

        input, select {
            width: 100%;
            padding: 12px;
            margin-bottom: 22px;
            border: 1px solid #ddd;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
            background-color: white;
        }

        input:focus, select:focus {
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

        .error-message {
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

    <div class="header">
        <h1>PetalCart Admin Panel</h1>
    </div>

    <div class="container">

        <h2>Update Flower Price</h2>

        <c:if test="${not empty error}">
            <p class="error-message">${error}</p>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/savePrice"
              method="post">

            <label>Select Flower</label>

            <select name="flowerId" required>
                <option value="">Select Flower</option>

                <c:forEach var="flower" items="${flowers}">
                    <option value="${flower.flowerId}">
                        ${flower.flowerName}
                    </option>
                </c:forEach>

            </select>

            <label>New Price per 100g</label>

            <input type="number" name="price"
                   min="0.01" step="0.01" required>

            <button type="submit">Update Price</button>

        </form>

        <a class="back-link"
           href="${pageContext.request.contextPath}/admin/dashboard">
            Back to Dashboard
        </a>

    </div>

</body>
</html>
