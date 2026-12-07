# Changelog

Este archivo registra los cambios relevantes del proyecto GhostOps CI/CD.
El formato sigue [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y el proyecto usa
[versionado semántico](https://semver.org/lang/es/) (MAJOR.MINOR.PATCH).

Cada versión corresponde al cierre de una entrega del proyecto y está publicada como etiqueta en GitHub.

## [1.2.0] - 2026-12-07

Entrega final (Escenario 7): plataforma integrada con Jenkins y dos servicios de CI en la nube.

### Added
- Pipeline de CircleCI (`.circleci/config.yml`) que valida Compose, construye las imágenes, inicia Ghost y MySQL, verifica la comunicación por nombre de servicio y la respuesta HTTP, y limpia el entorno (`8ab84ac`, `22f45d1`).
- Etiquetado de las imágenes en Jenkins por número de compilación y por identificador corto del commit (`415ab3b`).
- Publicación de las imágenes de Ghost y MySQL en GitHub Container Registry desde GitHub Actions, con las etiquetas de versión, número de ejecución, commit y `latest` (`1f58db5`).
- Construcción y etiquetado de la imagen de MySQL en GitHub Actions, además de la de Ghost (`1f58db5`).
- Archivo `CHANGELOG.md` y etiquetas de versión en el repositorio (`f68024b`).

### Changed
- GitHub Actions genera contraseñas temporales de MySQL en cada ejecución y las enmascara en los registros (`6386ac4`).
- El workflow de GitHub Actions se limita a `push` y `pull_request` sobre `main` (`1f58db5`).

### Fixed
- Publicación en GHCR: se reemplazaron los secretos `GHCR_USERNAME` y `GHCR_TOKEN` por `github.actor` y `GITHUB_TOKEN`, y se añadió la etiqueta `org.opencontainers.image.source` a los dos Dockerfile para asociar las imágenes al repositorio (`3537af5`).
- Sintaxis de un paso en `.circleci/config.yml` que impedía ejecutar el pipeline (`7eebde5`, rama `evidence/controlled-ci-failure`).

### Documentation
- Sección de trazabilidad de imágenes Docker en el README (`57d128d`).

## [1.1.0] - 2026-11-22

Entrega 2 (Escenario 5): Jenkins como gestor de operaciones.

### Added
- `Jenkinsfile` declarativo con las etapas Checkout, Build y Test, bloque `post` de limpieza y disparo automático por consulta periódica del repositorio (`d63d927`).
- `compose.jenkins.yaml` y `docker/jenkins/Dockerfile` para ejecutar Jenkins en contenedor con un motor Docker aislado (`d63d927`).
- `docker/mysql/Dockerfile` con la imagen propia de MySQL (`d63d927`).

### Fixed
- Se eliminó la marca de orden de bytes (BOM) del `Jenkinsfile`, que impedía interpretar el pipeline (`89c379d`).

### Documentation
- Documentación de la integración con Jenkins en el README y en `docs/entregas/entrega-2-jenkins.md`, con sus evidencias (`f50b0d9`, `477fcc0`).

## [1.0.0] - 2026-11-14

Entrega 1 (Escenario 3): dos contenedores comunicados entre sí.

### Added
- `compose.yaml` con los servicios Ghost y MySQL comunicados por nombre de servicio en una red privada (`b6b5292`).
- `Dockerfile` de la aplicación Ghost y `.dockerignore` (`28b2ad7`).
- Workflow inicial de GitHub Actions (`.github/workflows/ci.yml`) que valida Compose, construye la aplicación y comprueba los servicios (`28b2ad7`).
- Script `scripts/verify-communication.ps1` para verificar la comunicación entre los contenedores (`28b2ad7`).

### Documentation
- README, `docs/entregas/entrega-1.md` y capturas de evidencia del despliegue (`b6b5292`, `28b2ad7`, `ab424c4`).

[1.2.0]: https://github.com/JonathanFrancoS/GhostOpsCICD/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/JonathanFrancoS/GhostOpsCICD/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/JonathanFrancoS/GhostOpsCICD/releases/tag/v1.0.0
