package com.example.ecomm.dto;

public class ProductDTO {

    private Long id;
    private String name;
    private String description;
    private String category;
    private Double price;
    private String imageUrl;
    private boolean onSale;
    private Double discountPrice;
    private String details;

    public ProductDTO(Long id, String name, String description,
                      String category, Double price, String imageUrl,
                      boolean onSale, Double discountPrice, String details) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.category = category;
        this.price = price;
        this.imageUrl = imageUrl;
        this.onSale = onSale;
        this.discountPrice = discountPrice;
        this.details = details;
    }

    // getters only (enough for frontend) need to use the getter and setter method s
    public Long getId() { return id; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getCategory() { return category; }
    public Double getPrice() { return price; }
    public String getImageUrl() { return imageUrl; }
    public boolean isOnSale() { return onSale; }
    public Double getDiscountPrice() { return discountPrice; }
    public String getDetails() { return details; }
}
