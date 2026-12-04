
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed | PetalCart</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f7f8f3;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.success-container {
    background: white;
    width: 90%;
    max-width: 520px;
    padding: 50px 35px;
    text-align: center;
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.success-icon {
    width: 85px;
    height: 85px;
    background: #e5f5e9;
    color: #31965a;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 45px;
    margin: 0 auto 25px;
}

h1 {
    color: #315b3c;
    font-size: 29px;
    margin-bottom: 15px;
}

.message {
    color: #666;
    font-size: 16px;
    line-height: 1.6;
    margin-bottom: 25px;
}

.order-box {
    background: #f5f8f2;
    padding: 18px;
    border-radius: 10px;
    margin-bottom: 25px;
}

.order-label {
    color: #777;
    font-size: 14px;
    margin-bottom: 7px;
}

.order-id {
    color: #315b3c;
    font-size: 22px;
    font-weight: bold;
}

.thank-you {
    color: #777;
    font-size: 14px;
    margin-bottom: 28px;
}

.shop-btn {
    display: inline-block;
    background: #527b4d;
    color: white;
    padding: 13px 30px;
    border-radius: 7px;
    text-decoration: none;
    font-size: 15px;
    font-weight: 600;
    transition: 0.3s;
}

.shop-btn:hover {
    background: #365e37;
    transform: translateY(-2px);
}

.brand {
    color: #527b4d;
    font-size: 14px;
    font-weight: bold;
    margin-top: 30px;
    letter-spacing: 1px;
}

@media (max-width: 480px) {
    .success-container {
        padding: 35px 22px;
    }

    h1 {
        font-size: 24px;
    }
}
</style>

</head>

<body>

    <div class="success-container">

        <div class="success-icon">
            &#10003;
        </div>

        <h1>Order Confirmed!</h1>

        <p class="message">
            Your order has been placed successfully.
            We are preparing your flowers with care.
        </p>

        <div class="order-box">
            <p class="order-label">Your Order ID</p>
            <p class="order-id">${orderId}</p>
        </div>

        <p class="thank-you">
            Thank you for choosing PetalCart!
        </p>

        <a href="${pageContext.request.contextPath}/"
           class="shop-btn">
            Continue Shopping
        </a>

        <div class="brand">
            PetalCart
        </div>

    </div>

</body>
</html>
