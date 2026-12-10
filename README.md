# Impostor 🕵️

Party game (Mr. White / Impostor) built with Phoenix LiveView. No login, no database: every room lives in memory.

- **Two ways to play**: everyone on their own phone (room code, link, QR) or a single phone passed around (each player's word can be looked at again).
- **Two modes**: *Words* (say a clue out loud) and *Drawing* (take turns adding one stroke to a shared canvas).
- Configurable players and impostors. The impostor is **never the first** to play.
- Languages: Español, English, Français, Italiano, Português, Deutsch (each player sees the word in their own language).

## Run

    mix setup
    mix phx.server          # http://127.0.0.1:4170
    PHX_IP=0.0.0.0 mix phx.server   # reachable from phones on the LAN

`mix precommit` runs compile warnings-as-errors, format and tests.

## Layout

- `lib/impostor/game/engine.ex` – pure state machine (lobby → reveal → playing → voting → guess → result → ended)
- `lib/impostor/game/rules.ex` – pure rules (order, winner, tally, guess matching)
- `lib/impostor/game/room.ex` – one GenServer per room + PubSub
- `lib/impostor/words/data.ex` – 10 categories × 24 words, 6 translations each
- `lib/impostor/i18n/*.ex` – UI strings per language
- `lib/impostor_web/live/` – `HomeLive`, `RoomLive`; `components/room_components.ex` – one screen per phase
- `assets/js/canvas.js` – collaborative drawing hook

## Deploy

A `Dockerfile` is included (release build, `/healthz` health check). At runtime set:

- `SECRET_KEY_BASE` – generate one with `mix phx.gen.secret`
- `PHX_HOST` – public hostname
- `PORT` – defaults to `4000`

TLS is expected to be terminated by a reverse proxy in front of the container.

## License

[MIT](LICENSE). Bundled fonts (Lilita One, Nunito) are under the SIL Open Font License.
