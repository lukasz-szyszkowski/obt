# obt

Lekki klient terminalowy do zdalnej pracy z agentami OpenBota, napisany w języku [Blood](https://github.com/anomalyco/blood).

Nieoficjalny klient oparty na OpenBot (https://github.com/openbot-hub/openbot), niepowiązany z Synthetify Labs.

> **Status: w budowie.** Nie ma jeszcze działającego wydania.

## Cel

- czat z agentami na żywo, historia, pytania i zgody, przerwanie tury, kolejka
- praca w zwykłym terminalu i w tmux
- mało pamięci, także na starym laptopie z Linuksem bez AVX2

Klient łączy się z serwerem OpenBota przez Team API i szyfrowany Team relay. Nie używa WebRTC.

## Pakiety

| Pakiet | Zadanie |
|---|---|
| `obt_model` | wspólne zdarzenia i polecenia |
| `obt_net` | logowanie, połączenie, protokół |
| `obt_ui` | ekrany i klawisze |
| `obt` | program |

## Budowanie

Potrzebujesz Blood 0.0.25 i macOS na Apple Silicon.

```sh
blood test
BLOOD=blood ./build.sh
```

Plik na Linux x86_64 powstaje przez cross-build. Ustaw `LINUX_CLANG` na skrypt o nazwie `clang`, który dodaje `--target=x86_64-unknown-linux-gnu`, `--sysroot` i `-fuse-ld=lld`. Skrypt `build.sh` ustawia `BLOOD_CPU=generic`, bo domyślny build Blood wymaga AVX2.

## Bezpieczeństwo

Blood jest we wczesnej fazie, a jego TLS i kryptografia nie przeszły audytu. Przez nie idzie token konta OpenBota. Używaj osobnego konta z dostępem tylko do potrzebnych agentów.

## Licencja

Kod jawny (source-available) na licencji [PolyForm Noncommercial 1.0.0](LICENSE). Użycie komercyjne nie jest dozwolone. Projekt korzysta z kodu OpenBota, © 2026 Synthetify Labs spółka z ograniczoną odpowiedzialnością.
