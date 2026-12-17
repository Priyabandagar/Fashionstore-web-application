# Fashion Store -- E-Commerce Web Application

A Java-based fashion e-commerce web application built using JSP,
Servlets, JDBC, MySQL, HTML, CSS, and Apache Tomcat. The application
follows the **MVC (Model--View--Controller)** architecture.

## Features

-   User registration and login
-   Product browsing and product details
-   Shopping cart management
-   Checkout and order placement
-   Order history
-   User profile management
-   MySQL database integration using JDBC

## Technologies Used

  Area                   Technologies
  ---------------------- ---------------------
  Programming language   Java
  Server-side            JSP, Servlets, JDBC
  Frontend               HTML, CSS
  Database               MySQL
  Web server             Apache Tomcat
  Build                  Maven
  IDE                    Eclipse

## Project Structure

The repository includes the Java web application source under
`src/main`, the Maven build configuration in `pom.xml`, and the database
export in `fashion_store.sql`.

## Prerequisites

Install the following before running the application:

-   JDK compatible with the project configuration
-   Apache Tomcat compatible with the Servlet API used by the project
-   MySQL Server and MySQL Workbench (optional, for database management)
-   Eclipse IDE for Enterprise Java and Web Developers, or another Java
    IDE with Maven support

## Database Setup

1.  Start your MySQL server.
2.  Create a database named `fashion_store` if it does not already
    exist.
3.  Import the `fashion_store.sql` file from this repository into the
    database.
4.  Check the database connection settings in the project and update the
    MySQL URL, username, password, and driver settings to match your
    local environment.

> Do not commit real database passwords or other credentials to GitHub.
> Use local configuration for your own environment.

## Run the Application

1.  Clone or download this repository.
2.  Import the project into Eclipse as an existing Maven project.
3.  Confirm that the project JDK and Maven dependencies are configured.
4.  Configure the compatible Apache Tomcat server in your IDE.
5.  Verify the MySQL connection settings and import the database.
6.  Build the project and deploy the generated web application to
    Tomcat.
7.  Start Tomcat and open the application using the context path
    assigned by your server.

The exact context path and local URL depend on your Tomcat deployment
configuration.

## Repository

[Fashion Store --
GitHub](https://github.com/Priyabandagar/Fashionstore-web-application)

## Author

**Priya Bandagar**

-   LinkedIn:
    [priya-bandagar29](https://www.linkedin.com/in/priya-bandagar29/)
-   GitHub: [Priyabandagar](https://github.com/Priyabandagar)

------------------------------------------------------------------------

*This project was developed as a Java full-stack web development
project. Please refer to the source code and database script in this
repository for implementation details.*
