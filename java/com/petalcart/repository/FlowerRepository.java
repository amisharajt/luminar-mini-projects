package com.petalcart.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.petalcart.dto.CartItemsDTO;
import com.petalcart.dto.FlowerDetailsDTO;
import com.petalcart.entity.Flower;

public interface FlowerRepository extends JpaRepository<Flower, Long>{
	
	@Query("""
			select new com.petalcart.dto.FlowerDetailsDTO(
			f.flowerId,f.flowerName,
			(select ph.pricePerG from FlowerPriceHistory ph where ph.flowerId=f.flowerId
			and ph.priceDate = (select MAX(ph2.priceDate) from FlowerPriceHistory ph2 where ph2.flowerId=f.flowerId)),
			(select sh.stockAvail from StockDetails sh where sh.flowerId=f.flowerId) 
			)
			from Flower f
			""")
	List<FlowerDetailsDTO> getAllFlowerDetails();

	@Query("""
			select new com.petalcart.dto.CartItemsDTO(
			f.flowerId,f.flowerName,
			(select ph.pricePerG from FlowerPriceHistory ph where ph.flowerId=f.flowerId
			and ph.priceDate = ( select MAX(ph2.priceDate) from FlowerPriceHistory ph2 where ph2.flowerId=f.flowerId )),
			(select sd.stockAvail from StockDetails sd where sd.flowerId=f.flowerId)
			) from Flower f where f.flowerId=?1
			""")
	List<CartItemsDTO> getAllFlowerDetailsById(Long id);
}
