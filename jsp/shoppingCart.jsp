
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>PetalCart | My Cart</title>

<style>

body {
    font-family: Arial, sans-serif;
    background: #f8f5f5;
    margin: 0;
    padding: 30px;
}

.cart-container {
    max-width: 950px;
    margin: auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.08);
}

h2 {
    color: #8b3a62;
    margin-bottom: 25px;
}

.cart-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    padding: 20px 0;
    border-bottom: 1px solid #eee;
    flex-wrap: wrap;
}

.flower-details {
    flex: 1;
    min-width: 150px;
}

.flower-details h3 {
    margin: 0 0 10px;
    color: #444;
}

.flower-details p {
    margin: 6px 0;
    color: #777;
    font-size: 14px;
}

.stock {
    color: green !important;
}

.quantity-section {
    min-width: 140px;
}

.quantity-input {
    width: 100px;
    padding: 9px;
    margin-top: 7px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.amount {
    font-weight: bold;
    color: #8b3a62;
    min-width: 100px;
    text-align: center;
}

.update-btn {
    background: #8b3a62;
    color: white;
    border: none;
    padding: 8px 14px;
    border-radius: 5px;
    cursor: pointer;
}

.remove-btn {
    background: #dc3545;
    color: white;
    border: none;
    padding: 9px 14px;
    border-radius: 5px;
    cursor: pointer;
}

.cart-total {
    text-align: right;
    margin-top: 25px;
    font-size: 22px;
    font-weight: bold;
    color: #8b3a62;
}

.cart-actions {
    display: flex;
    justify-content: space-between;
    margin-top: 30px;
    gap: 15px;
}

.continue-btn,
.checkout-btn {
    padding: 12px 20px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    text-decoration: none;
    font-size: 14px;
}

.continue-btn {
    background: #eee;
    color: #444;
}

.checkout-btn {
    background: #8b3a62;
    color: white;
}

.error-message {
    color: #dc3545;
    background: #fff0f0;
    padding: 12px;
    border-radius: 5px;
    margin-bottom: 20px;
}

.empty-cart {
    text-align: center;
    padding: 45px;
    color: #777;
}

button:hover {
    opacity: 0.85;
}

@media(max-width: 650px) {

    body {
        padding: 12px;
    }

    .cart-container {
        padding: 18px;
    }

    .cart-item {
        align-items: flex-start;
    }

    .cart-actions {
        flex-direction: column;
    }

    .cart-actions a {
        text-align: center;
    }

}

</style>


<script>

// Calculate individual flower amount and grand total

function priceCalcu() {

    let items = document.querySelectorAll(".cart-item");

    let grandTotal = 0;

    items.forEach(function(item) {

        let price = parseFloat(item.dataset.price);

        let quantityInput = item.querySelector(".quantity-input");

        let quantity = parseFloat(quantityInput.value) || 0;

        // Price is per 100 grams
        let amount = (price * quantity) / 100;

        item.querySelector(".amount").innerText =
            "₹" + amount.toFixed(2);

        grandTotal += amount;

    });

    document.getElementById("grandTotal").innerText =
        "₹" + grandTotal.toFixed(2);

}

</script>

</head>


<body>

<div class="cart-container">

    <h2>My Shopping Cart</h2>


    <!-- Display error message -->

    <c:if test="${not empty error}">

        <div class="error-message">
            ${error}
        </div>

    </c:if>


    <!-- Check whether cart is empty -->

    <c:if test="${empty cartItems}">

        <div class="empty-cart">

            <h3>Your Cart is Empty!</h3>

            <p>You haven't added any flowers to your cart yet.</p>

            <a href="${pageContext.request.contextPath}/"
               class="continue-btn">

                Continue Shopping

            </a>

        </div>

    </c:if>


    <!-- Display cart items -->

    <c:if test="${not empty cartItems}">

        <c:forEach var="item" items="${cartItems}">

            <div class="cart-item"
                 data-price="${item.pricePerG}">


                <!-- Flower details -->

                <div class="flower-details">

                    <h3>${item.flowerName}</h3>

                    <p>
                        Price: ₹${item.pricePerG} / 100g
                    </p>

                    <p class="stock">
                        Available Stock: ${item.stockAvail} grams
                    </p>

                </div>


                <!-- Quantity update -->

                <div class="quantity-section">

                    <form action="${pageContext.request.contextPath}/updateCart"
                          method="post">

                        <input type="hidden"
                               name="flowerId"
                               value="${item.flowerId}">

                        <label>Quantity (grams)</label>

                        <br>

                        <input type="number"
                               class="quantity-input"
                               name="quantity"
                               min="50"
                               step="50"
                               max="${item.stockAvail}"
                               value="${item.quantity}"
                               required
                               oninput="priceCalcu()">

                        <br><br>

                        <button type="submit" class="update-btn">
                            Update
                        </button>

                    </form>

                </div>


                <!-- Individual amount -->

                <div class="amount">

                    ₹${item.totalPrice}

                </div>


                <!-- Remove flower -->

                <div>

                    <form action="${pageContext.request.contextPath}/removeFromCart"
                          method="post">

                        <input type="hidden"
                               name="flowerId"
                               value="${item.flowerId}">

                        <button type="submit" class="remove-btn">
                            Remove
                        </button>

                    </form>

                </div>


            </div>

        </c:forEach>


        <!-- Grand total -->

        <div class="cart-total">

            Total Amount:

            <span id="grandTotal">
                ₹${grandTotal}
            </span>

        </div>


        <!-- Cart actions -->

        <div class="cart-actions">

            <a href="${pageContext.request.contextPath}/"
               class="continue-btn">

                Continue Shopping

            </a>


            <a href="${pageContext.request.contextPath}/checkout"
               class="checkout-btn">

                Proceed to Checkout

            </a>

        </div>

    </c:if>

</div>


<!-- Calculate initial amounts when page loads -->

<script>
    priceCalcu();
</script>


</body>
</html>
