
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PetalCart | Checkout</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Arial', sans-serif;
    background: #f8f3f5;
    padding: 40px 20px;
    color: #333;
}

.container {
    max-width: 850px;
    margin: auto;
    background: #fff;
    padding: 35px 40px;
    border-radius: 14px;
    box-shadow: 0 5px 25px rgba(139, 58, 98, 0.10);
}

h2 {
    color: #8b3a62;
    font-size: 25px;
    margin-bottom: 20px;
    padding-bottom: 12px;
    border-bottom: 2px solid #f1dce6;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    margin-bottom: 20px;
}

th {
    background: #f5eaf0;
    color: #783451;
    font-weight: 600;
    padding: 15px 12px;
    text-align: left;
}

td {
    padding: 14px 12px;
    border-bottom: 1px solid #eee;
    font-size: 14px;
}

tr:hover td {
    background: #fdf9fb;
}

.total {
    text-align: right;
    font-size: 22px;
    font-weight: bold;
    color: #8b3a62;
    margin: 25px 0 35px;
    padding: 18px;
    background: #fbf3f7;
    border-radius: 8px;
}

/* Delivery form */

form {
    margin-top: 25px;
}

label {
    display: block;
    margin: 18px 0 8px;
    font-size: 14px;
    font-weight: 600;
    color: #555;
}

input,
textarea {
    width: 100%;
    padding: 13px 14px;
    border: 1px solid #ddd;
    border-radius: 7px;
    font-size: 14px;
    font-family: Arial, sans-serif;
    outline: none;
    transition: border-color 0.3s, box-shadow 0.3s;
}

input:focus,
textarea:focus {
    border-color: #a34c76;
    box-shadow: 0 0 0 3px rgba(163, 76, 118, 0.10);
}

textarea {
    resize: vertical;
    min-height: 100px;
}

button,
a {
    display: inline-block;
    padding: 13px 24px;
    border: none;
    border-radius: 7px;
    text-decoration: none;
    cursor: pointer;
    margin-top: 22px;
    font-size: 14px;
    font-weight: 600;
    transition: background 0.3s, transform 0.2s;
}

.place-order {
    background: #8b3a62;
    color: white;
}

.place-order:hover {
    background: #702c4d;
    transform: translateY(-2px);
}

.back {
    background: #eee;
    color: #444;
    margin-left: 10px;
}

.back:hover {
    background: #ddd;
}

/* Responsive design */

@media (max-width: 600px) {
    body {
        padding: 15px 10px;
    }

    .container {
        padding: 22px 16px;
    }

    table {
        font-size: 12px;
    }

    th, td {
        padding: 10px 6px;
    }

    .total {
        font-size: 18px;
    }

    button, a {
        padding: 11px 15px;
    }
}

</style>
</head>

<body>

<div class="container">

    <h2>Order Summary</h2>

    <table>
        <tr>
            <th>Flower</th>
            <th>Price / 100g</th>
            <th>Quantity</th>
            <th>Amount</th>
        </tr>

        <c:forEach var="item" items="${cartItems}">
            <tr>
                <td>${item.flowerName}</td>
                <td>₹${item.pricePerG}</td>
                <td>${item.quantity} g</td>
                <td>₹${item.totalPrice}</td>
            </tr>
        </c:forEach>
    </table>

    <div class="total">
        Grand Total: ₹${grandTotal}
    </div>

	
	<form action="${pageContext.request.contextPath}/placeOrder"
      	method="post">

    	<h2>Delivery Details</h2>

   	 	<label>Customer Name</label>
    	<input type="text" name="name" required>

    	<label>Phone Number</label>
    	<input type="tel" name="phone"
           	pattern="[0-9]{10}" maxlength="10" required>

   		<label>Delivery Address</label>
    	<textarea name="address" rows="4" required></textarea>

    	<h3>Order Total: ₹${grandTotal}</h3>

    	<button type="submit" class="place-order">
        Continue to Payment
    </button>

	</form>
		
    <a href="${pageContext.request.contextPath}/cart"
       class="back">
        Back to Cart
    </a>

</div>

</body>
</html>
