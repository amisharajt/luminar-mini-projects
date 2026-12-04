package com.petalcart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.petalcart.entity.Customer;

public interface CustomerRepository extends JpaRepository<Customer, Long>{

}
