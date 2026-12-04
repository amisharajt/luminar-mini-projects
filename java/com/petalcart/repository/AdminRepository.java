package com.petalcart.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.petalcart.entity.Admin;

public interface AdminRepository extends JpaRepository<Admin, Long>{
	Admin findByAdminNameAndPassword(String adminName, String password);
}
