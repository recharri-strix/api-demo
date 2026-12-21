# api-demo

Microservicio de ejemplo (Node.js, sin dependencias). Su pipeline solo invoca la plantilla de
`recharri-strix/ci-central`: no contiene pasos de build.

Endpoints: `GET /` y `GET /health`.

Gatekeeper: para la demostracion, cambiar ambas lineas `FROM node:22-alpine` por `FROM node:14-alpine`
y hacer push a `main`. Trivy debe fallar el job y evitar la publicacion.
