package com.petalcart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.petalcart.entity.Payment;

public interface PaymentRepository  extends JpaRepository<Payment, Long>{

}
