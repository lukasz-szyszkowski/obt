# obt

A lightweight terminal client for working remotely with OpenBot agents, written in [Blood](https://github.com/anomalyco/blood).

Unofficial client based on OpenBot (https://github.com/openbot-hub/openbot), not affiliated with Synthetify Labs.

> **Status: early MVP.** It works with a real server on macOS arm64. The Linux x86_64 build has not been run yet.

It offers live chat with agents, history, questions and approvals, turn interruption and a view of the message queue. It connects to an OpenBot server through the Team API and the encrypted Team relay. It does not use WebRTC.

## Running

Build the program (see [Building](#building)) and start it in a terminal:

```sh
./dist/obt-macos-arm64   # on Linux: ./dist/obt-linux-x64
```

On first start, enter your account email address, then the code sent to it. If the account has several servers, pick one. The session is saved in `~/.config/obt` (file mode 0600) and reused on the next start.

## Keys

| Key | Action |
|---|---|
| Enter | send |
| Alt+Enter, Ctrl+J | new line |
| Up, Down in an empty box | earlier messages of yours |
| PgUp, PgDn, Shift+Up, Shift+Down, mouse wheel | scroll |
| Home, End in an empty box | start and end of the conversation |
| Ctrl+K | quick agent switch |
| Ctrl+L | agent list |
| Alt+Up, Alt+Down | previous, next agent |
| Ctrl+O | message queue; Delete or x cancels the selected message |
| Tab | switch between a question and the message box |
| Ctrl+Y, Ctrl+N | allow, deny an approval |
| Esc | interrupt the turn (press twice if the box has text) |
| Ctrl+R | reconnect |
| F1, or ? in an empty box | help |
| Ctrl+C twice | quit |

## Known limitations

- Only one connection per account at a time.
- The server must have the Team relay enabled. Private network mode turns it off.
- Replies of Claude agents arrive whole, not as a stream, because the host sends them that way.
- No attachments, channels or threads.
- No sign-out inside the program.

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
