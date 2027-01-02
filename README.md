# auth-service

A small utility for authentication and authorization with platforms, profiles, roles and permissions management

## Overview
  * Manages **platforms**, **profiles** (users), **roles** and **permissions**
  * Roles are assigned to profiles per platform, and permissions are assigned to roles per platform
  * Handles sign up, email validation, password reset, login, token refresh and logout for each platform
  * Other services use the SSO endpoints to validate tokens and check permissions

## Tech Stack
  * Java 25, Spring Boot 4 (Web, Security, Data JPA, Validation, Actuator)
  * PostgreSQL, with schema managed by Flyway
  * JWT (jjwt) for auth tokens
  * springdoc-openapi for OpenAPI docs and Swagger UI
  * Gradle, with Spotless (Google Java Format) for formatting
  * Deployed to Google App Engine (`gcp/app.yaml`); a `Dockerfile` is also provided

## Project Structure
```
app/src/main/java/auth/service/
  App.java          application entry point, validates environment variables at startup
  app/config        security filter chains and other Spring config
  app/controller    REST controllers
  app/service       business logic
  app/repository    Spring Data JPA repositories
  app/model         entities, DTOs, events
  app/filter        JWT auth filter
  app/connector     clients for external services (env service, email API)
  app/exception     exceptions and handlers
  app/util          constants and helpers
app/src/main/resources/
  application.yml   config with `sandbox` and `production` profiles
  db/migration      Flyway migration scripts
  email             email templates
gcp/                App Engine config and credentials files
.github/workflows/  CI build and Flyway workflows
```

## Local Development
  * Navigate to project root
  * `./gradlew bootRun`
  * The bootRun process reads environment variables from gcp folder's `app-credentials.yaml` file
  * There is an example `app-credentials_DUMMY.yaml` file provided, create `app-credentials.yaml` file and update values
  * `bootRun` always sets `SPRING_PROFILES_ACTIVE` to `sandbox`, whatever the file says, so it connects to the sandbox database
  * `bootRun` does not run Flyway migrations (`spring.flyway.enabled=false`)
  * These environment variables are checked during application start, and if not present the application won't start
  * During the build process, these variables are used in flyway and bootRun scripts
  * The application runs on port `8001` unless the `PORT` environment variable is set

### Environment Variables
| Variable | Purpose |
|---|---|
| `PORT` | Server port, optional (defaults to `8001`) |
| `SPRING_PROFILES_ACTIVE` | `sandbox` or `production` |
| `SELF_USERNAME`, `SELF_PASSWORD` | Basic auth credentials for actuator, `/tests/reset` and `ba_profiles` endpoints |
| `SECRET_KEY` | Key used to sign and verify JWTs |
| `DB_HOST_SANDBOX`, `DB_NAME_SANDBOX`, `DB_USERNAME_SANDBOX`, `DB_PASSWORD_SANDBOX`, `DB_SCHEMA_SANDBOX` | Sandbox database, required when the profile is not `production` |
| `DB_HOST_PROD`, `DB_NAME_PROD`, `DB_USERNAME_PROD`, `DB_PASSWORD_PROD`, `DB_SCHEMA_PROD` | Production database, required when the profile is `production` |
| `ENVSVC_BASE_URL`, `ENVSVC_USR`, `ENVSVC_PWD` | Env service, used to fetch runtime properties |
| `EMAIL_API_URL`, `EMAIL_API_USR`, `EMAIL_API_PWD` | Email API, used for validation and password reset emails |
| `ALLOWED_ORIGINS` | Comma separated list of allowed CORS origins |

### Useful URLs (local)
  * Ping: http://localhost:8001/api/v1/tests/ping
  * Swagger UI (`sandbox` profile only): http://localhost:8001/swagger-ui/index.html
  * OpenAPI JSON (`sandbox` profile only): http://localhost:8001/v3/api-docs
  * Actuator (basic auth): http://localhost:8001/actuator

## Spring Profiles
  * `sandbox`: local development, uses the sandbox database, Swagger UI and OpenAPI docs enabled
  * `production`: deployed instance, uses the production database, Swagger UI and OpenAPI docs disabled

## Security
Requests are matched to one of three security filter chains (`SecurityConfigBase`):
  * **No auth**: Swagger UI, OpenAPI docs, `/tests/ping`, `/auth/`, `/cors/` and `/error`
  * **Basic auth**: `/actuator/`, `/tests/reset` and `/ba_profiles/`, using `SELF_USERNAME` / `SELF_PASSWORD`
  * **Bearer token**: everything else, using a JWT in the `Authorization: Bearer <token>` header

## API
All endpoints are under `/api/v1`. See Swagger UI for the full request and response details.

| Base path | Description |
|---|---|
| `/auth/platform/{platformId}` | Create profile, validate email, reset password |
| `/cors/platform/{platformId}` | Login, token refresh and logout |
| `/sso/{platformId}` | Validate token, check permissions, list basic auth profiles, for use by other services |
| `/platforms` | Platform CRUD, soft delete, hard delete, restore |
| `/profiles` | Profile read, update, email and password update, soft delete, hard delete, restore |
| `/roles` | Role CRUD, soft delete, hard delete, restore |
| `/permissions` | Permission CRUD, soft delete, hard delete, restore |
| `/ppr` | Assign or unassign roles to profiles in a platform |
| `/prp` | Assign or unassign permissions to roles in a platform |
| `/tests` | `ping` health check, `reset` to clear caches |

## Build and Test
  * Build and run tests: `./gradlew clean build`
  * Build without tests: `./gradlew clean build -x test`
  * Run tests only: `./gradlew test`
  * Format code: `./gradlew spotlessApply` (the build fails `spotlessCheck` if code is not formatted)
  * Unit tests are in `app/src/test/java/unit`
  * Integration tests are in `app/src/test/java/integration`, and run with the `springboottest` profile against an in-memory H2 database, with test migrations in `app/src/test/resources/db/test_migration`

## Flyway
  * Migration scripts are in `app/src/main/resources/db/migration`, named `V<version>_<n>__<description>.sql`
  * Run flyway command as `./gradlew flywayMigrate`
    * For first run, append `-Dflyway.baselineOnMigrate=true` to set baseline migration
    * Local Flyway commands always use the sandbox database from `app-credentials.yaml`
    * PRE-REQUISITES for flyway
      * Build needs to be run first
        * `./gradlew clean build -x test`
      * Flyway plugin does not work with gradle's configuration cache
        * `./gradlew -Dorg.gradle.configuration-cache=false flywayMigrate`
  * Clear database (DELETES EVERYTHING)
    * `./gradlew flywayClean -Dflyway.cleanDisabled=false`
  * Flyway migration is configured to not trigger automatically, it only validates
    * This means that migration command needs to be given manually
  * Flyway migration is controlled via github actions to main DB branch
  * There are 2 database instances created to support local development and production data
    * `auth-service`
      * This instance is used for production instance
      * When a pull request is merged to main branch, flyway migration is run in this instance
    * `auth-service-sandbox`
      * This instance is used for local/development instances
      * When a pull request is created, flyway migration is run in this instance to validate schema changes

## CI/CD (GitHub Actions)
  * `gradle.yml`: builds and tests on every push and pull request to `main`
  * `flyway_migrate.yml`: migrates the sandbox database on pull requests, and the production database on push to `main`
  * Manually triggered workflows, each takes an environment input of `PROD` or `SANDBOX`
    * `flyway_migrate_baseline.yml`: migrate with `baselineOnMigrate=true`
    * `flyway_validate.yml`: validate applied migrations
    * `flyway_repair.yml`: repair the Flyway schema history table

## Deployment
  * Deployed to Google App Engine standard (`gcp/app.yaml`) with `SPRING_PROFILES_ACTIVE=production`
  * The other environment variables come from `gcp/app-credentials.yaml`, which `app.yaml` includes
  * A `Dockerfile` is also available; provide the environment variables at runtime (for example in docker-compose)
