package com.example.ecomm.repository;

import com.example.ecomm.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {

    // 🔥 BEST SELLERS: featured products ordered by popularity
    List<Product> findByFeaturedTrueOrderBySoldCountDesc();

    // (optional) fallback if you ever need newest featured
    List<Product> findByFeaturedTrueOrderByIdDesc();
}
