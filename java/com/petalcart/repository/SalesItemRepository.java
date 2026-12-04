package com.petalcart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.petalcart.entity.SalesItem;

public interface SalesItemRepository  extends JpaRepository<SalesItem, Long>{

}
