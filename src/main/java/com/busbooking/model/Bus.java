package com.busbooking.model;

public class Bus {

    private int busId;
    private String busName;
    private String busNumber;
    private String busType;
    private int totalSeats;
    private String busImage;
    private String amenities;
    private boolean hasRefreshStop;
    private String refreshStopLocation;
    private String refreshStopTime;
    private double rating;
    private int totalReviews;

    public Bus() {}

    public Bus(int busId, String busName, String busNumber,
               String busType, int totalSeats) {
        this.busId = busId;
        this.busName = busName;
        this.busNumber = busNumber;
        this.busType = busType;
        this.totalSeats = totalSeats;
    }

    public int getBusId() { return busId; }
    public void setBusId(int busId) { this.busId = busId; }

    public String getBusName() { return busName; }
    public void setBusName(String busName) { this.busName = busName; }

    public String getBusNumber() { return busNumber; }
    public void setBusNumber(String busNumber) { this.busNumber = busNumber; }

    public String getBusType() { return busType; }
    public void setBusType(String busType) { this.busType = busType; }

    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }

    public String getBusImage() { return busImage; }
    public void setBusImage(String busImage) { this.busImage = busImage; }

    public String getAmenities() { return amenities; }
    public void setAmenities(String amenities) { this.amenities = amenities; }

    public boolean isHasRefreshStop() { return hasRefreshStop; }
    public void setHasRefreshStop(boolean hasRefreshStop) {
        this.hasRefreshStop = hasRefreshStop; }

    public String getRefreshStopLocation() { return refreshStopLocation; }
    public void setRefreshStopLocation(String refreshStopLocation) {
        this.refreshStopLocation = refreshStopLocation; }

    public String getRefreshStopTime() { return refreshStopTime; }
    public void setRefreshStopTime(String refreshStopTime) {
        this.refreshStopTime = refreshStopTime; }

    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }

    public int getTotalReviews() { return totalReviews; }
    public void setTotalReviews(int totalReviews) { this.totalReviews = totalReviews; }
}