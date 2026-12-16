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

- **OWASP Dependency Check scan** in a dedicated job (JDK 17, plugin 12.2.2)
  using the NVD API 2.0 with an API key, publishing an HTML/JSON vulnerability
  report as a build artifact.
  
- **Docker image build** in CI, tagged with the commit SHA and reusing the
  packaged JAR artifact from the build job.
  
- **Container registry publish** to GitHub Container Registry (GHCR) on pushes
  to `main`, tagged with the commit SHA and `latest`. Pull requests build the
  image but never publish it.
  
Result: every code change is compiled and tested automatically, so broken code
is caught before merge instead of on someone's machine.

## Pipeline stages

| Stage | Status | Tool |
|---|---|---|
| Build & unit tests | ✅ Implemented | Maven, GitHub Actions |
| Dependency security scan | ✅ Implemented | OWASP Dependency Check |
| Docker image build | ✅ Implemented | Docker |
| Image push to registry | ✅ Implemented | GHCR |
| Deployment | 🔜 Planned | — |

## Quickstart

```bash
# Run the same command the pipeline runs
mvn clean test
