# CCloud TV for LG webOS

**Version 1.0.54 — Episode Menu Redesign** | [فارسی](README-FA.md)

An unofficial Persian-first media catalogue and player for LG webOS TVs. It connects to a compatible CCloud API or a user-supplied JSON catalogue. No movies, subscriptions, accounts or credentials are provided. Use only authorized sources.

## Features
- Cinematic home screen, movie and series catalogues, posters, categories, favourites and related titles.
- Persian/English search with the native LG keyboard and filters for year, genre, country and rating on loaded titles.
- Clean details with a three-line synopsis, cast, director and available metadata.
- Episode selection with quality buttons, watched checkmarks and progress bars.
- Glass-style player, remote navigation, automatic control hiding, seeking, remaining time, resume playback, direct next episode and automatic next episode after ten seconds.
- Online Persian subtitles through SubDL using your own API key and available title identifiers.

## Download
[Download source ZIP](https://github.com/saeid-isanejad/CCloud-TV-webOS/archive/refs/heads/main.zip) or use **Code → Download ZIP**. This is a developer-mode source package, not an LG Content Store app or a prebuilt IPK.

## Installation (Windows)
1. Install Node.js/npm and webOS CLI: `npm.cmd install -g @webos-tools/cli@3.2.6`.
2. Install the LG Developer Mode app on the TV, sign in, enable Developer Mode and Key Server. Connect the PC and TV to the same accessible local network. See [LG guide](https://webostv.developer.lge.com/develop/getting-started/developer-mode-app).
3. Run `ares-setup-device` and register the TV as **Lg**, using its IP, port 9922 and username `prisoner`.
4. Run `ares-novacom --device Lg --getkey`, enter the TV passphrase, then verify with `ares-device-info --device Lg`.
5. Extract the source archive, open its folder and run `build-and-install.cmd`. Alternatively:
   ```cmd
   ares-package . -o .
   ares-install -d Lg com.custom.ccloud.tv_1.0.54_all.ipk
   ares-launch -d Lg com.custom.ccloud.tv
   ```
6. In Settings, enter your authorized catalogue URL and API key if required, confirm playback authorization and save. For online subtitles, obtain your own key from [SubDL](https://subdl.com/api-doc).

## Compatibility and privacy
The project owner tested version 1.0.54 on an LG TV; the credential-free publication package has not been tested on hardware. Codec, quality, metadata and subtitle availability vary by provider and webOS version. Filters apply to loaded titles. The original test TV's HTTPS certificate issue remains unresolved; use trusted HTTPS endpoints. Developer Mode may need renewal. Settings and viewing history are stored locally. Never publish personal API keys or configured exports.

Unofficial project, not affiliated with LG, IMDb, SubDL or Netflix. No license grant is asserted for third-party content or assets.
