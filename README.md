<div align="center">
  <h1>Money Transfer API</h1>
  <p><strong>💸 Explore account creation, balance changes and transfers in a Kotlin REST API.</strong></p>
  <p>
    <a href="#run-locally">🚀 Run locally</a> ·
    <a href="#endpoints">📖 Endpoints</a> ·
    <a href="src/test/kotlin/com/bsf/moneytransfer/service/AccountServiceTest.kt">🧪 Tests</a> ·
    <a href="https://github.com/Sunagatov/MoneyTransfer/issues">🐛 Issues</a>
  </p>
  <p>
    <a href="pom.xml"><img alt="Kotlin" src="https://img.shields.io/badge/Kotlin-6941A5?style=flat-square"></a>
    <a href="pom.xml"><img alt="Spring Boot" src="https://img.shields.io/badge/Spring_Boot-357A38?style=flat-square"></a>
  </p>
  <p>
    <a href="https://github.com/Sunagatov/MoneyTransfer/releases/latest"><img src="https://img.shields.io/github/v/release/Sunagatov/MoneyTransfer?style=flat-square&amp;logo=github&amp;label=Release" alt="Latest release"></a>
    <a href="https://github.com/users/Sunagatov/packages/container/package/moneytransfer"><img src="https://img.shields.io/badge/GHCR-Linux%20AMD64-2563A5?style=flat-square&amp;logo=docker&amp;logoColor=white" alt="Linux AMD64 container packages"></a>
  </p>
  <p>
    <a href="https://buymeacoffee.com/lucky_1uck">
      <img src="https://img.shields.io/badge/Support_the_project-FFDD00?style=for-the-badge&amp;logo=buymeacoffee&amp;logoColor=black" alt="Support the project" width="260" height="40">
    </a>
  </p>
</div>

<a name="release-files"></a>

## 📦 Release downloads

[Release notes and files](https://github.com/Sunagatov/MoneyTransfer/releases/latest) · [Image digests](https://github.com/Sunagatov/MoneyTransfer/releases/download/v2026.12.15/images.lock.json) · [SHA256SUMS](https://github.com/Sunagatov/MoneyTransfer/releases/download/v2026.12.15/SHA256SUMS)

[Linux AMD64 image](https://github.com/users/Sunagatov/packages/container/package/moneytransfer) · [Executable JAR](https://github.com/Sunagatov/MoneyTransfer/releases/download/v2026.12.15/moneytransfer-2026.12.15.jar)

```sh
docker pull ghcr.io/sunagatov/moneytransfer:2026.12.15
```

The released image and JAR use Java 11. Use the [tagged Dockerfile](https://github.com/Sunagatov/MoneyTransfer/blob/v2026.12.15/Dockerfile) to rebuild the image. The H2 database is temporary.

## 🧮 Check a transfer locally

Use two test accounts in the in-memory database. With starting balances of 100 and 20, a transfer of 30 from the first account to the second should leave **70 and 50**. The combined balance stays at **120**.

Look up the request fields in [the DTOs](src/main/kotlin/com/bsf/moneytransfer/dto/DTO.kt), follow `PATCH /accounts/transfer-money` through [the controller](src/main/kotlin/com/bsf/moneytransfer/controller/AccountController.kt), and compare the behaviour with [the service tests](src/test/kotlin/com/bsf/moneytransfer/service/AccountServiceTest.kt).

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

The Dockerfile on the main branch uses Java 8 while the Maven project declares Java 11.
Align the container runtime with the build JDK before relying on this image.

## Development

- [Kotlin source](src/main/kotlin): account controllers, services and persistence.
- [Resources](src/main/resources): application configuration and database initialization.
- [Tests](src/test): automated checks, runnable with `mvn test`.
