# 💞 ARA 5389 · Curador · Relaciones Saludables

[![CI](https://github.com/allyxzs/ara5389/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5389/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5389/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5389/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5389/)

## Acerca de
Agente local-first y trilingüe para **Relaciones Saludables** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 💞 Primeros pasos en relaciones saludables
- 💞 Rutina de relaciones saludables
- 💞 Errores comunes en relaciones saludables
- 💞 Revisión de relaciones saludables

## Captura
![ARA 5389 screenshot](docs/screenshot.png)

## Demostración
![ARA 5389 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Contenido educativo de bienestar: no diagnostica y no sustituye terapia ni atención profesional. En crisis, busca ayuda profesional o de emergencia.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5389.cr` with specs in `spec/ara5389_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
