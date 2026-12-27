# obt

A lightweight terminal client for working remotely with OpenBot agents, written in [Blood](https://github.com/anomalyco/blood).

Unofficial client based on OpenBot (https://github.com/openbot-hub/openbot), not affiliated with Synthetify Labs.

> **Status: in development.** There is no working release yet.

## Goals

- live chat with agents, history, questions and approvals, turn interruption, queue
- runs in a plain terminal and in tmux
- low memory use, including on an old Linux laptop without AVX2

The client connects to an OpenBot server through the Team API and the encrypted Team relay. It does not use WebRTC.

## Packages

| Package | Purpose |
|---|---|
| `obt_model` | shared events and commands |
| `obt_net` | sign-in, connection, protocol |
| `obt_ui` | screens and keys |
| `obt` | the program |

## Building

You need Blood 0.0.25 and macOS on Apple Silicon.

```sh
blood test
BLOOD=blood ./build.sh
```

The Linux x86_64 binary is cross-compiled. Set `LINUX_CLANG` to a script named `clang` that adds `--target=x86_64-unknown-linux-gnu`, `--sysroot` and `-fuse-ld=lld`. `build.sh` sets `BLOOD_CPU=generic`, because default Blood builds require AVX2.

## Security

Blood is at an early stage, and its TLS and cryptography are unaudited. Your OpenBot account token passes through them. Use a separate account that can access only the agents you need.

## License

Source-available under the [PolyForm Noncommercial License 1.0.0](LICENSE). Commercial use is not permitted. This project uses code from OpenBot, © 2026 Synthetify Labs spółka z ograniczoną odpowiedzialnością.
