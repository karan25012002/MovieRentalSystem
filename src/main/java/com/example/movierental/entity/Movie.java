package com.example.movierental.entity;

/**
 * Movie entity class that represents a movie record.
 */
public class Movie {
    private int id;
    private String title;
    private double rentalPrice;
    private String director;
    private String nationality;

    // --- Constructors ---
    public Movie() {
    }

    public Movie(int id, String title, double rentalPrice, String director, String nationality) {
        this.id = id;
        this.title = title;
        this.rentalPrice = rentalPrice;
        this.director = director;
        this.nationality = nationality;
    }

    public Movie(String title, double rentalPrice, String director, String nationality) {
        this.title = title;
        this.rentalPrice = rentalPrice;
        this.director = director;
        this.nationality = nationality;
    }

    // --- Getters & Setters ---
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public double getRentalPrice() {
        return rentalPrice;
    }

    public void setRentalPrice(double rentalPrice) {
        this.rentalPrice = rentalPrice;
    }

    public String getDirector() {
        return director;
    }

    public void setDirector(String director) {
        this.director = director;
    }

    public String getNationality() {
        return nationality;
    }

    public void setNationality(String nationality) {
        this.nationality = nationality;
    }

    // --- toString() ---
    @Override
    public String toString() {
        return "Movie{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", rentalPrice=" + rentalPrice +
                ", director='" + director + '\'' +
                ", nationality='" + nationality + '\'' +
                '}';
    }
}
