
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <title>PetalCart Admin Login</title>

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

        .login-container {
            width: 380px;
            max-width: calc(100% - 30px);
            margin: 80px auto;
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

        input {
            width: 100%;
            padding: 12px;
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

        .error-message {
            color: #d32f2f;
            text-align: center;
            margin-bottom: 20px;
        }

    </style>

</head>

<body>

    <div class="header">
        <h1>PetalCart</h1>
    </div>

    <div class="login-container">

        <h2>Admin Login</h2>

        <c:if test="${not empty error}">
            <p class="error-message">${error}</p>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/login"
              method="post">

            <label>Username</label>
            <input type="text" name="username" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Login</button>

        </form>

    </div>

</body>
</html>
