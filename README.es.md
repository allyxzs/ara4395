# 📼 ARA 4395 · Planificador · Recuerdos de cine

[![CI](https://github.com/allyxzs/ara4395/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4395/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4395/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4395/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4395/)

## Acerca de
Agente local-first y trilingüe para **Recuerdos de cine** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- 📼 Primera película
- 📼 Entradas guardadas
- 📼 Sesiones en familia
- 📼 Año en películas

## Captura
![ARA 4395 screenshot](docs/screenshot.png)

## Demostración
![ARA 4395 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no descarga ni redistribuye obras protegidas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4395.cr` with specs in `spec/ara4395_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
