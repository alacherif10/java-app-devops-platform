# Java App — CI/CD Pipeline

![CI](https://github.com/alacherif10/java-app-devops-platform/actions/workflows/ci-cd.yml/badge.svg)

A Spring Boot application with an automated CI pipeline that builds and tests
the project on every push and pull request.

## What I built

I forked this project as a DevOps learning platform and implemented a CI
pipeline from scratch:

- **GitHub Actions workflow** (`.github/workflows/ci-cd.yml`) triggered on every
  push and pull request to `main`.
- **Maven build + test** (`mvn clean test`) running on a clean Ubuntu runner
  with JDK 8 (Temurin), matching the project's target version.
- **Maven dependency caching** via `actions/setup-java` to speed up subsequent runs.

Result: every code change is compiled and tested automatically, so broken code
is caught before merge instead of on someone's machine.

## Pipeline stages

| Stage | Status | Tool |
|---|---|---|
| Build & unit tests | ✅ Implemented | Maven, GitHub Actions |
| Dependency security scan | 🔜 Planned | OWASP Dependency Check |
| Docker image build | 🔜 Planned | Docker |
| Image push to registry | 🔜 Planned | GHCR |
| Deployment | 🔜 Planned | — |

## Quickstart

```bash
# Run the same command the pipeline runs
mvn clean test
