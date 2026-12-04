
package com.petalcart.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.petalcart.entity.Flower;
import com.petalcart.entity.FlowerPriceHistory;
import com.petalcart.entity.StockDetails;
import com.petalcart.entity.FlowerStockHistory;

import com.petalcart.repository.FlowerRepository;
import com.petalcart.repository.FlowerPriceHistoryRepository;
import com.petalcart.repository.StockDetailsRepository;
import com.petalcart.repository.FlowerStockHistoryRepository;

@Service
public class AdminFlowerServiceImpl implements AdminFlowerService{

    @Autowired
    private FlowerRepository flowerRepository;

    @Autowired
    private FlowerPriceHistoryRepository priceRepository;

    @Autowired
    private StockDetailsRepository stockRepository;

    @Autowired
    private FlowerStockHistoryRepository stockHistoryRepository;


    // Add a new flower with initial price and stock
    @Transactional
    public void addFlower(String flowerName,double price,Long initialStock) {
                          
        // Save flower
        Flower flower = new Flower();
        flower.setFlowerName(flowerName);

        flower = flowerRepository.save(flower);

        // Save initial price
        FlowerPriceHistory priceHistory =
                new FlowerPriceHistory();

        priceHistory.setFlowerId(flower.getFlowerId());
        priceHistory.setPriceKg(price);
        priceHistory.setPriceDate(new java.sql.Date(System.currentTimeMillis()));

        priceRepository.save(priceHistory);

        // Save current stock
        StockDetails stock = new StockDetails();

        stock.setFlowerId(flower.getFlowerId());
        stock.setStockAvail(initialStock);

        stockRepository.save(stock);

        // Save initial stock addition in history
        FlowerStockHistory stockHistory =
                new FlowerStockHistory();

        stockHistory.setFlowerId(flower.getFlowerId());
        stockHistory.setStockPerDate(initialStock);
        stockHistory.setStockDate(new java.sql.Date(System.currentTimeMillis()));

        stockHistoryRepository.save(stockHistory);
    }


    // Update flower price
    @Transactional
    public void updatePrice(Long flowerId, double newPrice) {

        FlowerPriceHistory priceHistory =
                new FlowerPriceHistory();

        priceHistory.setFlowerId(flowerId);
        priceHistory.setPriceKg(newPrice);
        priceHistory.setPriceDate(new java.sql.Date(System.currentTimeMillis()));

        priceRepository.save(priceHistory);
    }


    // Add more stock
    @Transactional
    public void addStock(Long flowerId, Long quantity) {

        StockDetails stock =
                stockRepository.findByFlowerId(flowerId);

        if (stock == null) {
            throw new IllegalArgumentException(
                    "Stock details not found for this flower.");
        }

        // Increase current available stock
        stock.setStockAvail(
                stock.getStockAvail() + quantity);

        stockRepository.save(stock);

        // Record only the newly added quantity
        FlowerStockHistory history =
                new FlowerStockHistory();

        history.setFlowerId(flowerId);
        history.setStockPerDate(quantity);
        history.setStockDate(new java.sql.Date(System.currentTimeMillis()));

        stockHistoryRepository.save(history);
    }


    // Get all flowers
    public List<Flower> getAllFlowers() {

        return flowerRepository.findAll();
    }
}
