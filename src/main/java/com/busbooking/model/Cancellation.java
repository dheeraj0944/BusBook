package com.busbooking.model;

import java.sql.Timestamp;

public class Cancellation {

    private int cancellationId;
    private int bookingId;
    private Timestamp cancellationDate;
    private double refundAmount;
    private String reason;

    // Default constructor
    public Cancellation() {}

    // Parameterized constructor
    public Cancellation(int cancellationId, int bookingId, Timestamp cancellationDate,
                        double refundAmount, String reason) {
        this.cancellationId = cancellationId;
        this.bookingId = bookingId;
        this.cancellationDate = cancellationDate;
        this.refundAmount = refundAmount;
        this.reason = reason;
    }

    // Getters and Setters
    public int getCancellationId() { return cancellationId; }
    public void setCancellationId(int cancellationId) { this.cancellationId = cancellationId; }

    public int getBookingId() { return bookingId; }
    public void setBookingId(int bookingId) { this.bookingId = bookingId; }

    public Timestamp getCancellationDate() { return cancellationDate; }
    public void setCancellationDate(Timestamp cancellationDate) { this.cancellationDate = cancellationDate; }

    public double getRefundAmount() { return refundAmount; }
    public void setRefundAmount(double refundAmount) { this.refundAmount = refundAmount; }

    public String getReason() { return reason; }
    public void setReason(String reason) { this.reason = reason; }

    @Override
    public String toString() {
        return "Cancellation [cancellationId=" + cancellationId + ", bookingId=" + bookingId +
               ", cancellationDate=" + cancellationDate + ", refundAmount=" + refundAmount +
               ", reason=" + reason + "]";
    }
}