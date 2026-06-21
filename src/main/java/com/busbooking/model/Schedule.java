package com.busbooking.model;

import java.sql.Date;
import java.sql.Time;

public class Schedule {

    private int scheduleId;
    private int busId;
    private int routeId;
    private Date travelDate;
    private Time departureTime;
    private Time arrivalTime;
    private double fare;
    private int availableSeats;

    // We also keep these for easy display on JSP pages
    private String busName;
    private String busNumber;
    private String busType;
    private String source;
    private String destination;
    
 // Add these fields to Schedule.java
    private String busImage;
    private String amenities;
    private boolean hasRefreshStop;
    private String refreshStopLocation;
    private String refreshStopTime;
    private double rating;
    private int totalReviews;

    // Add getters and setters:
    public String getBusImage() { return busImage; }
    public void setBusImage(String busImage) { this.busImage = busImage; }

    public String getAmenities() { return amenities; }
    public void setAmenities(String amenities) { this.amenities = amenities; }

    public boolean isHasRefreshStop() { return hasRefreshStop; }
    public void setHasRefreshStop(boolean hasRefreshStop) {
        this.hasRefreshStop = hasRefreshStop; }

    public String getRefreshStopLocation() { return refreshStopLocation; }
    public void setRefreshStopLocation(String l) { this.refreshStopLocation = l; }

    public String getRefreshStopTime() { return refreshStopTime; }
    public void setRefreshStopTime(String t) { this.refreshStopTime = t; }

    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }

    public int getTotalReviews() { return totalReviews; }
    public void setTotalReviews(int totalReviews) { this.totalReviews = totalReviews; }

    // Default constructor
    public Schedule() {}

    // Parameterized constructor
    public Schedule(int scheduleId, int busId, int routeId, Date travelDate,
                    Time departureTime, Time arrivalTime, double fare, int availableSeats) {
        this.scheduleId = scheduleId;
        this.busId = busId;
        this.routeId = routeId;
        this.travelDate = travelDate;
        this.departureTime = departureTime;
        this.arrivalTime = arrivalTime;
        this.fare = fare;
        this.availableSeats = availableSeats;
    }

    // Getters and Setters
    public int getScheduleId() { return scheduleId; }
    public void setScheduleId(int scheduleId) { this.scheduleId = scheduleId; }

    public int getBusId() { return busId; }
    public void setBusId(int busId) { this.busId = busId; }

    public int getRouteId() { return routeId; }
    public void setRouteId(int routeId) { this.routeId = routeId; }

    public Date getTravelDate() { return travelDate; }
    public void setTravelDate(Date travelDate) { this.travelDate = travelDate; }

    public Time getDepartureTime() { return departureTime; }
    public void setDepartureTime(Time departureTime) { this.departureTime = departureTime; }

    public Time getArrivalTime() { return arrivalTime; }
    public void setArrivalTime(Time arrivalTime) { this.arrivalTime = arrivalTime; }

    public double getFare() { return fare; }
    public void setFare(double fare) { this.fare = fare; }

    public int getAvailableSeats() { return availableSeats; }
    public void setAvailableSeats(int availableSeats) { this.availableSeats = availableSeats; }

    public String getBusName() { return busName; }
    public void setBusName(String busName) { this.busName = busName; }

    public String getBusNumber() { return busNumber; }
    public void setBusNumber(String busNumber) { this.busNumber = busNumber; }

    public String getBusType() { return busType; }
    public void setBusType(String busType) { this.busType = busType; }

    public String getSource() { return source; }
    public void setSource(String source) { this.source = source; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    @Override
    public String toString() {
        return "Schedule [scheduleId=" + scheduleId + ", busId=" + busId +
               ", routeId=" + routeId + ", travelDate=" + travelDate +
               ", departureTime=" + departureTime + ", fare=" + fare +
               ", availableSeats=" + availableSeats + "]";
    }
}