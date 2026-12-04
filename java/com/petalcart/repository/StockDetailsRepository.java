package com.petalcart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.petalcart.entity.StockDetails;

public interface StockDetailsRepository  extends JpaRepository<StockDetails, Long>{

	StockDetails findByFlowerId(Long flowerId);

}
