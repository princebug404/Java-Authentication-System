# Java Authentication System

A secure Java web application that demonstrates a complete authentication workflow using **Jakarta Servlets**, **JSP**, **Maven**, **MySQL**, and **Tomcat 11**.

## Features

* User Registration
* User Login
* Secure Password Authentication
* Session Management
* Remember Me functionality
* Automatic Login using Remember Me cookies
* Authentication Filter for protected pages
* Logout with session invalidation
* Cookie cleanup on logout
* Protected routes for authenticated users
* Clean authentication flow using servlet filters

## Technologies Used

* Java
* Jakarta Servlet API
* JSP
* Maven
* MySQL
* Apache Tomcat 11
* HTML
* CSS
* JavaScript

## Authentication Flow

1. User registers an account.
2. User logs in with valid credentials.
3. A session is created after successful authentication.
4. If **Remember Me** is selected:

    * A secure token is generated.
    * The token is stored in the database.
    * A cookie containing the token is stored in the browser.
5. On future visits:

    * The Remember Me filter validates the cookie.
    * A new session is created automatically if the token is valid.
6. Protected pages are accessible only to authenticated users.
7. Logout invalidates the session, removes the Remember Me cookie, and redirects the user to the landing page.

## Project Structure

```
src/
 ├── main/
 │   ├── java/
 │   │    ├── servlet/
 │   │    ├── filter/
 │   │    ├── dao/
 │   │    ├── model/
 │   │    └── utility/
 │   ├── resources/
 │   └── webapp/
 │        ├── WEB-INF/
 │        └── views/
```

## Prerequisites

* JDK 17 or later
* Apache Tomcat 11
* MySQL Server
* Maven
* An IDE such as IntelliJ IDEA or Eclipse

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
```

### 2. Create the database

Create a MySQL database.

```sql
CREATE DATABASE YOUR_DATABASE_NAME;
```

Import the provided `database.sql` file.

### 3. Configure the database

Update the `db.properties` file.

    ```properties
    db.url=jdbc:mysql://localhost:3306/YOUR_DATABASE_NAME
    db.username=YOUR_USERNAME
    db.password=YOUR_PASSWORD
    db.driver=com.mysql.cj.jdbc.Driver
    ```

    ### 4. Build the project

    ```bash
    mvn clean install
    ```

    ### 5. Deploy

    Deploy the generated WAR file to Apache Tomcat 11 and start the server.

    ## Security Features

    * Password authentication
    * Server-side session management
    * Remember Me token validation
    * Protected resources using authentication filters
    * Secure logout process
    * Cookie invalidation during logout

    ## Future Improvements

    * Password reset via email
    * Email verification
    * Role-based authorization (Admin/User)
    * CSRF protection
    * Rate limiting for login attempts
    * User profile management
    * OAuth login (Google/GitHub)

    ## License

    This project is intended for learning and educational purposes.
