# api-demo

Microservicio de ejemplo (Node.js, sin dependencias). Su pipeline (`.github/workflows/ci.yml`) solo
invoca la plantilla de `recharri-strix/ci-central`: no contiene pasos de build.

Endpoints: `GET /` y `GET /health`.

## Pipeline

- `concurrency` con `cancel-in-progress: true`: un push nuevo a la misma rama cancela el run anterior.
- Job `ci`: llama a `recharri-strix/ci-central/.github/workflows/docker-ci.yml@main` (build, Trivy, GHCR).
- Job `despliegue-simulado`: usa el environment `production`, que exige aprobacion manual de un revisor.

Imagen publicada: `ghcr.io/recharri-strix/api-demo:sha-<commit>` (tambien `:<sha corto>` y `:latest`).

## Gatekeeper (Fase 3)

Ejecucion bloqueada por Trivy con base `node:14-alpine` (commit `3b3b4e2`, 3 CVEs CRITICAL):
https://github.com/recharri-strix/api-demo/actions/runs/50823447526

Para repetirla: cambiar ambas lineas `FROM node:24-alpine` por `FROM node:14-alpine` y hacer push a `main`.
