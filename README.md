# BusBook
# 🚌 Bus Booking Application

A full-stack Java web application developed to automate and simplify the bus reservation process. This application enables users to search for buses, select seats, make bookings, complete payments, and manage their reservations through an intuitive web interface.

## 🚀 Features

### User Features

* User Registration and Login
* Secure Authentication and Session Management
* Search Buses by Source, Destination, and Travel Date
* View Available Bus Schedules
* Seat Selection with Booking Restrictions
* Passenger Details Management
* Booking Confirmation
* Booking History
* Ticket Cancellation
* PDF Ticket Generation
* Apply Discount Coupons

### Admin Features

* Manage Buses
* Manage Routes
* Manage Schedules
* Manage Coupons
* Manage Users
* View and Manage Bookings

---

## 🛠️ Tech Stack

### Frontend

* HTML5
* CSS3
* JSP

### Backend

* Java
* Servlets
* JDBC

### Database

* MySQL

### Server

* Apache Tomcat

### Design Patterns & Concepts

* MVC Architecture
* DAO Design Pattern
* Session Management
* JDBC Connectivity
* Relational Database Design

---

## 📂 Project Structure

```text
src/main/java
├── model          # POJO Classes
├── DAO            # DAO Interfaces
├── DAOImpl        # DAO Implementations
├── servlet        # Controller Layer
└── utility        # Database Utility Classes

src/main/webapp
├── JSP Pages
├── CSS
├── JavaScript
└── Images
```

---

## 🏗️ Architecture

The application follows the MVC (Model-View-Controller) architecture.

```text
Browser
   ↓
JSP (View Layer)
   ↓
Servlets (Controller Layer)
   ↓
DAO Layer
   ↓
JDBC
   ↓
MySQL Database
```

---

## 🗄️ Database Tables

* User
* Bus
* Route
* Schedule
* Booking
* Passenger
* Payment
* Coupon

---

## ⚙️ Setup Instructions

### Prerequisites

* Java JDK 8 or above
* Apache Tomcat 9+
* MySQL Server
* Eclipse IDE (Enterprise Edition)

### Installation Steps

1. Clone the repository

```bash
git clone https://github.com/dheeraj0944/BusBook.git
```

2. Import the project into Eclipse.

3. Create the required MySQL database.

4. Update database credentials in the `DBConnection.java` file.

5. Configure Apache Tomcat Server.

6. Run the application on Tomcat.

---

## 🎯 Key Learnings

* Implemented MVC Architecture in a real-world project.
* Applied DAO Design Pattern for better code maintainability.
* Gained hands-on experience with JDBC and MySQL.
* Implemented Authentication and Session Management.
* Developed a complete end-to-end booking workflow.

---

