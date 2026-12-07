# Changelog

Este archivo registra los cambios relevantes del proyecto GhostOpsCICD siguiendo el esquema de versionado semántico (MAJOR.MINOR.PATCH).

## [1.0.0] - 2026-12-07

### Added
- Integración de Docker Compose para desplegar Ghost y MySQL.
- Pipeline de Jenkins para validar la configuración, construir imágenes y probar la conexión entre Ghost y MySQL.
- Etiquetado de imágenes Docker mediante versión, número de build y commit.
- Integración de CircleCI para ejecutar pruebas automatizadas.
- Integración de GitHub Actions para validar y construir la aplicación.
- Publicación de las imágenes Docker de Ghost y MySQL en GitHub Container Registry (GHCR).
- Documentación de la configuración y trazabilidad de las imágenes.

### Fixed
- Correcciones de configuración YAML en los pipelines de CI.
- Correcciones de permisos para publicar las imágenes en GHCR.
- Ajustes de los pipelines para completar correctamente las pruebas y la limpieza de contenedores.

### Documentation
- Actualización del README con información sobre la trazabilidad de imágenes Docker.
- Registro de los cambios y procedimientos relevantes del proyecto.
