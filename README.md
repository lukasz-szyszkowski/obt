# obt

A lightweight terminal client for working remotely with OpenBot agents, written in [Blood](https://github.com/anomalyco/blood).

Unofficial client based on OpenBot (https://github.com/openbot-hub/openbot), not affiliated with Synthetify Labs.

> **Status: early version.** [Release 0.0.1](https://github.com/lukasz-szyszkowski/obt/releases/tag/v0.0.1) works with real OpenBot servers on macOS arm64 and on Linux x86_64 without AVX2.

It offers live chat with agents, channels and threads, folders and pins, history, questions and approvals, stopping work and a view of the message queue. It connects to an OpenBot server through the Team API and the encrypted Team relay. It does not use WebRTC.

## Running

Install [release 0.0.1](https://github.com/lukasz-szyszkowski/obt/releases/tag/v0.0.1):

| Archive | System |
|---|---|
| `obt-macos-arm64.tar.gz` | macOS 15 or newer, Apple Silicon |
| `obt-linux-x64.tar.gz` | Linux x86_64, glibc 2.34 or newer, no AVX2 needed |

Each archive holds `obt`, `LICENSE` and `README.md`. `SHA256SUMS`, next to them in the release, has their checksums.

```sh
# macOS
mkdir -p ~/obt
curl -fL https://github.com/lukasz-szyszkowski/obt/releases/download/v0.0.1/obt-macos-arm64.tar.gz | tar -xz -C ~/obt
~/obt/obt

# Linux
mkdir -p ~/obt
curl -fL https://github.com/lukasz-szyszkowski/obt/releases/download/v0.0.1/obt-linux-x64.tar.gz | tar -xz -C ~/obt
~/obt/obt
```

The macOS program is not notarized: a copy downloaded with a browser may need `xattr -d com.apple.quarantine obt`.

Or build it yourself (see [Building](#building)) and start it in a terminal:

```sh
./dist/obt-macos-arm64   # on Linux: ./dist/obt-linux-x64
```

On first start, enter your account email address, then the code sent to it. If the account has several servers, pick one. Then choose a chat in the list: `obt` opens none by itself, and later returns to the one you left. The session is saved in `~/.config/obt` (file mode 0600) and reused on the next start. Run one copy per computer: two copies with the same sign-in disconnect each other.

## Keys

`F1` shows the full list inside the program. Everything can be done with the keyboard alone. The mouse works too, but writing and sending text needs the keyboard.

| Key | Action |
|---|---|
| Ctrl+P | commands: finds agents, channels, threads, servers and actions |
| Ctrl+G | switch server |
| Ctrl+L | chat list; type to filter it, Alt+Enter for the actions of a row |
| Ctrl+O | next chat that waits for you |
| Ctrl+T | new thread |
| F2 | rename the thread or the selected folder |
| Alt+Up, Alt+Down | previous, next chat |
| Tab, Shift+Tab | next, previous area: message, question, list, conversation |
| Up, Down or 1–9, Space, Enter | on a question: choose, mark one of several, confirm |
| Up, Down, Enter | in the conversation: choose a message, open its steps |
| Esc | one step back; twice stops the turn, or asks which agent to stop |
| Ctrl+Y | allow an approval, once all of it has been on screen for a second |
| Ctrl+N | deny an approval, at once |
| Enter | send |
| Alt+Enter, Ctrl+J | new line |
| @ in a channel | pick who gets the message |
| Up, Down in an empty box | earlier messages of yours |
| PgUp, PgDn, Shift+Up, Shift+Down, mouse wheel | scroll |
| Home, End in an empty box | start and end of the conversation |
| Ctrl+K, Ctrl+U, Ctrl+W, Ctrl+Z | delete to the end, to the start, a word; undo |
| Ctrl+R | reconnect, while offline |
| Ctrl+C | copy the selection or the chosen message; twice quits |

### Mouse

Click a row, a button or a name in the header. The right button opens the actions of a row. Drag over the conversation to select and copy, drag the edge of the list to resize it. To use the selection of the terminal, hold Shift (Option in iTerm2) or turn the mouse off in the commands.

An approval takes two clicks: `Allow once`, then `Confirm`. `Deny` takes one.

### tmux

`obt` is made to run inside tmux, but the mouse and copying have not been tested there yet.

- Mouse: `set -g mouse on`.
- Copying goes to the tmux buffer, and to the system clipboard when your terminal accepts it from tmux. Outside tmux it uses OSC 52.
- `Ctrl+B` is left to tmux.

### Cmd+P

Most terminals keep Cmd+P for themselves. To send it as Ctrl+P (these settings are untested):

| Terminal | Setting |
|---|---|
| Ghostty | `keybind = cmd+p=text:\x10` |
| iTerm2 | Settings, Keys, Key Bindings: Cmd+P, Send Hex Code `0x10` |
| kitty | `map cmd+p send_text all \x10` |

## Known limitations

- One server is open and up to three others, those used last, are watched in the background: their unread messages and what waits for you there. To answer, open the row under `WAITING FOR YOU`; it switches to that server. Any further servers show what was last known of them.
- The server must have the Team relay enabled. Private network mode turns it off.
- Replies of Claude agents arrive whole, not as a stream, because the host sends them that way.
- No attachments.
- Threads, channels and folders need a host recent enough to offer them.
- The window needs at least 40 columns and 10 rows.
- If `obt` stops and leaves only a `backtrace:`, the line with the cause went away with its screen. Start it as `obt 2> obt-error.txt` to keep that line; it names a place in the code, not your messages.

## Performance

| | macOS arm64 | Linux x86_64 |
|---|---|---|
| Memory after start | 21.9 MiB | not measured yet |
| Memory after start, one more server watched | 25.6 MiB | not measured yet |
| Memory after 21.5 minutes, one more server watched | about 19 MiB | not measured yet |
| Memory after several server switches | 23–25 MiB | not measured yet |
| Memory after 37 minutes of running | not measured yet | 12.9 MiB |
| Memory after 14 minutes, an agent working meanwhile | not measured yet | 17.0 MiB |
| CPU time while idle | 0.01 s over 70 s | not measured yet |
| CPU time while idle, one more server watched | 0.01 s over 2 minutes | not measured yet |
| CPU time over 21.5 minutes, one more server watched | 0.10 s | not measured yet |
| CPU time over 37 minutes of running | not measured yet | 3 s (about 0.14 % on average) |
| CPU time over 14 minutes, an agent working meanwhile | not measured yet | 6 s (about 0.7 % on average) |
| Chat ready after start | about 2 s | not measured yet |
| Program size | 4.5 MiB | 5.2 MiB |
| Package size (`tar.gz`) | 2.3 MiB | 2.5 MiB |

How these were measured:

- **macOS memory, CPU time and start:** an Apple Silicon Mac, with `obt` signed in to a live server. The servers had up to 22 agents. The rows with one more server watched are from build `5d654fc`.
- **Linux memory and CPU time:** two `ps -o rss,time,etime` readings on an old x86_64 MacBook Air with Linux (i5-3427U, no AVX2, 3.7 GB RAM).
  - 37 minutes: a build older than `5a49c74`. It is not known whether the program was idle during that time.
  - 14 minutes: build `5a49c74`.
- **Sizes:** file sizes. Programs are release builds as `build.sh` makes them. Packages are the 0.0.1 release archives, with the program, the license and the README.

## Packages

| Package | Purpose |
|---|---|
| `obt_model` | shared events and commands |
| `obt_net` | sign-in, connection, protocol |
| `obt_ui` | screens and keys |
| `obt` | the program |
| `obt_demo` | the same interface with made-up data, without a network |

## Building

You need Blood 0.0.25 and macOS on Apple Silicon.

```sh
blood test
BLOOD=blood ./build.sh        # writes dist/obt-macos-arm64 and dist/obt-linux-x64
blood run obt_demo.main       # the demo, without an account
```

The Linux x86_64 binary is cross-compiled. Set `LINUX_CLANG` to a script named `clang` that adds `--target=x86_64-unknown-linux-gnu`, `--sysroot` and `-fuse-ld=lld`; without one, `build.sh` skips the Linux build. It sets `BLOOD_CPU=generic`, because default Blood builds require AVX2.

## Security

Blood is at an early stage, and its TLS and cryptography are unaudited. Your OpenBot account token passes through them. Use a separate account that can access only the agents you need.

## License

Source-available under the [PolyForm Noncommercial License 1.0.0](LICENSE). Commercial use is not permitted. This project uses code from OpenBot, © 2026 Synthetify Labs spółka z ograniczoną odpowiedzialnością.
