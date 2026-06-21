# BusBookingApp Architecture Documentation

This document captures the implementation-focused architecture for the current BusBookingApp codebase: MVC structure, controller-to-DAO wiring, key runtime flows, and data model relationships.

---

## 1) System Overview (MVC)

```mermaid
flowchart LR
    U[User/Admin Browser] --> V[JSP Views]
    V --> C[Servlet Controllers]
    C --> D[DAO Layer]
    D --> DB[(MySQL: bus_booking_db)]

    subgraph Views
      V1[index.jsp, searchResults.jsp]
      V2[seatSelection.jsp, passengerDetails.jsp, payment.jsp]
      V3[myBookings.jsp, bookingConfirmation.jsp, cancelBooking.jsp]
      V4[admin/*.jsp]
    end

    subgraph Controllers
      C1[HomeServlet]
      C2[UserServlet]
      C3[ScheduleServlet]
      C4[BookingServlet]
      C5[PaymentServlet]
      C6[CancellationServlet]
      C7[CouponServlet]
      C8[ReviewServlet]
      C9[PDFTicketServlet]
      C10[AdminServlet]
      C11[BusServlet]
      C12[RouteServlet]
    end

    subgraph DAOs
      D1[UserDAO]
      D2[AdminDAO]
      D3[RouteDAO]
      D4[BusDAO]
      D5[ScheduleDAO]
      D6[BookingDAO]
      D7[PassengerDAO]
      D8[PaymentDAO]
      D9[CancellationDAO]
      D10[CouponDAO]
      D11[ReviewDAO]
    end
```

### Important Layers
- **View**: JSP pages in `src/main/webapp` and `src/main/webapp/pages`.
- **Controller**: Servlets in `src/main/java/com/busbooking/servlet`.
- **Model/DAO**: POJOs and data access in `src/main/java/com/busbooking/model` and `src/main/java/com/busbooking/dao`.
- **DB connection**: `src/main/java/com/busbooking/util/DBConnection.java`.

---

## 2) Controller to DAO Dependency Map

| Controller | DAO Dependencies | Main Responsibility |
|---|---|---|
| `HomeServlet` | `RouteDAO` | Load source/destination for homepage search |
| `UserServlet` | `UserDAO` | Register/login/profile/password |
| `ScheduleServlet` | `ScheduleDAO`, `BusDAO`, `RouteDAO` | Schedule CRUD + user bus search |
| `BookingServlet` | `BookingDAO`, `PassengerDAO`, `ScheduleDAO` | Seat selection, passenger data, booking create |
| `PaymentServlet` | `PaymentDAO`, `BookingDAO`, `PassengerDAO`, `CouponDAO` | Payment and coupon application |
| `CancellationServlet` | `CancellationDAO`, `BookingDAO`, `PaymentDAO`, `ScheduleDAO`, `PassengerDAO` | Cancel booking, refund, seat restore |
| `CouponServlet` | `CouponDAO` | Coupon validate + admin coupon management |
| `ReviewServlet` | `ReviewDAO` | Review submission and listing |
| `PDFTicketServlet` | `BookingDAO`, `PassengerDAO`, `PaymentDAO` | PDF ticket generation |
| `AdminServlet` | `AdminDAO`, `UserDAO`, `BusDAO`, `RouteDAO`, `ScheduleDAO`, `BookingDAO`, `CancellationDAO` | Admin login/dashboard/management views |
| `BusServlet` | `BusDAO` | Bus CRUD |
| `RouteServlet` | `RouteDAO` | Route CRUD |

---

## 3) Domain/Class Diagram

```mermaid
classDiagram
    class User {
      +int userId
      +String fullName
      +String email
      +String password
      +String phone
    }
    class Admin {
      +int adminId
      +String username
      +String password
    }
    class Bus {
      +int busId
      +String busName
      +String busNumber
      +String busType
      +int totalSeats
      +String amenities
      +double rating
    }
    class Route {
      +int routeId
      +String source
      +String destination
      +double distanceKm
    }
    class Schedule {
      +int scheduleId
      +int busId
      +int routeId
      +Date travelDate
      +Time departureTime
      +Time arrivalTime
      +double fare
      +int availableSeats
    }
    class Booking {
      +int bookingId
      +int userId
      +int scheduleId
      +int totalPassengers
      +double totalAmount
      +String status
    }
    class Passenger {
      +int passengerId
      +int bookingId
      +String name
      +int age
      +String gender
      +String seatNumber
    }
    class Payment {
      +int paymentId
      +int bookingId
      +double amount
      +String paymentMethod
      +String status
    }
    class Cancellation {
      +int cancellationId
      +int bookingId
      +double refundAmount
      +String reason
    }
    class Coupon {
      +int couponId
      +String couponCode
      +int discountPercent
      +double maxDiscount
      +boolean active
    }
    class Review {
      +int reviewId
      +int busId
      +int userId
      +int bookingId
      +int rating
      +String reviewText
    }

    User "1" --> "many" Booking
    Schedule "1" --> "many" Booking
    Booking "1" --> "many" Passenger
    Booking "1" --> "1" Payment
    Booking "1" --> "0..1" Cancellation
    Bus "1" --> "many" Schedule
    Route "1" --> "many" Schedule
    Bus "1" --> "many" Review
    User "1" --> "many" Review
```

---

## 4) ER/Data Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ BOOKINGS : places
    ROUTES ||--o{ SCHEDULES : has
    BUSES ||--o{ SCHEDULES : runs
    SCHEDULES ||--o{ BOOKINGS : booked_for
    BOOKINGS ||--o{ PASSENGERS : contains
    BOOKINGS ||--|| PAYMENTS : paid_by
    BOOKINGS ||--o| CANCELLATIONS : may_have
    BUSES ||--o{ REVIEWS : receives
    USERS ||--o{ REVIEWS : writes

    USERS {
      int user_id PK
      string full_name
      string email
      string password
      string phone
      datetime created_at
    }
    ADMINS {
      int admin_id PK
      string username
      string password
    }
    BUSES {
      int bus_id PK
      string bus_name
      string bus_number
      string bus_type
      int total_seats
      string bus_image
      string amenities
      int has_refresh_stop
      string refresh_stop_location
      string refresh_stop_time
      double rating
      int total_reviews
    }
    ROUTES {
      int route_id PK
      string source
      string destination
      double distance_km
    }
    SCHEDULES {
      int schedule_id PK
      int bus_id FK
      int route_id FK
      date travel_date
      time departure_time
      time arrival_time
      double fare
      int available_seats
    }
    BOOKINGS {
      int booking_id PK
      int user_id FK
      int schedule_id FK
      datetime booking_date
      int total_passengers
      double total_amount
      string status
    }
    PASSENGERS {
      int passenger_id PK
      int booking_id FK
      string name
      int age
      string gender
      string seat_number
    }
    PAYMENTS {
      int payment_id PK
      int booking_id FK
      datetime payment_date
      double amount
      string payment_method
      string status
    }
    CANCELLATIONS {
      int cancellation_id PK
      int booking_id FK
      datetime cancellation_date
      double refund_amount
      string reason
    }
    COUPONS {
      int coupon_id PK
      string coupon_code
      int discount_percent
      double max_discount
      double min_booking_amount
      date valid_from
      date valid_to
      int is_active
      int usage_limit
      int used_count
    }
    REVIEWS {
      int review_id PK
      int bus_id FK
      int user_id FK
      int booking_id FK
      int rating
      string review_text
      datetime review_date
    }
```

---

## 5) Core Sequence Diagrams

### 5.1 Search Buses (One-way / Round-trip)

```mermaid
sequenceDiagram
    participant U as User
    participant H as HomeServlet
    participant RDAO as RouteDAO
    participant S as ScheduleServlet
    participant SDAO as ScheduleDAO
    participant V as JSP(searchResults)

    U->>H: GET /HomeServlet
    H->>RDAO: getAllSources(), getAllDestinations()
    H-->>U: index.jsp

    U->>S: POST /ScheduleServlet?action=search(source,destination,travelDate,tripType,returnDate)
    S->>SDAO: searchSchedules(source,destination,travelDate)
    alt tripType=roundtrip
      S->>SDAO: searchSchedules(destination,source,returnDate)
    end
    S-->>V: forward with scheduleList (+ returnScheduleList)
    V-->>U: show available buses
```

### 5.2 Booking + Payment

```mermaid
sequenceDiagram
    participant U as User
    participant B as BookingServlet
    participant SDAO as ScheduleDAO
    participant PDAO as PassengerDAO
    participant BDAO as BookingDAO
    participant Pay as PaymentServlet
    participant PayDAO as PaymentDAO
    participant CDAO as CouponDAO

    U->>B: GET /BookingServlet?action=selectSeats&scheduleId
    B->>SDAO: getScheduleById()
    B->>PDAO: getBookedSeatsByScheduleId()
    B-->>U: seatSelection.jsp

    U->>B: POST action=passengerDetails(selectedSeats)
    B-->>U: passengerDetails.jsp

    U->>B: POST action=confirmBooking(passenger data)
    B->>BDAO: createBooking()
    B->>PDAO: addPassengers()
    B->>SDAO: updateAvailableSeats()
    B-->>U: redirect /PaymentServlet?action=showPayment

    U->>Pay: POST action=processPayment
    opt coupon applied
      Pay->>CDAO: validateCoupon()/incrementUsage()
    end
    Pay->>PayDAO: addPayment()
    Pay-->>U: bookingConfirmation.jsp
```

### 5.3 Cancellation + Refund

```mermaid
sequenceDiagram
    participant U as User
    participant C as CancellationServlet
    participant BDAO as BookingDAO
    participant PayDAO as PaymentDAO
    participant SDAO as ScheduleDAO
    participant CDAO as CancellationDAO
    participant PDAO as PassengerDAO

    U->>C: GET action=showCancel&bookingId
    C-->>U: cancelBooking.jsp

    U->>C: POST action=cancelBooking(bookingId,reason)
    C->>BDAO: cancelBooking()
    C->>PayDAO: updateRefundStatus()
    C->>SDAO: restoreAvailableSeats()
    C->>CDAO: addCancellation()
    C->>PDAO: getPassengersByBookingId()
    C-->>U: cancellation result page
```

### 5.4 Admin Entity CRUD Pattern

```mermaid
sequenceDiagram
    participant A as Admin
    participant AS as AdminServlet
    participant ES as EntityServlet(Bus/Route/Schedule/Coupon)
    participant DAO as EntityDAO
    participant V as Admin JSP

    A->>AS: POST action=login
    AS-->>A: adminDashboard.jsp

    A->>ES: GET action=list/showAdd/showEdit
    ES->>DAO: fetch entity data
    ES-->>V: forward admin page

    A->>ES: POST action=add/update/toggle
    ES->>DAO: INSERT/UPDATE
    ES-->>V: refreshed list with status message
```

---

## 6) Table-to-Class and DAO Ownership

| Table | Model Class | Main DAO(s) |
|---|---|---|
| `users` | `User` | `UserDAO` |
| `admins` | `Admin` | `AdminDAO` |
| `buses` | `Bus` | `BusDAO`, `ReviewDAO` (rating updates), `ScheduleDAO` (join reads) |
| `routes` | `Route` | `RouteDAO`, `ScheduleDAO` (join reads) |
| `schedules` | `Schedule` | `ScheduleDAO` |
| `bookings` | `Booking` | `BookingDAO` |
| `passengers` | `Passenger` | `PassengerDAO` |
| `payments` | `Payment` | `PaymentDAO` |
| `cancellations` | `Cancellation` | `CancellationDAO` |
| `coupons` | `Coupon` | `CouponDAO` |
| `reviews` | `Review` | `ReviewDAO` |

---

## 7) Key Architectural Notes for Team

- **Pattern**: Classic servlet-based MVC with DAO persistence and JSP rendering.
- **Cross-module coupling**: Booking/Payment/Cancellation are tightly coupled via `booking_id` and seat inventory updates.
- **State handoff**: Booking to payment uses session values (`pendingBookingId`, `pendingTotalAmount`).
- **Coupon model**: Coupon usage is maintained by counter (`used_count`) rather than booking-level foreign key.
- **Admin module**: Uses separate entity servlets for CRUD; `AdminServlet` orchestrates dashboard and aggregate views.

---

## 8) Suggested Evolution (Targeted)

- Add a dedicated **service layer** between servlets and DAOs for transaction orchestration.
- Enforce DB-level constraints for key invariants (unique booking seats per schedule, payment-per-booking cardinality if desired).
- Centralize auth/role checks through servlet filters.
- Move repeated validation rules (seat limit, date checks, coupon checks) into reusable validators/services.

