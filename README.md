# Money Transfer API

A Kotlin REST API for creating accounts, managing balances and transferring money between accounts.

<p>
  <a href="https://buymeacoffee.com/lucky_1uck">
    <img src="https://img.shields.io/badge/Support_the_project-FFDD00?style=for-the-badge&amp;logo=buymeacoffee&amp;logoColor=black" alt="Support the project" width="260" height="40">
  </a>
</p>

## Stack

Kotlin 1.4 · Java 11 · Spring Boot 2.5 · Spring Data JPA · H2 · Liquibase · Maven

## Run locally

Install JDK 11 and Maven, then run from the repository root:

```bash
mvn clean install
mvn spring-boot:run
```

The API uses Spring Boot's default HTTP port `8080`. The local database is
in-memory H2, initialized with the supplied schema and Liquibase changes.
Its data is discarded when the application stops.

## Endpoints

| Method | Path | Action |
| --- | --- | --- |
| `GET` | `/accounts` | List accounts |
| `GET` | `/accounts/{id}` | Retrieve one account |
| `POST` | `/accounts` | Create an account |
| `PATCH` | `/accounts/transfer-money` | Transfer between accounts |
| `PATCH` | `/accounts/add-money` | Add funds |
| `PATCH` | `/accounts/withdraw-money` | Withdraw funds |
| `DELETE` | `/accounts/{id}` | Delete an account |
| `DELETE` | `/accounts` | Delete all accounts |

See [DTO.kt](src/main/kotlin/com/bsf/moneytransfer/dto/DTO.kt) for request and
response fields. Springfox is included for API documentation.

## Docker

Build the application first, then build and run its image:

```bash
docker build -t money-transfer .
docker run --rm -p 8080:8080 money-transfer
```

The existing Dockerfile uses Java 8 while the Maven project declares Java 11.
Align the container runtime with the build JDK before relying on this image.

## Development

- [Kotlin source](src/main/kotlin): account controllers, services and persistence.
- [Resources](src/main/resources): application configuration and database initialization.
- [Tests](src/test): automated checks, runnable with `mvn test`.

## ☕ Support the project

If this project helps you learn or build, you can support its development.

<p>
  <a href="https://buymeacoffee.com/lucky_1uck">
    <img src="https://img.shields.io/badge/Support_the_project-FFDD00?style=for-the-badge&amp;logo=buymeacoffee&amp;logoColor=black" alt="Support the project" width="260" height="40">
  </a>
</p>
