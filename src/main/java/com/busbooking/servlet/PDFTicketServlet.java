package com.busbooking.servlet;

import com.busbooking.dao.BookingDAO;
import com.busbooking.dao.PassengerDAO;
import com.busbooking.dao.PaymentDAO;
import com.busbooking.model.Booking;
import com.busbooking.model.Passenger;
import com.busbooking.model.Payment;
import com.busbooking.model.User;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;
import com.itextpdf.text.pdf.draw.LineSeparator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/PDFTicketServlet")
public class PDFTicketServlet extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();
    private PassengerDAO passengerDAO = new PassengerDAO();
    private PaymentDAO paymentDAO = new PaymentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        User loggedInUser = (User) session.getAttribute("loggedInUser");
        String bookingIdParam = request.getParameter("bookingId");
        int bookingId;
        try {
            bookingId = Integer.parseInt(bookingIdParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        Booking booking = bookingDAO.getBookingById(bookingId);
        if (booking == null || booking.getUserId() != loggedInUser.getUserId()) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        List<Passenger> passengers = passengerDAO.getPassengersByBookingId(bookingId);
        Payment payment = paymentDAO.getPaymentByBookingId(bookingId);

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
            "attachment; filename=BusBook_Ticket_" + bookingId + ".pdf");

        try {
            Document document = new Document(PageSize.A4);
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // Colors
            BaseColor primaryColor = new BaseColor(26, 115, 232);
            BaseColor darkColor = new BaseColor(26, 26, 46);
            BaseColor lightGray = new BaseColor(240, 242, 245);
            BaseColor greenColor = new BaseColor(46, 125, 50);
            BaseColor whiteColor = BaseColor.WHITE;

            // Fonts
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 28, Font.BOLD, whiteColor);
            Font subtitleFont = new Font(Font.FontFamily.HELVETICA, 12, Font.NORMAL, whiteColor);
            Font headerFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, primaryColor);
            Font labelFont = new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD,
                new BaseColor(85, 85, 85));
            Font valueFont = new Font(Font.FontFamily.HELVETICA, 11, Font.NORMAL,
                new BaseColor(26, 26, 26));
            Font smallFont = new Font(Font.FontFamily.HELVETICA, 9, Font.NORMAL,
                new BaseColor(120, 120, 120));
            Font successFont = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, greenColor);
            Font tableHeaderFont = new Font(Font.FontFamily.HELVETICA, 10, Font.BOLD, whiteColor);
            Font tableValueFont = new Font(Font.FontFamily.HELVETICA, 10, Font.NORMAL,
                new BaseColor(51, 51, 51));

            // ── Header Banner ──
            PdfPTable headerTable = new PdfPTable(1);
            headerTable.setWidthPercentage(100);
            PdfPCell headerCell = new PdfPCell();
            headerCell.setBackgroundColor(primaryColor);
            headerCell.setPadding(20);
            headerCell.setBorder(Rectangle.NO_BORDER);

            Paragraph titlePara = new Paragraph("BusBook", titleFont);
            titlePara.setAlignment(Element.ALIGN_CENTER);
            headerCell.addElement(titlePara);

            Paragraph subPara = new Paragraph("Your Official Bus Ticket", subtitleFont);
            subPara.setAlignment(Element.ALIGN_CENTER);
            headerCell.addElement(subPara);

            headerTable.addCell(headerCell);
            document.add(headerTable);
            document.add(Chunk.NEWLINE);

            // ── Booking ID and Status ──
            PdfPTable statusTable = new PdfPTable(2);
            statusTable.setWidthPercentage(100);
            statusTable.setSpacingBefore(5);

            PdfPCell bookingCell = new PdfPCell(
                new Phrase("Booking ID: #" + booking.getBookingId(), headerFont));
            bookingCell.setBorder(Rectangle.NO_BORDER);
            bookingCell.setPadding(8);

            PdfPCell statusCell = new PdfPCell(
                new Phrase("Status: " + booking.getStatus(), successFont));
            statusCell.setBorder(Rectangle.NO_BORDER);
            statusCell.setPadding(8);
            statusCell.setHorizontalAlignment(Element.ALIGN_RIGHT);

            statusTable.addCell(bookingCell);
            statusTable.addCell(statusCell);
            document.add(statusTable);

            // ── Divider ──
            LineSeparator line = new LineSeparator();
            line.setLineColor(primaryColor);
            document.add(new Chunk(line));
            document.add(Chunk.NEWLINE);

            // ── Journey Details ──
            Paragraph journeyTitle = new Paragraph("Journey Details", headerFont);
            document.add(journeyTitle);
            document.add(Chunk.NEWLINE);

            PdfPTable journeyTable = new PdfPTable(4);
            journeyTable.setWidthPercentage(100);
            journeyTable.setSpacingBefore(5);

            addTableRow(journeyTable, "From", booking.getSource(),
                "To", booking.getDestination(),
                labelFont, valueFont, lightGray);
            addTableRow(journeyTable, "Travel Date", booking.getTravelDate(),
                "Departure", booking.getDepartureTime(),
                labelFont, valueFont, whiteColor);
            addTableRow(journeyTable, "Bus Name", booking.getBusName(),
                "Bus Number", booking.getBusNumber(),
                labelFont, valueFont, lightGray);
            addTableRow(journeyTable, "Bus Type", booking.getBusType(),
                "Total Passengers", String.valueOf(booking.getTotalPassengers()),
                labelFont, valueFont, whiteColor);

            document.add(journeyTable);
            document.add(Chunk.NEWLINE);

            // ── Passenger Details ──
            Paragraph passTitle = new Paragraph("Passenger Details", headerFont);
            document.add(passTitle);
            document.add(Chunk.NEWLINE);

            PdfPTable passTable = new PdfPTable(5);
            passTable.setWidthPercentage(100);
            passTable.setSpacingBefore(5);
            passTable.setWidths(new float[]{0.5f, 2f, 0.7f, 1f, 1f});

            // Table headers
            String[] headers = {"#", "Name", "Age", "Gender", "Seat No."};
            for (String h : headers) {
                PdfPCell cell = new PdfPCell(new Phrase(h, tableHeaderFont));
                cell.setBackgroundColor(primaryColor);
                cell.setPadding(8);
                cell.setBorder(Rectangle.NO_BORDER);
                passTable.addCell(cell);
            }

            int i = 1;
            for (Passenger p : passengers) {
                BaseColor rowColor = (i % 2 == 0) ? lightGray : whiteColor;
                addPassengerRow(passTable, String.valueOf(i), p.getName(),
                    String.valueOf(p.getAge()), p.getGender(),
                    p.getSeatNumber(), tableValueFont, rowColor);
                i++;
            }
            document.add(passTable);
            document.add(Chunk.NEWLINE);

            // ── Payment Details ──
            Paragraph payTitle = new Paragraph("Payment Details", headerFont);
            document.add(payTitle);
            document.add(Chunk.NEWLINE);

            PdfPTable payTable = new PdfPTable(4);
            payTable.setWidthPercentage(100);

            if (payment != null) {
                addTableRow(payTable, "Payment Method", payment.getPaymentMethod(),
                    "Payment Status", payment.getStatus(),
                    labelFont, valueFont, lightGray);
                addTableRow(payTable, "Amount Paid",
                    "Rs. " + String.format("%.2f", payment.getAmount()),
                    "Payment Date", payment.getPaymentDate().toString(),
                    labelFont, valueFont, whiteColor);
            }
            document.add(payTable);
            document.add(Chunk.NEWLINE);

            // ── Footer ──
            document.add(new Chunk(line));
            document.add(Chunk.NEWLINE);

            Paragraph footer = new Paragraph(
                "Thank you for choosing BusBook! Have a safe journey.\n" +
                "For support: support@busbook.com | www.busbook.com",
                smallFont);
            footer.setAlignment(Element.ALIGN_CENTER);
            document.add(footer);

            document.close();

        } catch (DocumentException | RuntimeException e) {
            e.printStackTrace();
            if (!response.isCommitted()) {
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
            }
        }
    }

    private void addTableRow(PdfPTable table,
            String label1, String value1,
            String label2, String value2,
            Font labelFont, Font valueFont, BaseColor bgColor) {

        PdfPCell c1 = new PdfPCell(new Phrase(label1, labelFont));
        c1.setBackgroundColor(bgColor);
        c1.setPadding(8);
        c1.setBorder(Rectangle.BOX);
        c1.setBorderColor(new BaseColor(224, 224, 224));

        PdfPCell c2 = new PdfPCell(new Phrase(value1 != null ? value1 : "", valueFont));
        c2.setBackgroundColor(bgColor);
        c2.setPadding(8);
        c2.setBorder(Rectangle.BOX);
        c2.setBorderColor(new BaseColor(224, 224, 224));

        PdfPCell c3 = new PdfPCell(new Phrase(label2, labelFont));
        c3.setBackgroundColor(bgColor);
        c3.setPadding(8);
        c3.setBorder(Rectangle.BOX);
        c3.setBorderColor(new BaseColor(224, 224, 224));

        PdfPCell c4 = new PdfPCell(new Phrase(value2 != null ? value2 : "", valueFont));
        c4.setBackgroundColor(bgColor);
        c4.setPadding(8);
        c4.setBorder(Rectangle.BOX);
        c4.setBorderColor(new BaseColor(224, 224, 224));

        table.addCell(c1);
        table.addCell(c2);
        table.addCell(c3);
        table.addCell(c4);
    }

    private void addPassengerRow(PdfPTable table,
            String num, String name, String age,
            String gender, String seat,
            Font font, BaseColor bgColor) {

        String[] values = {num, name, age, gender, seat};
        for (String v : values) {
            PdfPCell cell = new PdfPCell(new Phrase(v, font));
            cell.setBackgroundColor(bgColor);
            cell.setPadding(8);
            cell.setBorder(Rectangle.BOX);
            cell.setBorderColor(new BaseColor(224, 224, 224));
            table.addCell(cell);
        }
    }
}