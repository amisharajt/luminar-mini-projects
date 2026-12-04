package com.petalcart.service;

import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.petalcart.dto.CartItemsDTO;
import com.petalcart.entity.Customer;
import com.petalcart.entity.Payment;
import com.petalcart.entity.SalesHead;
import com.petalcart.entity.SalesItem;
import com.petalcart.repository.CustomerRepository;
import com.petalcart.repository.PaymentRepository;
import com.petalcart.repository.SalesHeadRepository;
import com.petalcart.repository.SalesItemRepository;

@Service
public class CheckoutServiceImpl implements CheckoutService{

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private SalesHeadRepository salesHeadRepository;

    @Autowired
    private SalesItemRepository salesItemRepository;

    @Autowired
    private PaymentRepository paymentRepository;
    
    @Transactional
    public Long placeOrder(String name, String phone,
                           String address, String paymentMode,
                           List<CartItemsDTO> cartItems) {

        // 1. Save customer
        Customer customer = new Customer();
        customer.setCustName(name);
        customer.setCustPhone(phone);
        customer.setCustAddr(address);

        customer = customerRepository.save(customer);

        // 2. Calculate grand total
        double grandTotal = 0;

        for (CartItemsDTO item : cartItems) {
            item.calculateTotal();
            grandTotal += item.getTotalPrice();
        }

        // 3. Save sales head
        SalesHead salesHead = new SalesHead();
        salesHead.setCustId(customer.getCustId());
        salesHead.setSalesDate(new java.sql.Date(System.currentTimeMillis()));
        salesHead.setSalesTotal(grandTotal);

        salesHead = salesHeadRepository.save(salesHead);

        salesHead.setBillNo(salesHead.getSalesId().intValue());
        salesHeadRepository.save(salesHead);

        // 4. Save sales items
        for (CartItemsDTO cartItem : cartItems) {

            SalesItem salesItem = new SalesItem();

            salesItem.setSalesId(salesHead.getSalesId());
            salesItem.setFlowerId(cartItem.getFlowerId());
            salesItem.setQty(cartItem.getQuantity());
            salesItem.setRate(cartItem.getPricePerG());

            salesItemRepository.save(salesItem);
        }

        // 5. Save payment details
        Payment payment = new Payment();

        payment.setSalesId(salesHead.getSalesId());
        payment.setPayMode(paymentMode);
        payment.setPayDate(new java.sql.Date(System.currentTimeMillis()));

        paymentRepository.save(payment);

        return salesHead.getSalesId();
    }
}