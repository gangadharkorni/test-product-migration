# Product Migration Service

This project contains a web application for comparing and migrating product data between different STEP environments. It consists of a Java Spring Boot backend, a Flutter web frontend, and a Caddy reverse proxy.

## Prerequisites

This project requires the following tools to be installed on your system.

-   **Java 17+:** The backend is built with Java 17. 
    -   On macOS/Linux, you can use a manager like [SDKMAN!](https://sdkman.io/install) (`sdk install java 17.0.2-open`).
    -   On Windows, you can use a package manager like [Chocolatey](https://chocolatey.org/install) (`choco install openjdk --version=17.0.2`) or download from an OpenJDK provider like [Adoptium](https://adoptium.net/) and manually set the `JAVA_HOME` environment variable.
-   **Maven:** The Java project uses Maven for dependency management. 
    -   On macOS/Linux, it can be installed with [SDKMAN!](https://sdkman.io/sdks#maven) (`sdk install maven`) or [Homebrew](https://formulae.brew.sh/formula/maven) (`brew install maven`).
    -   On Windows, you can use [Chocolatey](https://community.chocolatey.org/packages/maven) (`choco install maven`) or download the binary from the [Maven website](https://maven.apache.org/download.cgi) and configure the `M2_HOME` and `PATH` environment variables.
-   **Flutter SDK:** The frontend is a Flutter application. Follow the official [Flutter installation guide](https://docs.flutter.dev/get-started/install) for your operating system.
-   **Caddy:** The Caddy web server is used as a reverse proxy. Follow the official [Caddy installation guide](https://caddyserver.com/docs/install) for your operating system.

## Configuration

The backend requires several environment variables to be set to connect to the necessary services.

You can set these in your shell environment before running the application. For example:

```sh
export STEP_TEST_USER="your_step_test_username"
export STEP_TEST_PW="your_step_test_password"
```

### Required Variables

*   `PRODUCT_MIGRATION_AZURE_CLIENT_SECRET`: The client secret for the Azure AD application used for authentication.
*   `STEP_TEST_USER`: The username for the "test" STEP environment.
*   `STEP_TEST_PW`: The password for the "test" STEP environment.
*   `STEP_QA_USER`: The username for the "qa" STEP environment.
*   `STEP_QA_PW`: The password for the "qa" STEP environment.
*   `STEP_PROD_USER`: The username for the "prod" STEP environment.
*   `STEP_PROD_PW`: The password for the "prod" STEP environment.

The STEP credentials above will be the same that you use to log in to the STEP web UI.

## Running the Application

To run the full application, you will need to run the backend, frontend, and reverse proxy in separate terminal sessions.

### 1. Run the Java Backend

The backend is a Spring Boot application that serves the main API.

1.  From the project's root directory, run the application using the Maven wrapper:
    ```sh
    ./mvnw spring-boot:run
    ```
    The backend will start on port 8443.

### 2. Run the Flutter Frontend

The frontend is a Flutter web application.

1.  Navigate to the frontend directory from the project root:
    ```sh
    cd product_migration_ui
    ```
2.  Run the application:
    ```sh
    flutter run -d web-server --no-web-resources-cdn --web-port=3000
    ```
    This will start the frontend and make it accessible on localhost port 3000.

### 3. Run the Caddy Reverse Proxy

Caddy is used as a reverse proxy to handle HTTPS and route requests to the backend and frontend.

1.  From the project's root directory, start the Caddy server:
    ```sh
    caddy run
    ```
    Caddy will read the `Caddyfile` and start the proxy. You can then access the application at `https://localhost`.
