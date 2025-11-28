# ShowTime: Movie Ticket Booking Web Application | [Live Demo](https://showtime.up.railway.app/)

ShowTime is a comprehensive, full-stack web application for booking movie tickets, built from the ground up using the Spring MVC framework. It features a complete admin panel for managing content and a user-facing side for browsing movies and booking seats, including a secure payment flow with Razorpay.

## 🌐 Live Demo

* **Live Site:** **[https://showtime.up.railway.app](https://showtime.up.railway.app/)**
* **Admin Panel:** To test the admin features, you can register a new admin account here: **[Admin Registration](https://showtime.up.railway.app/admin/register)**

---
## Features

The application is divided into two main parts: a powerful Admin Panel and a user-friendly Customer-Facing Website.

### 👤 Admin Panel
* **Secure Authentication:** Separate and secure login/registration for admin users.
* **Dynamic Dashboard:** An overview of key statistics including total revenue, total bookings, today's revenue, and today's bookings.
* **Movie Management:** Full CRUD (Create, Read, Update, Delete) functionality for movies, including details like posters, trailers, cast, and status ("Now Showing" / "Upcoming").
* **Theater Management:** Full CRUD functionality for theaters, including name, city, and location.
* **Showtime Management:** A dedicated interface to create and delete showtimes, linking movies to specific theaters at given dates and times.
* **Bookings Overview:** A management page to view and track all bookings made by users.

### 🎟️ User Features
* **City-Specific Experience:** Users are prompted to select their city, and all content (movies, showtimes) is filtered based on their selection.
* **Dynamic Homepage:** Features a hero section with the latest movie, a "Now Showing" section filtered by city, and an "Upcoming Movies" section.
* **Movie Search:** Users can search for movies, with results showing both "Now Showing" (in their city) and "Upcoming" films.
* **Detailed Movie Pages:** A dedicated page for each movie with its description, cast list (loaded via a REST API), and other details.
* **End-to-End Booking Flow:**
    * **Showtime Filtering:** View showtimes for a specific movie, filtered by date and language.
    * **Real-time Seat Selection:** A dynamic seat-selection screen that shows already booked seats for a specific showtime, with a maximum seat selection limit.
    * **Booking Review:** A detailed summary page to review the booking before payment.
    * **Payment Integration:** Secure payment processing implemented using the Razorpay payment gateway.
    * **Secure Confirmation:** A user can only view their own booking confirmation page.
* **User Accounts:**
    * Secure user registration and login system.
    * A dynamic profile page where users can update their personal information and change their password.
    * A complete booking history page, separating upcoming and past bookings, with the ability to cancel upcoming tickets.

---
## Acknowledgments
* The frontend design and user interface, including the HTML structure, Tailwind CSS styling, and client-side JavaScript, were developed with the assistance of an AI.

---
## 🛠️ Tech Stack

* **Backend:**
    * Java
    * Spring MVC
    * Hibernate
    * Spring Security (for password hashing)
* **Frontend:**
    * JSP (JavaServer Pages) with JSTL
    * Tailwind CSS
    * JavaScript
* **Database:**
    * MySQL
* **Payment Gateway:**
    * Razorpay
* **Build Tool:**
    * Maven
* **Server:**
    * Apache Tomcat 9
* **Development IDE:**
    * Eclipse IDE

---
## 🚀 Setup and Installation

To get the project running locally, follow these steps:

1.  **Prerequisites:**
    * Java JDK 11 or higher
    * Apache Maven
    * Apache Tomcat 9
    * MySQL Workbench or any other MySQL client

2.  **Database Setup:**
    * Create a new schema (database) in MySQL named `showtimedb`.
    * In your `application-context.xml` file, set `hibernate.hbm2ddl.auto` to `update`. Spring and Hibernate will automatically create the necessary tables when the application first runs.

3.  **Configuration:**
    * In `src/main/resources`, create a `config.properties` file if it doesn't exist.
    * Add your MySQL database credentials and Razorpay API keys to this file:
        ```properties
        # Database Configuration
        db.driver=com.mysql.cj.jdbc.Driver
        db.url=jdbc:mysql://localhost:3306/showtimedb
        db.username=your_username
        db.password=your_password
        
        # Razorpay API Keys
        razorpay.key.id=YOUR_RAZORPAY_KEY_ID
        razorpay.key.secret=YOUR_RAZORPAY_KEY_SECRET
        ```

4.  **Run the Application:**
    * Import the project into Eclipse as a Maven project.
    * Configure the project to run on your Apache Tomcat 9 server.
    * Run the application on the server.

The application will be accessible at `http://localhost:8080/ShowTime/`.
