package com.example.ecomm.controller;

import com.example.ecomm.dto.ProductDTO;
import com.example.ecomm.model.Product;
import com.example.ecomm.repository.ProductRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/products")
@CrossOrigin(origins = "*")
public class ProductController {

    private final ProductRepository repository;

    public ProductController(ProductRepository repository) {
        this.repository = repository;
    }

    // ===== BEST SELLERS (OPTION B) =====
    @GetMapping("/top")
    public List<ProductDTO> getTopFeatured() {
        return repository.findByFeaturedTrueOrderBySoldCountDesc()
                .stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    // ===== ALL PRODUCTS =====
    @GetMapping
    public List<ProductDTO> getAll() {
        return repository.findAll()
                .stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    // ===== ONE PRODUCT =====
    @GetMapping("/{id}")
    public ProductDTO getOne(@PathVariable Long id) {
        Product p = repository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found"));
        return toDTO(p);
    }

    private ProductDTO toDTO(Product p) {
        return new ProductDTO(
                p.getId(),
                p.getName(),
                p.getDescription(),
                p.getCategory(),
                p.getPrice(),
                p.getImageUrl(),
                p.isOnSale(),
                p.getDiscountPrice(),
                p.getDetails()
        );
    }
}
