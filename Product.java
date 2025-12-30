package com.example.ecomm.model;

import jakarta.persistence.*;

@Entity
@Table(name = "products")
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String description;
    private String category;
    private Double price;

    @Column(name = "image_url")
    private String imageUrl;

    @Column(name = "on_sale")
    private boolean onSale;

    @Column(name = "discount_price")
    private Double discountPrice;

    private boolean featured;

    // 🔥 NEW: popularity / best seller support
    @Column(name = "sold_count")
    private int soldCount;

    @Column(columnDefinition = "TEXT")
    private String details;

    // ===== constructors =====
    public Product() {}

    // ===== getters =====
    public Long getId() { return id; }

    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getCategory() { return category; }
    public Double getPrice() { return price; }
    public String getImageUrl() { return imageUrl; }
    public boolean isOnSale() { return onSale; }
    public Double getDiscountPrice() { return discountPrice; }
    public boolean isFeatured() { return featured; }
    public int getSoldCount() { return soldCount; }
    public String getDetails() { return details; }
}
