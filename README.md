# Fall Prevention for Elders Guide · ARA 5678

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5678/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5678/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Fall Prevention for Elders Guide logo">

**Interactive fall prevention for elders guide with educational guidance, myths and truths and FAQs.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Interactive fall prevention for elders guide with educational guidance, myths and truths and FAQs. The demo is offline and deterministic: same input, same output, every time.

- Teach the first safe step, not the whole manual: beginners learn by rehearsing one routine well, with the guide open and the local emergency number visible.
- Fall prevention is a home audit with kind eyes: night lights on the path to the bathroom, cords off the floor, and grab bars where hands actually reach.
- Progress is information, not pressure: a slower safety week is data for the plan, and rehearsing calmly comes before speed to the deadline. In an emergency, call your local emergency number first.
- Everything stays on this device: export a local JSON backup you control; nothing about your home, routines, health or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:56780> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Topics to learn (fall prevention steps)** = `22.0`
- **Topics already covered** = `5.5`
- **Topics per week** = `1.0`
- **Weeks of study** = `6.0`

Outputs:

- **Topics left**: `16.5`
- **Needed per week**: `2.75`
- **Projected covered**: `11.5`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara5678 demo
Fall Prevention for Elders Guide
{"agent": "ara5678", "name": "Fall Prevention for Elders Guide", "inputs": [22.0, 5.5, 1.0, 6.0], "result": [16.5, 2.75, 11.5, 25.0]}
$ ./bin/ara5678 calculate 22.0 5.5 1.0 6.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara5678","port":56780}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your home, routines and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. It teaches prevention and preparedness only and does not replace emergency services or qualified professionals. In an emergency, call your local emergency number first. Fall prevention is a home audit with kind eyes: night lights on the path to the bathroom, cords off the floor, and grab bars where hands actually reach.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (56xx · Safety & First Aid, educational).
