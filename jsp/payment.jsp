
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>PetalCart - Payment</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #fff7f8;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
        }

        .payment-container {
            width: 100%;
            max-width: 500px;
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
        }

        .heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .heading h2 {
            color: #b84d70;
            font-size: 28px;
            margin-bottom: 8px;
        }

        .heading p {
            color: #888;
            font-size: 14px;
        }

        .amount-box {
            background: #fff0f3;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 30px;
        }

        .amount-box p {
            color: #777;
            font-size: 15px;
            margin-bottom: 8px;
        }

        .amount-box h3 {
            color: #b84d70;
            font-size: 30px;
        }

        .section-title {
            font-size: 17px;
            color: #444;
            margin-bottom: 15px;
        }

        .payment-option {
            display: flex;
            align-items: center;
            padding: 16px;
            border: 1px solid #eee;
            border-radius: 10px;
            margin-bottom: 13px;
            cursor: pointer;
            transition: 0.3s;
            color: #444;
        }

        .payment-option:hover {
            border-color: #d97998;
            background: #fff8fa;
        }

        .payment-option input {
            margin-right: 14px;
            accent-color: #c45b7b;
            width: 17px;
            height: 17px;
            cursor: pointer;
        }

        .payment-option span {
            font-size: 15px;
            font-weight: 500;
        }

        .pay-btn {
            width: 100%;
            padding: 15px;
            margin-top: 18px;
            background: #c45b7b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .pay-btn:hover {
            background: #a94363;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #b84d70;
            text-decoration: none;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        @media (max-width: 500px) {
            .payment-container {
                padding: 25px 20px;
            }
        }
    </style>
</head>

<body>

    <div class="payment-container">

        <div class="heading">
            <h2>Payment</h2>
            <p>Choose your preferred payment method</p>
        </div>

        <div class="amount-box">
            <p>Total Amount to Pay</p>
            <h3>₹${grandTotal}</h3>
        </div>

        <form action="${pageContext.request.contextPath}/confirmPayment"
              method="post">

            <h3 class="section-title">Select Payment Method</h3>

            <label class="payment-option">
                <input type="radio" name="paymentMode"
                       value="UPI" required>
                <span>UPI Payment</span>
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMode"
                       value="Card">
                <span>Debit / Credit Card</span>
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMode"
                       value="Cash on Delivery">
                <span>Cash on Delivery</span>
            </label>

            <button type="submit" class="pay-btn">
                Pay / Confirm Order
            </button>

        </form>

        <a href="${pageContext.request.contextPath}/checkout"
           class="back-link">
            ← Back to Checkout
        </a>

    </div>

</body>
</html>
