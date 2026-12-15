# FiveM EAS Alerts

**EN:** A configurable, roleplay-focused EAS-style alert resource for FiveM servers running Qbox.

**DE:** Eine konfigurierbare EAS-Warnsystem-Resource für FiveM-Server mit Qbox, ausgelegt für Rollenspiel.

**Version:** 1.0.0

This is an in-game roleplay system; it does not connect to the official U.S. IPAWS network.

## Features

- Configure agencies and minimum Qbox job grades.
- Send alerts to all players or to configured map areas, including Los Santos districts and Fort Zancudo.
- Retro EAS overlay, local siren playback, and optional English or German speech.
- Alerts remain visible for 150 seconds.

## Installation

1. Copy this resource folder into `resources/[standalone]/eas_alerts`.
2. Add `ensure eas_alerts` to `server.cfg` after `ox_lib` and `qbx_core`.
3. The included siren is ready at `web/assets/siren.ogg` (Ogg/Opus).
4. Configure agencies, areas, and menu language in `config.lua`.
5. Authorized staff can open the form with `/eas`.

## Configuration

- `Config.MenuLanguage`: `'en'` (default) or `'de'` for the form language. The alert overlay stays in English.
- `Config.Agencies`: agency labels, Qbox job names, and minimum grades.
- `Config.Areas`: selectable circular zones; adjust coordinates and radii for your map.
- `Config.Voice`: speech rate, pitch, volume, and pauses between announcements.

The speech voice is provided by each player's browser and varies by installed voices. The resource prefers a male voice when the voice name identifies one.
